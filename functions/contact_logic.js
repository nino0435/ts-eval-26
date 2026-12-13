/** İletişim formu: alan denetimi ve gönderim sınırı (saf işlevler). */
export const PER_SENDER_HOURLY = 3;
export const TOTAL_DAILY = 100; // biri adres değiştirip yağdırırsa toplam tavan

const clean = (v) => String(v ?? "").trim();

/** Geçerliyse {value}, değilse {error}. */
export function parseContact(data) {
  const name = clean(data?.name);
  const email = clean(data?.email);
  const message = clean(data?.message);
  if (name.length < 2 || name.length > 80) return { error: "Adınızı yazın (en az 2, en çok 80 karakter)." };
  if (email.length > 120 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return { error: "Geçerli bir e-posta adresi yazın." };
  if (message.length < 10 || message.length > 2000) return { error: "Mesajınız 10 ile 2000 karakter arasında olmalı." };
  return { value: { name, email, message } };
}

/** recent: [{k, t}] son gönderimler. İzin verilirse yeni listeyi döndürür; bir günden eskiler atılır. */
export function checkRate(recent, key, now) {
  const day = (recent || []).filter((e) => now - e.t < 86_400_000);
  const mine = day.filter((e) => e.k === key && now - e.t < 3_600_000).length;
  const allowed = mine < PER_SENDER_HOURLY && day.length < TOTAL_DAILY;
  return { allowed, recent: allowed ? [...day, { k: key, t: now }] : day };
}
