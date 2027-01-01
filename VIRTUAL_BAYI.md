# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,002 (112) | 8,002 (112) | 8,002 (112) | 8,035 (116) | 7,798 (131) | 8,268 (115) | 3,675 (456) |
| Cesur Cemal | 9,302 (111) | 9,302 (111) | 9,302 (111) | 9,102 (115) | 7,690 (129) | 8,085 (114) | 1,752 (356) |
| Bitik Bilal | 21,181 (152) | 21,181 (152) | 21,181 (152) | 21,337 (158) | 0 (10) | 0 (29) | 32,306 (174) |
| Mantıklı Mehmet | 7,850 (128) | 7,790 (128) | 7,990 (128) | 8,070 (136) | 7,448 (134) | 7,952 (115) | 3,378 (456) |
| Değerci Deniz | 10,912 (50) | 10,400 (55) | 9,422 (63) | 9,838 (75) | 11,340 (202) | 10,720 (84) | 9,938 (73) |
| Stratejik Selin | 10,554 (50) | 9,552 (55) | 8,483 (63) | 8,889 (74) | 13,322 (162) | 9,899 (76) | 9,176 (73) |
| Plase Pınar | 9,480 (66) | 9,445 (63) | 9,545 (66) | 9,295 (69) | 9,482 (65) | 9,052 (69) | 8,818 (297) |
| Dengeli Derya | 11,318 (33) | 10,615 (35) | 9,790 (42) | 10,030 (49) | 9,152 (137) | 9,535 (52) | 10,130 (47) |
| İkili İlhan | 8,895 (104) | 8,818 (103) | 8,850 (103) | 8,910 (111) | 8,010 (109) | 8,555 (93) | 5,972 (427) |
| Sıralı Sibel | 8,385 (128) | 8,548 (128) | 8,745 (128) | 8,415 (136) | 9,672 (136) | 8,202 (116) | 2,040 (456) |
| Üçlü Ümit | 10,420 (81) | 10,220 (85) | 9,684 (86) | 9,857 (92) | 9,104 (86) | 8,068 (71) | 8,444 (245) |
| Çifte Çağla | 7,112 (128) | 6,700 (128) | 6,885 (128) | 7,038 (136) | 6,830 (136) | 6,100 (116) | 10,000 (0) |
| Rastgele Remzi | 7,832 (128) | 7,832 (128) | 7,832 (128) | 8,508 (136) | 8,735 (132) | 7,505 (113) | -4,992 (450) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 11,713 (33) | 1,251 (54) | 10,000 (0) |
| Kuponcu Kemal | 6,614 (28) | 6,614 (28) | 6,614 (28) | 6,614 (28) | 4,762 (32) | 2,139 (56) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,002 | 112 | 42.0% | 0 | 0 |
| Cesur Cemal | 9,302 | 111 | 8.1% | 1 | 0 |
| Bitik Bilal | 21,181 | 152 | 38.2% | 0 | 0 |
| Mantıklı Mehmet | 7,850 | 128 | 40.6% | 0 | 0 |
| Değerci Deniz | 10,912 | 50 | 18.0% | 0 | 0 |
| Stratejik Selin | 10,554 | 50 | 18.0% | 0 | 0 |
| Plase Pınar | 9,480 | 66 | 62.1% | 0 | 62 |
| Dengeli Derya | 11,318 | 33 | 42.4% | 0 | 17 |
| İkili İlhan | 8,895 | 104 | 24.0% | 0 | 24 |
| Sıralı Sibel | 8,385 | 128 | 14.8% | 0 | 0 |
| Üçlü Ümit | 10,420 | 81 | 22.2% | 0 | 47 |
| Çifte Çağla | 7,112 | 128 | 12.5% | 0 | 0 |
| Rastgele Remzi | 7,832 | 128 | 12.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,614 | 28 | 10.7% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,002 | 112 | 42.0% | 0 | 0 |
| Cesur Cemal | 9,302 | 111 | 8.1% | 1 | 0 |
| Bitik Bilal | 21,181 | 152 | 38.2% | 0 | 0 |
| Mantıklı Mehmet | 7,790 | 128 | 39.8% | 0 | 0 |
| Değerci Deniz | 10,400 | 55 | 14.5% | 0 | 0 |
| Stratejik Selin | 9,552 | 55 | 14.5% | 0 | 0 |
| Plase Pınar | 9,445 | 63 | 60.3% | 0 | 65 |
| Dengeli Derya | 10,615 | 35 | 31.4% | 0 | 20 |
| İkili İlhan | 8,818 | 103 | 23.3% | 0 | 25 |
| Sıralı Sibel | 8,548 | 128 | 14.1% | 0 | 0 |
| Üçlü Ümit | 10,220 | 85 | 21.2% | 0 | 43 |
| Çifte Çağla | 6,700 | 128 | 10.9% | 0 | 0 |
| Rastgele Remzi | 7,832 | 128 | 12.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,614 | 28 | 10.7% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,002 | 112 | 42.0% | 0 | 0 |
| Cesur Cemal | 9,302 | 111 | 8.1% | 1 | 0 |
| Bitik Bilal | 21,181 | 152 | 38.2% | 0 | 0 |
| Mantıklı Mehmet | 7,990 | 128 | 42.2% | 0 | 0 |
| Değerci Deniz | 9,422 | 63 | 12.7% | 0 | 0 |
| Stratejik Selin | 8,483 | 63 | 12.7% | 0 | 0 |
| Plase Pınar | 9,545 | 66 | 63.6% | 0 | 62 |
| Dengeli Derya | 9,790 | 42 | 28.6% | 0 | 21 |
| İkili İlhan | 8,850 | 103 | 24.3% | 0 | 25 |
| Sıralı Sibel | 8,745 | 128 | 14.8% | 0 | 0 |
| Üçlü Ümit | 9,684 | 86 | 18.6% | 0 | 42 |
| Çifte Çağla | 6,885 | 128 | 11.7% | 0 | 0 |
| Rastgele Remzi | 7,832 | 128 | 12.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,614 | 28 | 10.7% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,035 | 116 | 43.1% | 0 | 0 |
| Cesur Cemal | 9,102 | 115 | 7.8% | 1 | 0 |
| Bitik Bilal | 21,337 | 158 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 8,070 | 136 | 43.4% | 0 | 0 |
| Değerci Deniz | 9,838 | 75 | 14.7% | 0 | 0 |
| Stratejik Selin | 8,889 | 74 | 14.9% | 0 | 0 |
| Plase Pınar | 9,295 | 69 | 60.9% | 0 | 67 |
| Dengeli Derya | 10,030 | 49 | 32.7% | 0 | 26 |
| İkili İlhan | 8,910 | 111 | 24.3% | 0 | 25 |
| Sıralı Sibel | 8,415 | 136 | 14.7% | 0 | 0 |
| Üçlü Ümit | 9,857 | 92 | 19.6% | 0 | 44 |
| Çifte Çağla | 7,038 | 136 | 13.2% | 0 | 0 |
| Rastgele Remzi | 8,508 | 136 | 13.2% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,614 | 28 | 10.7% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,798 | 131 | 33.6% | 4 | 1 |
| Cesur Cemal | 7,690 | 129 | 8.5% | 5 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 182 |
| Mantıklı Mehmet | 7,448 | 134 | 36.6% | 4 | 2 |
| Değerci Deniz | 11,340 | 202 | 17.3% | 6 | 2 |
| Stratejik Selin | 13,322 | 162 | 17.9% | 6 | 36 |
| Plase Pınar | 9,482 | 65 | 61.5% | 4 | 71 |
| Dengeli Derya | 9,152 | 137 | 29.9% | 6 | 67 |
| İkili İlhan | 8,010 | 109 | 16.5% | 4 | 27 |
| Sıralı Sibel | 9,672 | 136 | 14.0% | 4 | 0 |
| Üçlü Ümit | 9,104 | 86 | 14.0% | 4 | 50 |
| Çifte Çağla | 6,830 | 136 | 11.8% | 4 | 0 |
| Rastgele Remzi | 8,735 | 132 | 13.6% | 4 | 4 |
| Altılı Ayşe | 11,713 | 33 | 3.0% | 1 | 0 |
| Kuponcu Kemal | 4,762 | 32 | 3.1% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,268 | 115 | 35.7% | 4 | 1 |
| Cesur Cemal | 8,085 | 114 | 8.8% | 5 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 139 |
| Mantıklı Mehmet | 7,952 | 115 | 34.8% | 4 | 1 |
| Değerci Deniz | 10,720 | 84 | 16.7% | 3 | 1 |
| Stratejik Selin | 9,899 | 76 | 17.1% | 12 | 0 |
| Plase Pınar | 9,052 | 69 | 49.3% | 4 | 47 |
| Dengeli Derya | 9,535 | 52 | 28.8% | 3 | 33 |
| İkili İlhan | 8,555 | 93 | 16.1% | 4 | 23 |
| Sıralı Sibel | 8,202 | 116 | 11.2% | 4 | 0 |
| Üçlü Ümit | 8,068 | 71 | 9.9% | 4 | 45 |
| Çifte Çağla | 6,100 | 116 | 6.0% | 4 | 0 |
| Rastgele Remzi | 7,505 | 113 | 12.4% | 4 | 3 |
| Altılı Ayşe | 1,251 | 54 | 3.7% | 3 | 0 |
| Kuponcu Kemal | 2,139 | 56 | 5.4% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 3,675 | 456 | 31.4% | 1 | 0 |
| Cesur Cemal | 1,752 | 356 | 5.1% | 1 | 1 |
| Bitik Bilal | 32,306 | 174 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 3,378 | 456 | 30.3% | 1 | 0 |
| Değerci Deniz | 9,938 | 73 | 15.1% | 0 | 0 |
| Stratejik Selin | 9,176 | 73 | 15.1% | 0 | 0 |
| Plase Pınar | 8,818 | 297 | 51.5% | 1 | 159 |
| Dengeli Derya | 10,130 | 47 | 34.0% | 0 | 26 |
| İkili İlhan | 5,972 | 427 | 15.5% | 1 | 29 |
| Sıralı Sibel | 2,040 | 456 | 7.9% | 1 | 0 |
| Üçlü Ümit | 8,444 | 245 | 10.6% | 1 | 211 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -4,992 | 450 | 7.8% | 1 | 6 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 105 | 13 | 3 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 105 | 14 | 3 | 783.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 57 | 6 | 2 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 57 | 5 | 2 | 1,179.13 |
| 5'Lİ GANYAN | Altılı Ayşe | 71 | 2 | 2 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 71 | 5 | 2 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 25 | 1 | 2 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 25 | 0 | 2 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 47 | 2 | 2 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 47 | 3 | 2 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 209 | 30 | 4 | 239.10 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 107 | 0 | 2 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 76 | 1 | 2 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 77 | 3 | 2 | 89.99 |
