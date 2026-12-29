# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,375 (100) | 8,375 (100) | 8,375 (100) | 8,408 (104) | 8,152 (119) | 8,622 (103) | 3,988 (405) |
| Cesur Cemal | 9,250 (99) | 9,250 (99) | 9,250 (99) | 9,050 (103) | 8,162 (117) | 8,558 (102) | 1,880 (312) |
| Bitik Bilal | 20,031 (140) | 20,031 (140) | 20,031 (140) | 20,187 (146) | 0 (10) | 0 (29) | 14,536 (156) |
| Mantıklı Mehmet | 7,862 (116) | 7,802 (116) | 8,138 (116) | 8,218 (124) | 7,598 (122) | 8,385 (103) | 3,475 (405) |
| Değerci Deniz | 11,012 (43) | 10,550 (47) | 9,572 (55) | 10,038 (66) | 11,415 (185) | 10,870 (76) | 10,138 (64) |
| Stratejik Selin | 10,594 (43) | 9,575 (47) | 8,527 (55) | 8,828 (65) | 13,388 (146) | 9,899 (76) | 9,055 (64) |
| Plase Pınar | 9,452 (57) | 9,455 (55) | 9,518 (57) | 9,305 (61) | 9,542 (59) | 9,290 (61) | 8,768 (262) |
| Dengeli Derya | 11,195 (28) | 10,492 (30) | 9,570 (36) | 9,715 (43) | 8,865 (123) | 9,545 (45) | 9,815 (41) |
| İkili İlhan | 9,142 (94) | 9,065 (93) | 9,098 (93) | 9,158 (101) | 8,405 (99) | 9,105 (82) | 6,360 (378) |
| Sıralı Sibel | 8,735 (116) | 8,898 (116) | 9,095 (116) | 8,765 (124) | 10,272 (124) | 8,802 (104) | 2,550 (405) |
| Üçlü Ümit | 10,620 (72) | 10,420 (76) | 9,884 (77) | 10,057 (83) | 9,034 (79) | 8,198 (60) | 8,945 (218) |
| Çifte Çağla | 7,525 (116) | 7,112 (116) | 7,298 (116) | 7,450 (124) | 7,430 (124) | 6,700 (104) | 10,000 (0) |
| Rastgele Remzi | 8,432 (116) | 8,432 (116) | 8,432 (116) | 9,108 (124) | 9,335 (120) | 8,105 (101) | -3,480 (400) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,253 (30) | 2,338 (48) | 10,000 (0) |
| Kuponcu Kemal | 7,157 (25) | 7,157 (25) | 7,157 (25) | 7,157 (25) | 5,322 (29) | 3,247 (50) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,375 | 100 | 44.0% | 0 | 0 |
| Cesur Cemal | 9,250 | 99 | 8.1% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 7,862 | 116 | 40.5% | 0 | 0 |
| Değerci Deniz | 11,012 | 43 | 18.6% | 0 | 0 |
| Stratejik Selin | 10,594 | 43 | 18.6% | 0 | 0 |
| Plase Pınar | 9,452 | 57 | 63.2% | 0 | 59 |
| Dengeli Derya | 11,195 | 28 | 39.3% | 0 | 15 |
| İkili İlhan | 9,142 | 94 | 24.5% | 0 | 22 |
| Sıralı Sibel | 8,735 | 116 | 15.5% | 0 | 0 |
| Üçlü Ümit | 10,620 | 72 | 23.6% | 0 | 44 |
| Çifte Çağla | 7,525 | 116 | 12.9% | 0 | 0 |
| Rastgele Remzi | 8,432 | 116 | 13.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,157 | 25 | 12.0% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,375 | 100 | 44.0% | 0 | 0 |
| Cesur Cemal | 9,250 | 99 | 8.1% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 7,802 | 116 | 39.7% | 0 | 0 |
| Değerci Deniz | 10,550 | 47 | 14.9% | 0 | 0 |
| Stratejik Selin | 9,575 | 47 | 14.9% | 0 | 0 |
| Plase Pınar | 9,455 | 55 | 61.8% | 0 | 61 |
| Dengeli Derya | 10,492 | 30 | 26.7% | 0 | 17 |
| İkili İlhan | 9,065 | 93 | 23.7% | 0 | 23 |
| Sıralı Sibel | 8,898 | 116 | 14.7% | 0 | 0 |
| Üçlü Ümit | 10,420 | 76 | 22.4% | 0 | 40 |
| Çifte Çağla | 7,112 | 116 | 11.2% | 0 | 0 |
| Rastgele Remzi | 8,432 | 116 | 13.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,157 | 25 | 12.0% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,375 | 100 | 44.0% | 0 | 0 |
| Cesur Cemal | 9,250 | 99 | 8.1% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 8,138 | 116 | 43.1% | 0 | 0 |
| Değerci Deniz | 9,572 | 55 | 12.7% | 0 | 0 |
| Stratejik Selin | 8,527 | 55 | 12.7% | 0 | 0 |
| Plase Pınar | 9,518 | 57 | 64.9% | 0 | 59 |
| Dengeli Derya | 9,570 | 36 | 22.2% | 0 | 19 |
| İkili İlhan | 9,098 | 93 | 24.7% | 0 | 23 |
| Sıralı Sibel | 9,095 | 116 | 15.5% | 0 | 0 |
| Üçlü Ümit | 9,884 | 77 | 19.5% | 0 | 39 |
| Çifte Çağla | 7,298 | 116 | 12.1% | 0 | 0 |
| Rastgele Remzi | 8,432 | 116 | 13.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,157 | 25 | 12.0% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,408 | 104 | 45.2% | 0 | 0 |
| Cesur Cemal | 9,050 | 103 | 7.8% | 1 | 0 |
| Bitik Bilal | 20,187 | 146 | 39.0% | 0 | 0 |
| Mantıklı Mehmet | 8,218 | 124 | 44.4% | 0 | 0 |
| Değerci Deniz | 10,038 | 66 | 15.2% | 0 | 0 |
| Stratejik Selin | 8,828 | 65 | 15.4% | 0 | 0 |
| Plase Pınar | 9,305 | 61 | 62.3% | 0 | 63 |
| Dengeli Derya | 9,715 | 43 | 27.9% | 0 | 23 |
| İkili İlhan | 9,158 | 101 | 24.8% | 0 | 23 |
| Sıralı Sibel | 8,765 | 124 | 15.3% | 0 | 0 |
| Üçlü Ümit | 10,057 | 83 | 20.5% | 0 | 41 |
| Çifte Çağla | 7,450 | 124 | 13.7% | 0 | 0 |
| Rastgele Remzi | 9,108 | 124 | 14.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,157 | 25 | 12.0% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,152 | 119 | 34.5% | 4 | 1 |
| Cesur Cemal | 8,162 | 117 | 8.5% | 5 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 164 |
| Mantıklı Mehmet | 7,598 | 122 | 36.1% | 4 | 2 |
| Değerci Deniz | 11,415 | 185 | 17.3% | 6 | 1 |
| Stratejik Selin | 13,388 | 146 | 18.5% | 6 | 34 |
| Plase Pınar | 9,542 | 59 | 62.7% | 4 | 65 |
| Dengeli Derya | 8,865 | 123 | 29.3% | 6 | 63 |
| İkili İlhan | 8,405 | 99 | 17.2% | 4 | 25 |
| Sıralı Sibel | 10,272 | 124 | 15.3% | 4 | 0 |
| Üçlü Ümit | 9,034 | 79 | 13.9% | 4 | 45 |
| Çifte Çağla | 7,430 | 124 | 12.9% | 4 | 0 |
| Rastgele Remzi | 9,335 | 120 | 15.0% | 4 | 4 |
| Altılı Ayşe | 12,253 | 30 | 3.3% | 1 | 0 |
| Kuponcu Kemal | 5,322 | 29 | 3.4% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,622 | 103 | 36.9% | 4 | 1 |
| Cesur Cemal | 8,558 | 102 | 8.8% | 5 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 121 |
| Mantıklı Mehmet | 8,385 | 103 | 36.9% | 4 | 1 |
| Değerci Deniz | 10,870 | 76 | 17.1% | 5 | 0 |
| Stratejik Selin | 9,899 | 76 | 17.1% | 5 | 0 |
| Plase Pınar | 9,290 | 61 | 52.5% | 4 | 43 |
| Dengeli Derya | 9,545 | 45 | 28.9% | 5 | 31 |
| İkili İlhan | 9,105 | 82 | 18.3% | 4 | 22 |
| Sıralı Sibel | 8,802 | 104 | 12.5% | 4 | 0 |
| Üçlü Ümit | 8,198 | 60 | 10.0% | 4 | 44 |
| Çifte Çağla | 6,700 | 104 | 6.7% | 4 | 0 |
| Rastgele Remzi | 8,105 | 101 | 13.9% | 4 | 3 |
| Altılı Ayşe | 2,338 | 48 | 4.2% | 3 | 0 |
| Kuponcu Kemal | 3,247 | 50 | 6.0% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 3,988 | 405 | 31.1% | 1 | 0 |
| Cesur Cemal | 1,880 | 312 | 4.8% | 1 | 1 |
| Bitik Bilal | 14,536 | 156 | 34.0% | 0 | 0 |
| Mantıklı Mehmet | 3,475 | 405 | 29.6% | 1 | 0 |
| Değerci Deniz | 10,138 | 64 | 15.6% | 0 | 0 |
| Stratejik Selin | 9,055 | 64 | 15.6% | 0 | 0 |
| Plase Pınar | 8,768 | 262 | 50.8% | 1 | 143 |
| Dengeli Derya | 9,815 | 41 | 29.3% | 0 | 23 |
| İkili İlhan | 6,360 | 378 | 15.3% | 1 | 27 |
| Sıralı Sibel | 2,550 | 405 | 7.9% | 1 | 0 |
| Üçlü Ümit | 8,945 | 218 | 10.6% | 1 | 187 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -3,480 | 400 | 7.8% | 1 | 5 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 93 | 13 | 3 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 93 | 13 | 3 | 724.10 |
| 4'LÜ GANYAN | Altılı Ayşe | 51 | 6 | 2 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 51 | 5 | 2 | 1,179.13 |
| 5'Lİ GANYAN | Altılı Ayşe | 62 | 2 | 3 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 62 | 5 | 3 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 20 | 1 | 2 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 20 | 0 | 2 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 41 | 2 | 2 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 41 | 3 | 2 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 186 | 25 | 11 | 215.60 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 104 | 0 | 4 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 66 | 1 | 7 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 67 | 3 | 7 | 89.99 |
