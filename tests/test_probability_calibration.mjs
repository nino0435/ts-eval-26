import test from "node:test";
import assert from "node:assert/strict";
import {
  computeHitProb,
  harvilleTopK,
  harvilleTripleProb,
  plattCalibrate,
} from "../site/coupon_math.js";

const close = (a, b, eps = 1e-9) => assert.ok(Math.abs(a - b) < eps, `${a} != ${b}`);

test("harville: ilk-2 toplamı 2, ilk-3 toplamı 3", () => {
  const { top2, top3 } = harvilleTopK([0.4, 0.25, 0.15, 0.1, 0.06, 0.04]);
  close(top2.reduce((a, b) => a + b, 0), 2, 1e-7);
  close(top3.reduce((a, b) => a + b, 0), 3, 1e-7);
});

test("harville: bilinen değer (p=[0.5,0.3,0.2])", () => {
  const { top2 } = harvilleTopK([0.5, 0.3, 0.2]);
  // P(0 ilk ikide) = 0.5 + 0.5 * (0.3/0.7 + 0.2/0.8)
  close(top2[0], 0.5 + 0.5 * (0.3 / 0.7 + 0.2 / 0.8), 1e-9);
});

test("harville: sıralı üçlü olasılıkları n=4 için toplam 1", () => {
  const p = [0.4, 0.3, 0.2, 0.1];
  let total = 0;
  for (let w = 0; w < 4; w++)
    for (let s = 0; s < 4; s++)
      for (let t = 0; t < 4; t++) {
        const v = harvilleTripleProb(p, w, s, t);
        if (v !== null) total += v;
      }
  close(total, 1, 1e-9);
});

test("harville: sıralı üçlü, ilk-3 tutarlılığı (w birinci olma ihtimali p_w)", () => {
  const p = [0.5, 0.3, 0.2];
  close(harvilleTripleProb(p, 0, 1, 2), 0.5 * (0.3 / 0.5) * (0.2 / 0.2), 1e-12);
});

test("harville: girdi normalize edilir (toplamı 1 değilse aynı sonuç)", () => {
  const a = harvilleTopK([0.5, 0.3, 0.2]).top3;
  const b = harvilleTopK([50, 30, 20]).top3;
  a.forEach((v, i) => close(v, b[i], 1e-9));
});

test("harville: geçersiz girdi null döner", () => {
  assert.equal(harvilleTopK([0.5, 0.5]), null);
  assert.equal(harvilleTopK([0, 0, 0]), null);
  assert.equal(harvilleTripleProb([0.5, 0.3, 0.2], 0, 0, 1), null);
});

test("platt: b=1, c=0 kimlik dönüşümü", () => {
  close(plattCalibrate(0.3, 1, 0), 0.3, 1e-9);
  close(plattCalibrate(0.8, 1, 0), 0.8, 1e-9);
});

test("platt: monoton artan ve (0,1) aralığında", () => {
  let prev = -1;
  for (let x = 0.01; x < 1; x += 0.05) {
    const y = plattCalibrate(x);
    assert.ok(y > 0 && y < 1);
    assert.ok(y > prev);
    prev = y;
  }
});

test("platt: varsayılan katsayılar yüksek olasılığı aşağı çeker (ilk-3 aşırı kendinden emin)", () => {
  assert.ok(plattCalibrate(0.95) < 0.95);
  assert.ok(plattCalibrate(0.05) > 0.05);
});

// Bağımsız Harville "ilk 2" birleşimi (referans)
function harvilleTop2Union(p, S) {
  const inS = new Set(S);
  let none = 0;
  for (let j = 0; j < p.length; j++) {
    if (inS.has(j)) continue;
    for (let k = 0; k < p.length; k++) {
      if (k === j || inS.has(k)) continue;
      none += (p[j] * p[k]) / (1 - p[j]);
    }
  }
  return 1 - none;
}

const P8 = [0.3, 0.2, 0.15, 0.12, 0.1, 0.06, 0.04, 0.03];
const legsOf = (p) => [p.map((x, i) => ({ n: i + 1, p: x, agf: x * 100, out: false }))];

test("plase-7: tek at seçimi Harville ilk-2 ile eşleşir", () => {
  const legs = legsOf(P8);
  close(computeHitProb(legs, [[1]], true), harvilleTop2Union(P8, [0]), 1e-9);
  close(computeHitProb(legs, [[7]], true), harvilleTop2Union(P8, [6]), 1e-9);
});

test("plase-7: çoklu seçimde Harville ilk-2 ile eşleşir", () => {
  const legs = legsOf(P8);
  close(computeHitProb(legs, [[1, 6, 8]], true), harvilleTop2Union(P8, [0, 5, 7]), 1e-9);
});

test("plase-7: tüm atlar seçilirse 1, sınırlar içinde kalır", () => {
  const legs = legsOf(P8);
  close(computeHitProb(legs, [[1, 2, 3, 4, 5, 6, 7, 8]], true), 1, 1e-9);
  const v = computeHitProb(legs, [[1, 2]], true);
  assert.ok(v > 0 && v <= 1);
});

test("plase-7: seçim büyüdükçe olasılık artar", () => {
  const legs = legsOf(P8);
  const a = computeHitProb(legs, [[1]], true);
  const b = computeHitProb(legs, [[1, 2]], true);
  const c = computeHitProb(legs, [[1, 2, 3]], true);
  assert.ok(a < b && b < c);
});
