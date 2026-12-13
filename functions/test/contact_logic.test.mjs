import assert from "node:assert/strict";
import { test } from "node:test";
import { PER_SENDER_HOURLY, TOTAL_DAILY, checkRate, parseContact } from "../contact_logic.js";

const ok = { name: " Ali ", email: "ali@ornek.com", message: "Merhaba, bir sorum var." };

test("form alanları kırpılır ve denetlenir", () => {
  assert.equal(parseContact(ok).value.name, "Ali");
  assert.ok(parseContact({ ...ok, name: "A" }).error);
  assert.ok(parseContact({ ...ok, email: "ali@ornek" }).error);
  assert.ok(parseContact({ ...ok, message: "kısa" }).error);
  assert.ok(parseContact({ ...ok, message: "x".repeat(2001) }).error);
  assert.ok(parseContact(null).error);
});

test("aynı gönderen saatte sınırlı, bir saat sonra yeniden açılır", () => {
  let recent = [];
  for (let i = 0; i < PER_SENDER_HOURLY; i++) ({ recent } = checkRate(recent, "a", 1000 + i));
  assert.equal(checkRate(recent, "a", 2000).allowed, false);
  assert.equal(checkRate(recent, "b", 2000).allowed, true);
  assert.equal(checkRate(recent, "a", 1000 + 3_600_001).allowed, true);
});

test("günlük toplam tavan ve eski kayıtların silinmesi", () => {
  const full = Array.from({ length: TOTAL_DAILY }, (_, i) => ({ k: `k${i}`, t: 0 }));
  assert.equal(checkRate(full, "yeni", 1000).allowed, false);
  assert.deepEqual(checkRate(full, "yeni", 86_400_000).recent, [{ k: "yeni", t: 86_400_000 }]);
});
