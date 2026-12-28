# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,438 (96) | 8,438 (96) | 8,438 (96) | 8,470 (100) | 8,215 (115) | 8,685 (99) | 4,370 (389) |
| Cesur Cemal | 9,400 (96) | 9,400 (96) | 9,400 (96) | 9,200 (100) | 8,312 (114) | 8,708 (99) | 2,580 (298) |
| Bitik Bilal | 19,794 (134) | 19,794 (134) | 19,794 (134) | 19,950 (140) | 0 (10) | 0 (29) | 14,094 (150) |
| Mantıklı Mehmet | 7,925 (112) | 7,865 (112) | 8,200 (112) | 8,280 (120) | 7,660 (118) | 8,448 (99) | 4,010 (389) |
| Değerci Deniz | 11,012 (43) | 10,600 (46) | 9,722 (52) | 10,238 (62) | 11,378 (179) | 10,782 (71) | 10,338 (60) |
| Stratejik Selin | 10,594 (43) | 9,644 (46) | 8,698 (52) | 9,060 (61) | 14,208 (141) | 10,012 (71) | 9,292 (60) |
| Plase Pınar | 9,502 (56) | 9,505 (54) | 9,568 (56) | 9,355 (60) | 9,592 (58) | 9,390 (59) | 9,115 (250) |
| Dengeli Derya | 11,195 (28) | 10,542 (29) | 9,670 (34) | 9,758 (40) | 8,862 (119) | 9,650 (41) | 9,858 (38) |
| İkili İlhan | 9,108 (90) | 9,030 (89) | 9,062 (89) | 9,122 (97) | 8,502 (95) | 9,070 (78) | 6,395 (362) |
| Sıralı Sibel | 8,772 (112) | 8,935 (112) | 9,132 (112) | 8,802 (120) | 10,310 (120) | 8,498 (100) | 2,595 (389) |
| Üçlü Ümit | 10,575 (70) | 10,375 (74) | 9,888 (74) | 10,011 (81) | 9,134 (77) | 8,348 (57) | 9,249 (209) |
| Çifte Çağla | 7,725 (112) | 7,312 (112) | 7,498 (112) | 7,650 (120) | 7,630 (120) | 6,900 (100) | 10,000 (0) |
| Rastgele Remzi | 8,632 (112) | 8,632 (112) | 8,632 (112) | 9,308 (120) | 9,535 (116) | 8,305 (97) | -2,860 (384) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,433 (29) | 2,518 (47) | 10,000 (0) |
| Kuponcu Kemal | 7,357 (24) | 7,357 (24) | 7,357 (24) | 7,357 (24) | 5,522 (28) | 3,627 (48) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,438 | 96 | 43.8% | 0 | 0 |
| Cesur Cemal | 9,400 | 96 | 8.3% | 0 | 0 |
| Bitik Bilal | 19,794 | 134 | 38.8% | 0 | 0 |
| Mantıklı Mehmet | 7,925 | 112 | 40.2% | 0 | 0 |
| Değerci Deniz | 11,012 | 43 | 18.6% | 0 | 0 |
| Stratejik Selin | 10,594 | 43 | 18.6% | 0 | 0 |
| Plase Pınar | 9,502 | 56 | 64.3% | 0 | 56 |
| Dengeli Derya | 11,195 | 28 | 39.3% | 0 | 15 |
| İkili İlhan | 9,108 | 90 | 23.3% | 0 | 22 |
| Sıralı Sibel | 8,772 | 112 | 15.2% | 0 | 0 |
| Üçlü Ümit | 10,575 | 70 | 22.9% | 0 | 42 |
| Çifte Çağla | 7,725 | 112 | 13.4% | 0 | 0 |
| Rastgele Remzi | 8,632 | 112 | 14.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,357 | 24 | 12.5% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,438 | 96 | 43.8% | 0 | 0 |
| Cesur Cemal | 9,400 | 96 | 8.3% | 0 | 0 |
| Bitik Bilal | 19,794 | 134 | 38.8% | 0 | 0 |
| Mantıklı Mehmet | 7,865 | 112 | 39.3% | 0 | 0 |
| Değerci Deniz | 10,600 | 46 | 15.2% | 0 | 0 |
| Stratejik Selin | 9,644 | 46 | 15.2% | 0 | 0 |
| Plase Pınar | 9,505 | 54 | 63.0% | 0 | 58 |
| Dengeli Derya | 10,542 | 29 | 27.6% | 0 | 17 |
| İkili İlhan | 9,030 | 89 | 22.5% | 0 | 23 |
| Sıralı Sibel | 8,935 | 112 | 14.3% | 0 | 0 |
| Üçlü Ümit | 10,375 | 74 | 21.6% | 0 | 38 |
| Çifte Çağla | 7,312 | 112 | 11.6% | 0 | 0 |
| Rastgele Remzi | 8,632 | 112 | 14.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,357 | 24 | 12.5% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,438 | 96 | 43.8% | 0 | 0 |
| Cesur Cemal | 9,400 | 96 | 8.3% | 0 | 0 |
| Bitik Bilal | 19,794 | 134 | 38.8% | 0 | 0 |
| Mantıklı Mehmet | 8,200 | 112 | 42.9% | 0 | 0 |
| Değerci Deniz | 9,722 | 52 | 13.5% | 0 | 0 |
| Stratejik Selin | 8,698 | 52 | 13.5% | 0 | 0 |
| Plase Pınar | 9,568 | 56 | 66.1% | 0 | 56 |
| Dengeli Derya | 9,670 | 34 | 23.5% | 0 | 18 |
| İkili İlhan | 9,062 | 89 | 23.6% | 0 | 23 |
| Sıralı Sibel | 9,132 | 112 | 15.2% | 0 | 0 |
| Üçlü Ümit | 9,888 | 74 | 18.9% | 0 | 38 |
| Çifte Çağla | 7,498 | 112 | 12.5% | 0 | 0 |
| Rastgele Remzi | 8,632 | 112 | 14.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,357 | 24 | 12.5% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,470 | 100 | 45.0% | 0 | 0 |
| Cesur Cemal | 9,200 | 100 | 8.0% | 0 | 0 |
| Bitik Bilal | 19,950 | 140 | 39.3% | 0 | 0 |
| Mantıklı Mehmet | 8,280 | 120 | 44.2% | 0 | 0 |
| Değerci Deniz | 10,238 | 62 | 16.1% | 0 | 0 |
| Stratejik Selin | 9,060 | 61 | 16.4% | 0 | 0 |
| Plase Pınar | 9,355 | 60 | 63.3% | 0 | 60 |
| Dengeli Derya | 9,758 | 40 | 27.5% | 0 | 22 |
| İkili İlhan | 9,122 | 97 | 23.7% | 0 | 23 |
| Sıralı Sibel | 8,802 | 120 | 15.0% | 0 | 0 |
| Üçlü Ümit | 10,011 | 81 | 19.8% | 0 | 39 |
| Çifte Çağla | 7,650 | 120 | 14.2% | 0 | 0 |
| Rastgele Remzi | 9,308 | 120 | 15.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,357 | 24 | 12.5% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,215 | 115 | 33.9% | 4 | 1 |
| Cesur Cemal | 8,312 | 114 | 8.8% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 158 |
| Mantıklı Mehmet | 7,660 | 118 | 35.6% | 4 | 2 |
| Değerci Deniz | 11,378 | 179 | 17.3% | 6 | 1 |
| Stratejik Selin | 14,208 | 141 | 18.4% | 6 | 33 |
| Plase Pınar | 9,592 | 58 | 63.8% | 4 | 62 |
| Dengeli Derya | 8,862 | 119 | 28.6% | 6 | 61 |
| İkili İlhan | 8,502 | 95 | 16.8% | 4 | 25 |
| Sıralı Sibel | 10,310 | 120 | 15.0% | 4 | 0 |
| Üçlü Ümit | 9,134 | 77 | 14.3% | 4 | 43 |
| Çifte Çağla | 7,630 | 120 | 13.3% | 4 | 0 |
| Rastgele Remzi | 9,535 | 116 | 15.5% | 4 | 4 |
| Altılı Ayşe | 12,433 | 29 | 3.4% | 1 | 0 |
| Kuponcu Kemal | 5,522 | 28 | 3.6% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,685 | 99 | 36.4% | 4 | 1 |
| Cesur Cemal | 8,708 | 99 | 9.1% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 115 |
| Mantıklı Mehmet | 8,448 | 99 | 36.4% | 4 | 1 |
| Değerci Deniz | 10,782 | 71 | 16.9% | 6 | 0 |
| Stratejik Selin | 10,012 | 71 | 16.9% | 6 | 0 |
| Plase Pınar | 9,390 | 59 | 54.2% | 4 | 41 |
| Dengeli Derya | 9,650 | 41 | 29.3% | 6 | 30 |
| İkili İlhan | 9,070 | 78 | 16.7% | 4 | 22 |
| Sıralı Sibel | 8,498 | 100 | 11.0% | 4 | 0 |
| Üçlü Ümit | 8,348 | 57 | 10.5% | 4 | 43 |
| Çifte Çağla | 6,900 | 100 | 7.0% | 4 | 0 |
| Rastgele Remzi | 8,305 | 97 | 14.4% | 4 | 3 |
| Altılı Ayşe | 2,518 | 47 | 4.3% | 2 | 0 |
| Kuponcu Kemal | 3,627 | 48 | 6.2% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 4,370 | 389 | 31.4% | 0 | 0 |
| Cesur Cemal | 2,580 | 298 | 5.0% | 0 | 1 |
| Bitik Bilal | 14,094 | 150 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 4,010 | 389 | 30.1% | 0 | 0 |
| Değerci Deniz | 10,338 | 60 | 16.7% | 0 | 0 |
| Stratejik Selin | 9,292 | 60 | 16.7% | 0 | 0 |
| Plase Pınar | 9,115 | 250 | 51.6% | 0 | 139 |
| Dengeli Derya | 9,858 | 38 | 28.9% | 0 | 22 |
| İkili İlhan | 6,395 | 362 | 14.9% | 0 | 27 |
| Sıralı Sibel | 2,595 | 389 | 7.7% | 0 | 0 |
| Üçlü Ümit | 9,249 | 209 | 10.5% | 0 | 180 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -2,860 | 384 | 7.8% | 0 | 5 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 90 | 13 | 2 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 90 | 13 | 2 | 724.10 |
| 4'LÜ GANYAN | Altılı Ayşe | 50 | 6 | 1 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 50 | 5 | 1 | 1,179.13 |
| 5'Lİ GANYAN | Altılı Ayşe | 60 | 2 | 2 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 60 | 5 | 2 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 19 | 1 | 1 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 19 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 40 | 2 | 1 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 40 | 3 | 1 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 177 | 24 | 10 | 200.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 103 | 0 | 3 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 64 | 1 | 4 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 64 | 3 | 4 | 89.99 |
