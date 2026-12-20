import { createHash } from "node:crypto";
import { initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";
import { FieldValue, getFirestore } from "firebase-admin/firestore";
import { getMessaging } from "firebase-admin/messaging";
import { HttpsError, onCall, onRequest } from "firebase-functions/v2/https";
import { onDocumentWritten } from "firebase-functions/v2/firestore";
import {
  MOBILE_DAILY_UNLOCK_LIMIT,
  WEB_DAILY_UNLOCK_LIMIT,
  evaluateUnlockQuota,
  mapRevenueCatEvent,
  parseUnlockCustomData,
  timingSafeSecretMatch,
  verifyAdMobEcdsaSignature,
} from "./unlock_logic.js";
import { checkRate, parseContact } from "./contact_logic.js";

initializeApp();
const db = getFirestore();
const auth = getAuth();
const messaging = getMessaging();

const REGION = "europe-west1";
const MAX_INSTANCES = 3; // Blaze maliyet güvenlik tavanı

let cachedAdMobKeys = null;
let cachedAdMobKeysAt = 0;

async function getAdMobVerifierKeys() {
  if (cachedAdMobKeys && Date.now() - cachedAdMobKeysAt < 3600_000) {
    return cachedAdMobKeys;
  }
  const resp = await fetch("https://gstatic.com/admob/reward/verifier-keys.json");
  if (!resp.ok) throw new Error(`AdMob verifier keys HTTP ${resp.status}`);
  const data = await resp.json();
  const map = {};
  for (const item of data.keys || []) {
    if (item.keyId != null && item.pem) map[String(item.keyId)] = item.pem;
  }
  cachedAdMobKeys = map;
  cachedAdMobKeysAt = Date.now();
  return map;
}

async function grantRaceUnlock({ uid, raceId, date, source, limit, quotaField }) {
  const unlockRef = db.doc(`users/${uid}/unlocks/${raceId}`);
  const quotaRef = db.doc(`users/${uid}/daily_quota/${date}`);

  return db.runTransaction(async (tx) => {
    const [unlockSnap, quotaSnap] = await Promise.all([tx.get(unlockRef), tx.get(quotaRef)]);
    const usedToday = Number(quotaSnap.data()?.[quotaField] || 0);
    const decision = evaluateUnlockQuota({
      alreadyUnlocked: unlockSnap.exists,
      usedToday,
      limit,
    });
    if (!decision.allowed) {
      return { granted: false, remaining: 0 };
    }
    if (!unlockSnap.exists) {
      tx.set(unlockRef, {
        date,
        race_id: raceId,
        source,
        created_at: FieldValue.serverTimestamp(),
      });
    }
    if (decision.consumeQuota) {
      tx.set(
        quotaRef,
        { [quotaField]: usedToday + 1, updated_at: FieldValue.serverTimestamp() },
        { merge: true }
      );
    }
    return { granted: true, remaining: decision.remaining };
  });
}

/**
 * 1. Mobil Ödüllü Video Reklam SSV Doğrulama (AdMob / AppLovin B Planı)
 */
export const verifyAdUnlock = onRequest(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (req, res) => {
    if (req.method !== "GET") {
      res.status(405).send("Method Not Allowed");
      return;
    }
    const provider = String(req.query.provider || "admob");
    const parsed = parseUnlockCustomData(req.query.custom_data);
    if (!parsed) {
      res.status(400).send("Invalid custom_data");
      return;
    }

    let verified = false;
    if (provider === "applovin") {
      const secret = process.env.APPLOVIN_S2S_SECRET || "";
      verified = Boolean(secret) && timingSafeSecretMatch(req.query.secret, secret);
    } else {
      const keyId = String(req.query.key_id || "");
      const sig = String(req.query.signature || "");
      const rawQuery = req.originalUrl.includes("?") ? req.originalUrl.split("?")[1] : "";
      const keys = await getAdMobVerifierKeys();
      verified = verifyAdMobEcdsaSignature(rawQuery, sig, keys[keyId]);
    }

    if (!verified) {
      res.status(403).send("Invalid signature");
      return;
    }

    const result = await grantRaceUnlock({
      ...parsed,
      source: provider === "applovin" ? "applovin_s2s" : "admob_ssv",
      limit: MOBILE_DAILY_UNLOCK_LIMIT,
      quotaField: "mobile_unlocks",
    });

    if (!result.granted) {
      res.status(429).send("Daily mobile unlock quota exceeded");
      return;
    }
    res.status(200).json({ ok: true, remaining: result.remaining });
  }
);

/**
 * 2. Web Günlük 1 Ücretsiz Önizleme
 */
export const claimWebPreview = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    if (!request.auth?.uid) {
      throw new HttpsError("unauthenticated", "Giriş yapmanız gerekiyor.");
    }
    const raceId = String(request.data?.raceId || "").trim();
    const date = String(request.data?.date || "").trim();
    const parsed = parseUnlockCustomData(`${request.auth.uid}|${raceId}|${date}`);
    if (!parsed) {
      throw new HttpsError("invalid-argument", "Geçersiz koşu bilgisi.");
    }

    const result = await grantRaceUnlock({
      ...parsed,
      source: "web_preview",
      limit: WEB_DAILY_UNLOCK_LIMIT,
      quotaField: "web_unlocks",
    });
    if (!result.granted) {
      throw new HttpsError(
        "resource-exhausted",
        "Günlük web önizleme hakkınız doldu. Mobil uygulamada reklam izleyerek veya KENTER Pro ile açabilirsiniz."
      );
    }
    return { ok: true, remaining: result.remaining };
  }
);

