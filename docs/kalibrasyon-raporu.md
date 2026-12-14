# Kalibrasyon ve yöntem testi (2026-12-13)

Veri: `data/ganyan.db`, 26.10.2024–01.12.2026, sonucu ve kapanış AGF'si olan 13.051 yarış. Eğitim: 7.408 yarış (2026 öncesi), test: 5.643 yarış (2026). Girdi: kapanış AGF'si normalize edilmiş olasılık. Komut dosyaları: `/private/tmp/claude-501/s/561073226236/scratchpad/calib*.py`.

## Sonuçlar

**1. Kazanma olasılığı (AGF).** Brier 0,0797, log-loss 0,2736. Kuvvet dönüşümü (p^a) testi a=1'de en iyi çıktı: AGF kazanma olasılığında zaten kalibre. Dönüşüm gerekmiyor.

**2. İlk-3 olasılığı, Harville.** Tüm veri: Brier 0,1670, log-loss 0,5049. Naif baz (min(1, 3p)): Brier 0,1754, log-loss 0,7095. Harville belirgin üstün.
Ama kalibrasyon sistematik olarak kötü: düşük tahminler az (0–0,1 aralığında tahmin 0,05, gerçek 0,07), yüksek tahminler fazla (0,9–1,0 aralığında tahmin 0,95, gerçek 0,86). Harville olasılıkları olduğundan daha uçlarda gösteriyor.

**3. Platt kalibrasyonu (eğitimde öğrenildi, testte doğrulandı).** Logit dönüşümü: `q = sigmoid(−0,12 + 0,8 · logit(p))`.
Test ilk-3 log-loss: Harville 0,4957 → Platt 0,4904. Kalibrasyon eğrisi düzeldi (örn. 0,8–0,9 aralığında tahmin 0,847, gerçek 0,807). Kazanım küçük ama tutarlı.

**4. Sıralı üçlü (realized triple).** Harville ortalama −ln P = 5,456; rastgele baz 6,311. Harville rastgele tahminden belirgin iyi.

**5. Monte Carlo (Plackett-Luce örnekleme) vs Harville**, ilk 10 yarışta ilk-3 uyeliği için ortalama mutlak hata:

| N | Hata (puan) | 10 yarış süresi |
|---|---|---|
| 1.000 | 1,04 | 0,0 s |
| 10.000 | 0,33 | 0,3 s |
| 100.000 | 0,09 | 2,6 s |

Harville tüm 13.051 yarış için 1,5 s sürdü: yarış başına ~0,12 ms. 10.000 denemeli MC yarış başına ~30 ms. Yani Harville yaklaşık 250 kat hızlı ve tam sonuç veriyor; MC'nin hata değeri sıfır değil ama 100.000 deneme bile bu modelde Harville'e göre bir kazanç sağlamıyor.

**6. Kayıtlı `v1_agf` tahminleri.** 245 yarış (yalnızca Ekim–Kasım 2026, 2.470 at): log-loss v1_agf 0,2752, AGF 0,2629. Yani kayıtlı model bu küçük pencerede AGF'nin gerisinde.

## Sınırlar

- **Kapanış AGF'si kullanıldı.** Kapanış AGF, yarışa önce görülebilen erken AGF'den daha bilgilendirici. Sitede yarıştan önce gösterilen olasılıkların başarısı bu sonuçlardan biraz daha düşük olacaktır.
- **Site modeli test edilmedi.** Sitedeki "Model %" kaynağı için yeterli geçmiş tahmin yok (yalnızca 245 yarış). Kalibrasyon ve yöntem kararları şu an AGF girdisine dayanıyor.
- **Bootstrap aralığı test edilmedi.** Aralığın kapsama oranını ölçmek için girdi belirsizliği için bir varsayım gerekir; bu varsayım olmadan test anlamsız.
- MC hata tablosu yalnızca 10 yarışa dayanıyor.
- 351 yarış AGF eksikliği nedeniyle atlandı; çiftli (dead heat) ve sonuçsuz yarışlar da dışarıda.

## Öneriler

1. Sıralı üçlü, ilk ikide, ilk üçte için **Harville** kullanın (tam, hızlı).
2. İlk-3 gösteriminde **Platt kalibrasyonunu** (b=0,8, c=−0,12) ekleyin; kazanım küçük ama tutarlı.
3. **Monte Carlo'yu üretimde kullanmayın**; yalnızca Harville'i doğrulamak için tutun.
4. Kazanma olasılığı için **dönüşüm gerekmiyor** (AGF kalibre).
5. Sitedeki "Model %" iddiasından önce, `predictions` tablosu için büyük bir geriye dönük test yapın; şu an kayıtlı model AGF'nin gerisinde.
