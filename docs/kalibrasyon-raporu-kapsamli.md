# Kapsamlı kalibrasyon ve yöntem testi (2026-12-13)

Önceki kısa rapor ([kalibrasyon-raporu.md](kalibrasyon-raporu.md)) bu raporla değiştirildi.

## Veri ve yöntem

- Kaynak: `data/ganyan.db` (salt okunur). Sonuçlu yarış: **109.479**. AGF kapanış verisi 2015'ten itibaren var (2005–2014'te yok), ganyan oranı 2005'ten itibaren var.
- Eğitim: 2015–2020, **28.253 yarış**. Test (dışarıda tutuldu): 2021–2026, **35.450 yarış**, 344.367 at.
- Girdi: kapanış AGF normalize edilmiş olasılık. Karşılaştırma için ganyan oranından türetilmiş olasılık ve ikisinin ortalaması.
- Eğitimde öğrenilen parametreler (kuvvet ve Platt) test döneminde değiştirilmedi.
- Metrikler: Brier, log-loss (LL), ECE (20 aralık, ağırlıklı ortalama mutlak kalibrasyon hatası). Düşük olması iyi.

## 1. Kazanma olasılığı (test 2021–2026)

| Yöntem | Brier | LL | ECE |
|---|---|---|---|
| AGF | 0,0804 | 0,2760 | 0,0039 |
| AGF^0,95 | 0,0804 | 0,2761 | 0,0057 |
| Ganyan | 0,0807 | 0,2776 | 0,0039 |
| AGF+ganyan ortalaması | **0,0802** | **0,2755** | 0,0055 |

- AGF kendi başına zaten iyi kalibre. Üstel dönüşüm (eğitimde a=0,95) bile test'te kazanç sağlamadı.
- AGF ile ganyan ortalaması LL'de en düşük, ama fark çok küçük (0,0005). Pratik bir kazanç olarak görülmemeli.
- Yıl bazında (2021–2026) AGF her yılda ganyandan biraz iyi, ortalama AGF+ganyan en iyi veya ona çok yakın.

## 2. İlk-2 ve ilk-3 olasılıkları (test 2021–2026)

| Yöntem | Brier | LL | ECE |
|---|---|---|---|
| İlk-2, Harville (AGF) | **0,1338** | **0,4191** | **0,0104** |
| İlk-2, naif (2p) | 0,1365 | 0,4831 | 0,0265 |
| İlk-3, naif (3p) | 0,1759 | 0,6981 | 0,0613 |
| İlk-3, Harville (AGF) | 0,1679 | 0,5065 | 0,0257 |
| İlk-3, Harville (AGF^0,95) | 0,1674 | 0,5047 | 0,0193 |
| İlk-3, ganyan Harville | 0,1699 | 0,5110 | 0,0238 |
| **İlk-3, Harville + Platt** | **0,1670** | **0,5029** | **0,0097** |

- Harville, naif yöntemden belirgin üstün. İlk-3'te naif yöntemin ECE'si 0,061 ile en kötü.
- Platt kalibrasyonu (b=0,80, c=−0,15; eğitimde öğrenildi) ilk-3'te ECE'yi 0,026'dan 0,010'a indirdi. Test'te de tutarlı.
- **İlk-2 için Harville zaten çok iyi kalibre** (ECE 0,010); Platt'a gerek yok.

## 3. Saha büyüklüğüne ve ırka göre (ilk-3)

| Grup | Harville | Harville + Platt |
|---|---|---|
| Saha ≤6 (n=28.499) | ECE 0,046 | ECE 0,039 |
| Saha 7–9 (n=103.748) | ECE 0,034 | ECE 0,019 |
| Saha 10–12 (n=125.829) | ECE 0,023 | ECE 0,007 |
| Saha 13+ (n=86.291) | ECE 0,024 | ECE 0,011 |
| Arap | ECE 0,025 | ECE 0,007 |
| İngiliz | ECE 0,026 | ECE 0,013 |