/**
 * Hesabımı sil: kuponlar, kasa defteri, profil ve giriş hesabı kalıcı olarak silinir.
 * Yöneticinin açtığı üyelikler (members) buradan silinmez.
 */
export const deleteMyAccount = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    const uid = request.auth?.uid;
    if (!uid) {
      throw new HttpsError("unauthenticated", "Giriş yapmanız gerekiyor.");
    }
    if (Date.now() / 1000 - Number(request.auth.token.auth_time || 0) > 600) {
      throw new HttpsError("failed-precondition", "Güvenlik için çıkış yapıp yeniden giriş yapın, sonra silin.");
    }
    if ((await db.doc(`members/${uid}`).get()).exists) {
      throw new HttpsError("permission-denied", "Bu üyelik yönetici tarafından açıldı; silmek için bize yazın.");
    }
    await db.recursiveDelete(db.doc(`users/${uid}`));
    await db.doc(`user_profiles/${uid}`).delete();
    await db.doc(`entitlements/${uid}`).delete();
    await db.doc(`wallets/${uid}`).delete();
    await auth.deleteUser(uid);
    return { ok: true };
  }
);

/** İletişim formu (giriş gerektirmez). Mesajları yalnız yönetici okur. */
export const sendContactMessage = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    // Gizli "website" alanını yalnız otomatik doldurucular yazar: sessizce yut.
    if (request.data?.website) return { ok: true };
    const { value, error } = parseContact(request.data);
    if (error) throw new HttpsError("invalid-argument", error);

    // X-Forwarded-For'un son girdisini Google ekler; öncekileri gönderen uydurabilir.
    const ip = String(request.rawRequest?.headers["x-forwarded-for"] || request.rawRequest?.ip || "")
      .split(",").pop().trim();
    const key = createHash("sha256").update(ip).digest("hex").slice(0, 16);
    const limitRef = db.doc("contact_limits/recent");
    const allowed = await db.runTransaction(async (tx) => {
      const snap = await tx.get(limitRef);
      const rate = checkRate(snap.data()?.entries, key, Date.now());
      tx.set(limitRef, { entries: rate.recent });
      if (rate.allowed) {
        tx.create(db.collection("contact_messages").doc(), {
          ...value,
          read: false,
          created_at: FieldValue.serverTimestamp(),
        });
      }
      return rate.allowed;
    });
    if (!allowed) throw new HttpsError("resource-exhausted", "Çok fazla mesaj gönderildi. Lütfen daha sonra tekrar deneyin.");
    return { ok: true };
  }
);

async function requireAdmin(request) {
  const uid = request.auth?.uid;
  if (!uid) {
    throw new HttpsError("unauthenticated", "Giriş yapmanız gerekiyor.");
  }
  const me = (await db.doc(`members/${uid}`).get()).data();
  if (me?.active !== true || me.role !== "admin") {
    throw new HttpsError("permission-denied", "Bu işlem yalnız yöneticiye açık.");
  }
  return uid;
}

/** Yöneticinin işlem yaptığı başka bir hesabın kimliği. */
function otherUid(request, me) {
  const target = String(request.data?.uid || "");
  if (!/^[^/]{1,128}$/.test(target) || target === me) {
    throw new HttpsError("invalid-argument", "Bu işlem kendi hesabınıza uygulanamaz.");
  }
  return target;
}

/**
 * Yönetici, elle açılan üyeliklere (members) yeni şifre belirler: bu hesapların çoğunda gerçek e-posta yok.
 * Kendi kaydolan üyeler kapsam dışı; onlar e-postayla yeniler.
 */
export const setMemberPassword = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    const target = otherUid(request, await requireAdmin(request));
    const password = String(request.data?.password || "");
    if (password.length < 8 || password.length > 128) {
      throw new HttpsError("invalid-argument", "Şifre en az 8 karakter olmalı.");
    }
    if (!(await db.doc(`members/${target}`).get()).exists) {
      throw new HttpsError("permission-denied", "Yalnız yöneticinin açtığı üyeliklere şifre verilebilir.");
    }
    await auth.updateUser(target, { password });
    return { ok: true };
  }
);

