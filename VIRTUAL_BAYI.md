# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,405 (92) | 8,405 (92) | 8,405 (92) | 8,438 (96) | 8,340 (111) | 8,810 (95) | 4,182 (373) |
| Cesur Cemal | 9,600 (92) | 9,600 (92) | 9,600 (92) | 9,400 (96) | 7,748 (110) | 8,142 (95) | 3,230 (285) |
| Bitik Bilal | 19,529 (128) | 19,529 (128) | 19,529 (128) | 19,685 (134) | 0 (10) | 0 (29) | 14,109 (144) |
| Mantıklı Mehmet | 7,998 (108) | 7,938 (108) | 8,168 (108) | 8,248 (116) | 7,685 (116) | 8,522 (96) | 4,090 (373) |
| Değerci Deniz | 11,062 (42) | 10,600 (46) | 9,772 (51) | 10,338 (60) | 11,625 (173) | 10,882 (69) | 10,438 (58) |
| Stratejik Selin | 10,622 (42) | 9,644 (46) | 8,718 (51) | 9,108 (59) | 15,400 (136) | 10,132 (69) | 9,373 (58) |
| Plase Pınar | 9,495 (54) | 9,498 (52) | 9,560 (54) | 9,345 (57) | 9,640 (56) | 9,488 (56) | 9,008 (240) |
| Dengeli Derya | 11,195 (28) | 10,542 (29) | 9,670 (34) | 9,758 (40) | 8,850 (115) | 9,650 (41) | 9,858 (38) |
| İkili İlhan | 9,148 (86) | 9,070 (85) | 9,102 (85) | 9,162 (93) | 8,652 (92) | 9,220 (75) | 6,380 (347) |
| Sıralı Sibel | 8,972 (108) | 9,135 (108) | 9,332 (108) | 9,002 (116) | 10,510 (116) | 8,698 (96) | 3,108 (373) |
| Üçlü Ümit | 10,374 (68) | 10,174 (72) | 9,688 (72) | 9,810 (79) | 8,933 (75) | 8,448 (55) | 9,398 (200) |
| Çifte Çağla | 7,620 (108) | 7,208 (108) | 7,392 (108) | 7,545 (116) | 7,592 (116) | 7,100 (96) | 10,000 (0) |
| Rastgele Remzi | 8,832 (108) | 8,832 (108) | 8,832 (108) | 9,508 (116) | 9,735 (112) | 8,505 (93) | -2,458 (369) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,613 (28) | 2,878 (45) | 10,000 (0) |
| Kuponcu Kemal | 7,537 (23) | 7,537 (23) | 7,537 (23) | 7,537 (23) | 5,702 (27) | 3,994 (46) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,405 | 92 | 42.4% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,529 | 128 | 38.3% | 0 | 0 |
| Mantıklı Mehmet | 7,998 | 108 | 39.8% | 0 | 0 |
| Değerci Deniz | 11,062 | 42 | 19.0% | 0 | 0 |
| Stratejik Selin | 10,622 | 42 | 19.0% | 0 | 0 |
| Plase Pınar | 9,495 | 54 | 63.0% | 0 | 54 |
| Dengeli Derya | 11,195 | 28 | 39.3% | 0 | 14 |
| İkili İlhan | 9,148 | 86 | 23.3% | 0 | 22 |
| Sıralı Sibel | 8,972 | 108 | 15.7% | 0 | 0 |
| Üçlü Ümit | 10,374 | 68 | 22.1% | 0 | 40 |
| Çifte Çağla | 7,620 | 108 | 13.0% | 0 | 0 |
| Rastgele Remzi | 8,832 | 108 | 14.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,537 | 23 | 13.0% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,405 | 92 | 42.4% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,529 | 128 | 38.3% | 0 | 0 |
| Mantıklı Mehmet | 7,938 | 108 | 38.9% | 0 | 0 |
| Değerci Deniz | 10,600 | 46 | 15.2% | 0 | 0 |
| Stratejik Selin | 9,644 | 46 | 15.2% | 0 | 0 |
| Plase Pınar | 9,498 | 52 | 61.5% | 0 | 56 |
| Dengeli Derya | 10,542 | 29 | 27.6% | 0 | 17 |
| İkili İlhan | 9,070 | 85 | 22.4% | 0 | 23 |
| Sıralı Sibel | 9,135 | 108 | 14.8% | 0 | 0 |
| Üçlü Ümit | 10,174 | 72 | 20.8% | 0 | 36 |
| Çifte Çağla | 7,208 | 108 | 11.1% | 0 | 0 |
| Rastgele Remzi | 8,832 | 108 | 14.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,537 | 23 | 13.0% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,405 | 92 | 42.4% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,529 | 128 | 38.3% | 0 | 0 |
| Mantıklı Mehmet | 8,168 | 108 | 41.7% | 0 | 0 |
| Değerci Deniz | 9,772 | 51 | 13.7% | 0 | 0 |
| Stratejik Selin | 8,718 | 51 | 13.7% | 0 | 0 |
| Plase Pınar | 9,560 | 54 | 64.8% | 0 | 54 |
| Dengeli Derya | 9,670 | 34 | 23.5% | 0 | 17 |
| İkili İlhan | 9,102 | 85 | 23.5% | 0 | 23 |
| Sıralı Sibel | 9,332 | 108 | 15.7% | 0 | 0 |
| Üçlü Ümit | 9,688 | 72 | 18.1% | 0 | 36 |
| Çifte Çağla | 7,392 | 108 | 12.0% | 0 | 0 |
| Rastgele Remzi | 8,832 | 108 | 14.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,537 | 23 | 13.0% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,438 | 96 | 43.8% | 0 | 0 |
| Cesur Cemal | 9,400 | 96 | 8.3% | 0 | 0 |
| Bitik Bilal | 19,685 | 134 | 38.8% | 0 | 0 |
| Mantıklı Mehmet | 8,248 | 116 | 43.1% | 0 | 0 |
| Değerci Deniz | 10,338 | 60 | 16.7% | 0 | 0 |
| Stratejik Selin | 9,108 | 59 | 16.9% | 0 | 0 |
| Plase Pınar | 9,345 | 57 | 61.4% | 0 | 59 |
| Dengeli Derya | 9,758 | 40 | 27.5% | 0 | 20 |
| İkili İlhan | 9,162 | 93 | 23.7% | 0 | 23 |
| Sıralı Sibel | 9,002 | 116 | 15.5% | 0 | 0 |
| Üçlü Ümit | 9,810 | 79 | 19.0% | 0 | 37 |
| Çifte Çağla | 7,545 | 116 | 13.8% | 0 | 0 |
| Rastgele Remzi | 9,508 | 116 | 15.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,537 | 23 | 13.0% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,340 | 111 | 34.2% | 0 | 1 |
| Cesur Cemal | 7,748 | 110 | 8.2% | 0 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 152 |
| Mantıklı Mehmet | 7,685 | 116 | 35.3% | 0 | 0 |
| Değerci Deniz | 11,625 | 173 | 17.3% | 0 | 1 |
| Stratejik Selin | 15,400 | 136 | 18.4% | 0 | 32 |
| Plase Pınar | 9,640 | 56 | 64.3% | 0 | 60 |
| Dengeli Derya | 8,850 | 115 | 27.0% | 0 | 59 |
| İkili İlhan | 8,652 | 92 | 17.4% | 0 | 24 |
| Sıralı Sibel | 10,510 | 116 | 15.5% | 0 | 0 |
| Üçlü Ümit | 8,933 | 75 | 13.3% | 0 | 41 |
| Çifte Çağla | 7,592 | 116 | 12.9% | 0 | 0 |
| Rastgele Remzi | 9,735 | 112 | 16.1% | 0 | 4 |
| Altılı Ayşe | 12,613 | 28 | 3.6% | 0 | 0 |
| Kuponcu Kemal | 5,702 | 27 | 3.7% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,810 | 95 | 36.8% | 0 | 1 |
| Cesur Cemal | 8,142 | 95 | 8.4% | 0 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 109 |
| Mantıklı Mehmet | 8,522 | 96 | 36.5% | 0 | 0 |
| Değerci Deniz | 10,882 | 69 | 17.4% | 0 | 0 |
| Stratejik Selin | 10,132 | 69 | 17.4% | 0 | 0 |
| Plase Pınar | 9,488 | 56 | 55.4% | 0 | 40 |
| Dengeli Derya | 9,650 | 41 | 29.3% | 0 | 28 |
| İkili İlhan | 9,220 | 75 | 17.3% | 0 | 21 |
| Sıralı Sibel | 8,698 | 96 | 11.5% | 0 | 0 |
| Üçlü Ümit | 8,448 | 55 | 10.9% | 0 | 41 |
| Çifte Çağla | 7,100 | 96 | 7.3% | 0 | 0 |
| Rastgele Remzi | 8,505 | 93 | 15.1% | 0 | 3 |
| Altılı Ayşe | 2,878 | 45 | 4.4% | 1 | 0 |
| Kuponcu Kemal | 3,994 | 46 | 6.5% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 4,182 | 373 | 30.3% | 0 | 0 |
| Cesur Cemal | 3,230 | 285 | 5.3% | 0 | 1 |
| Bitik Bilal | 14,109 | 144 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 4,090 | 373 | 29.5% | 0 | 0 |
| Değerci Deniz | 10,438 | 58 | 17.2% | 0 | 0 |
| Stratejik Selin | 9,373 | 58 | 17.2% | 0 | 0 |
| Plase Pınar | 9,008 | 240 | 50.4% | 0 | 133 |
| Dengeli Derya | 9,858 | 38 | 28.9% | 0 | 20 |
| İkili İlhan | 6,380 | 347 | 14.4% | 0 | 26 |
| Sıralı Sibel | 3,108 | 373 | 7.8% | 0 | 0 |
| Üçlü Ümit | 9,398 | 200 | 10.5% | 0 | 173 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -2,458 | 369 | 7.3% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 86 | 12 | 0 | 621.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 86 | 12 | 0 | 697.10 |
| 4'LÜ GANYAN | Altılı Ayşe | 48 | 5 | 0 | 1,042.90 |
| 4'LÜ GANYAN | Kuponcu Kemal | 48 | 4 | 0 | 1,097.32 |
| 5'Lİ GANYAN | Altılı Ayşe | 58 | 2 | 0 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 58 | 5 | 0 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 17 | 1 | 0 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 17 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 38 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 38 | 2 | 0 | 126.10 |
| PLASE İKİLİ | İkili İlhan | 172 | 24 | 0 | 200.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 101 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 62 | 1 | 0 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 62 | 3 | 0 | 89.99 |