- **Küçük sahalarda (≤6 at) kalibrasyon hâlâ en zayıf.** Platt yardım ediyor ama tam düzeltmiyor. Saha büyüklüğüne özel bir kalibrasyon katsayısı düşünülebilir; bunu ayrıca test etmek gerekir.
- Arap ve İngiliz atlarında Platt hem düzeltir hem tutarlıdır.

## 4. Sıralı üçlü (Harville, realized triple, ortalama −ln P)

| Saha | Harville | Rastgele baz | Yarış sayısı |
|---|---|---|---|
| ≤6 | 3,79 | 4,46 | 5.140 |
| 7–9 | 5,05 | 5,81 | 12.901 |
| 10–12 | 5,93 | 6,87 | 11.497 |
| 13+ | 6,78 | 7,80 | 5.912 |

Harville, her saha büyüklüğünde rastgele tahminden yaklaşık 1 birim (ln) daha iyi.

## 5. Piyasanın uzun dönem kalibrasyonu (ganyan, 2005–2026)

- Yıllık ECE her zaman **0,003–0,013** aralığında. 2005–2014'te ortalama ~0,009, 2019 sonrası ~0,005.
- LL 2005–2026 boyunca 0,25–0,29 arasında dalgalanıyor, sistematik bir kayma görülmüyor. Piyasa tutarlı biçimde kalibre.

## 6. Monte Carlo doğrulaması (300 test yarışı, ilk-3 üyeliği)

| N | Ortalama mutlak hata | Süre (300 yarış) |
|---|---|---|
| 1.000 | 0,95 puan | 0,5 s |
| 10.000 | 0,30 puan | 4,6 s |
| 100.000 | 0,095 puan | 48 s |

Monte Carlo, Harville'in kapalı formülüne yakınsıyor. Hata N ile `1/√N` oranında azalıyor. Harville yarış başına ~0,1 ms; 10.000 denemeli MC ~15 ms. Yani Harville ~150 kat hızlı ve tam sonuç veriyor.

## 7. Kayıtlı `v1_agf` tahminleri (önceki raporda da)

Yalnızca 245 yarış (Ekim–Kasım 2026, 2.470 at). Kazanma LL: v1_agf **0,2752**, AGF **0,2629**. Kayıtlı model bu pencerede AGF'nin gerisinde. Sitedeki "Model %" değerinin kalibrasyonu için bu küçük örnek yeterli değil.

## Sınırlar

- **Bootstrap aralıklarının kapsamı test edilmedi.** Girdi belirsizliği hakkında bir varsayım gerektirir; bu varsayım olmadan kapsam ölçülemez.
- **Kapanış AGF kullanıldı.** Kapanış AGF, yarıştan önce görünen erken AGF'den daha bilgilendirici. Sitede yarıştan önce gösterilen olasılıkların başarısı bu sonuçlardan düşük olacaktır.
- Platt katsayıları tek bir eğitim penceresinden (2015–2020) öğrenildi. Test dönemi (2021–2026) dışarıda tutuldu, ama yeniden eğitim (yıl bazlı walk-forward) yapılmadı.
- 2005–2014 için AGF yok; bu dönemde yalnızca ganyan kalibrasyonu ölçüldü.
- Çiftli (dead heat), sonuçsuz ve eksik oranlı yarışlar dışarıda.
- Saha ≤6 için ayrı kalibrasyon katsayısı test edilmedi.

## Öneriler

1. **İlk-2 ve sıralı üçlü:** Harville (ham). Kalibre, hızlı, test edilmiş.
2. **İlk-3:** Harville + Platt (b=0,80, c=−0,15). Bunun sitede gösterilmesi, ham Harville'e göre belirgin iyileşme.
3. **Kazanma olasılığı:** AGF yeterli. AGF+ganyan ortalaması LL'de çok küçük bir kazanç veriyor; ek karmaşıklığa değmez.
4. **Monte Carlo:** üretimde kullanılmaz; doğrulama için kalır.
5. **Model %:** Sitedeki model yüzdesi, AGF'nin üstüne bir katkı kanıtlanmadan kullanılmamalı. Bunun için `predictions` tablosunda büyük bir geriye dönük test gerekir.
6. **Küçük sahalar:** ayrı kalibrasyon katsayısı için ayrı bir çalışma.