/** Yönetim paneli: kendi kaydolanlar dahil bütün giriş hesapları. */
export const listAccounts = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    await requireAdmin(request);
    const accounts = [];
    let pageToken;
    do {
      const page = await auth.listUsers(1000, pageToken);
      for (const u of page.users) {
        accounts.push({
          uid: u.uid,
          email: u.email || "",
          name: u.displayName || "",
          providers: u.providerData.map((p) => p.providerId),
          disabled: u.disabled,
          created: u.metadata.creationTime || "",
        });
      }
      pageToken = page.pageToken;
    } while (pageToken);
    accounts.sort((a, b) => Date.parse(b.created) - Date.parse(a.created));
    return { accounts };
  }
);

/** Kendi kaydolan hesabı pasifleştirir/açar. Elle açılanlarda members.active kullanılır. */
export const setAccountDisabled = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    const target = otherUid(request, await requireAdmin(request));
    const disabled = request.data?.disabled === true;
    await auth.updateUser(target, { disabled });
    if (disabled) await auth.revokeRefreshTokens(target);
    return { ok: true };
  }
);

/** Hesabı bütün verisiyle kalıcı olarak siler; yanlışlığa karşı hesap adının yazılması istenir. */
export const adminDeleteAccount = onCall(
  { region: REGION, maxInstances: MAX_INSTANCES },
  async (request) => {
    const target = otherUid(request, await requireAdmin(request));
    const user = await auth.getUser(target).catch(() => null);
    if (!user) {
      throw new HttpsError("not-found", "Hesap bulunamadı. Listeyi yenileyin.");
    }
    const word = (user.email || target).split("@")[0].toLowerCase();
    if (String(request.data?.confirm || "").trim().toLowerCase() !== word) {
      throw new HttpsError("failed-precondition", "Onay için yazdığınız ad eşleşmiyor.");
    }
    await db.recursiveDelete(db.doc(`users/${target}`));
    await db.doc(`user_profiles/${target}`).delete();
    await db.doc(`entitlements/${target}`).delete();
    await db.doc(`members/${target}`).delete();
    await db.doc(`member_contacts/${target}`).delete();
    await db.doc(`wallets/${target}`).delete();
    await auth.deleteUser(target);
    return { ok: true };
  }
);

/**
 * 3. RevenueCat Abonelik Senkron Webhook'u -> Firestore + Auth Custom Claim
 */
export const revenuecatWebhook = onRequest(
  { region: REGION, maxInstances: MAX_INSTANCES, secrets: ["REVENUECAT_WEBHOOK_AUTH"] },
  async (req, res) => {
    if (req.method !== "POST") {
      res.status(405).send("Method Not Allowed");
      return;
    }
    const expectedAuth = process.env.REVENUECAT_WEBHOOK_AUTH || "";
    const providedAuth = String(req.headers.authorization || "").replace(/^Bearer\s+/i, "");
    if (!expectedAuth || !timingSafeSecretMatch(providedAuth, expectedAuth)) {
      res.status(401).send("Unauthorized");
      return;
    }

    const mapped = mapRevenueCatEvent(req.body?.event);
    if (!mapped) {
      res.status(200).json({ ignored: true });
      return;
    }

    await db.doc(`entitlements/${mapped.uid}`).set(
      {
        pro: mapped.pro,
        source: mapped.source,
        product_id: mapped.productId,
        expires_at_ms: mapped.expiresAtMs,
        last_event: mapped.eventType,
        updated_at: FieldValue.serverTimestamp(),
      },
      { merge: true }
    );

    try {
      const userRecord = await auth.getUser(mapped.uid);
      const prevClaims = userRecord.customClaims || {};
      await auth.setCustomUserClaims(mapped.uid, { ...prevClaims, pro: mapped.pro });
    } catch {
      // Kullanıcı henüz silinmişse sessiz geç
    }

    res.status(200).json({ ok: true, uid: mapped.uid, pro: mapped.pro });
  }
);

/**
 * 4. 7 Dakika Kala Canlı Değer Fırsatı Push Bildirimi (KENTER Pro)
 */
export const notifyLiveValue = onDocumentWritten(
  { document: "feeds/latest", region: REGION, maxInstances: 2 },
  async (event) => {
    const rawJson = event.data?.after?.data()?.payload_json;
    if (!rawJson) return;

    let feed;
    try {
      feed = JSON.parse(rawJson);
    } catch {
      return;
    }

    const starRaces = (feed.races || []).filter((r) => r.star && !(r.result || []).length);
    for (const r of starRaces) {
      const sentRef = db.doc(`push_sent/${r.id}`);
      const already = await sentRef.get();
      if (already.exists) continue;

      await sentRef.set({ race_id: r.id, city: r.city, sent_at: FieldValue.serverTimestamp() });
      await messaging.send({
        topic: "pro_live_value",
        notification: {
          title: `Canlı Değer · ${r.city} ${r.no}. Koşu`,
          body: `${r.post || ""} koşusu için KENTER canlı değer sinyali teyit edildi.`,
        },
        data: {
          raceId: String(r.id),
          city: String(r.city || ""),
          no: String(r.no || ""),
        },
      });
    }
  }
);
