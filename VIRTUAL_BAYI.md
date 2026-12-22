# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 (80) | 8,298 (80) | 8,298 (80) | 8,330 (84) | 8,312 (91) | 8,782 (75) | 5,630 (293) |
| Cesur Cemal | 10,200 (80) | 10,200 (80) | 10,200 (80) | 10,000 (84) | 8,748 (90) | 9,142 (75) | 4,868 (238) |
| Bitik Bilal | 18,891 (110) | 18,891 (110) | 18,891 (110) | 19,047 (116) | 0 (10) | 0 (29) | 17,812 (114) |
| Mantıklı Mehmet | 8,355 (88) | 8,355 (88) | 8,440 (88) | 8,580 (96) | 8,232 (96) | 8,750 (76) | 4,865 (293) |
| Değerci Deniz | 11,412 (35) | 10,950 (39) | 10,222 (42) | 10,938 (48) | 11,892 (143) | 11,682 (53) | 11,038 (46) |
| Stratejik Selin | 11,003 (35) | 9,996 (39) | 9,173 (42) | 9,791 (47) | 15,392 (113) | 11,344 (53) | 10,085 (46) |
| Plase Pınar | 9,475 (46) | 9,465 (44) | 9,545 (46) | 9,380 (48) | 9,600 (49) | 9,540 (46) | 9,190 (192) |
| Dengeli Derya | 11,495 (22) | 10,792 (24) | 9,970 (28) | 10,092 (31) | 9,312 (95) | 10,150 (31) | 10,192 (29) |
| İkili İlhan | 9,590 (70) | 9,462 (70) | 9,495 (70) | 9,555 (78) | 8,558 (77) | 9,490 (60) | 6,935 (273) |
| Sıralı Sibel | 9,650 (88) | 9,812 (88) | 10,010 (88) | 9,680 (96) | 10,442 (96) | 8,915 (76) | 4,620 (293) |
| Üçlü Ümit | 10,286 (57) | 10,086 (61) | 9,600 (61) | 9,722 (68) | 9,133 (64) | 8,842 (43) | 9,375 (159) |
| Çifte Çağla | 8,128 (88) | 7,878 (88) | 8,062 (88) | 8,052 (96) | 7,295 (96) | 8,100 (76) | 10,000 (0) |
| Rastgele Remzi | 9,275 (88) | 9,275 (88) | 9,275 (88) | 9,950 (96) | 10,178 (92) | 8,948 (73) | 480 (289) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 13,520 (23) | 4,722 (35) | 10,000 (0) |
| Kuponcu Kemal | 7,977 (18) | 7,977 (18) | 7,977 (18) | 7,977 (18) | 6,649 (22) | 5,838 (36) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,355 | 88 | 39.8% | 0 | 0 |
| Değerci Deniz | 11,412 | 35 | 22.9% | 0 | 0 |
| Stratejik Selin | 11,003 | 35 | 22.9% | 0 | 0 |
| Plase Pınar | 9,475 | 46 | 60.9% | 0 | 42 |
| Dengeli Derya | 11,495 | 22 | 50.0% | 0 | 13 |
| İkili İlhan | 9,590 | 70 | 25.7% | 0 | 18 |
| Sıralı Sibel | 9,650 | 88 | 18.2% | 0 | 0 |
| Üçlü Ümit | 10,286 | 57 | 22.8% | 0 | 31 |
| Çifte Çağla | 8,128 | 88 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,275 | 88 | 15.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,977 | 18 | 11.1% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,355 | 88 | 39.8% | 0 | 0 |
| Değerci Deniz | 10,950 | 39 | 17.9% | 0 | 0 |
| Stratejik Selin | 9,996 | 39 | 17.9% | 0 | 0 |
| Plase Pınar | 9,465 | 44 | 59.1% | 0 | 44 |
| Dengeli Derya | 10,792 | 24 | 33.3% | 0 | 15 |
| İkili İlhan | 9,462 | 70 | 24.3% | 0 | 18 |
| Sıralı Sibel | 9,812 | 88 | 17.0% | 0 | 0 |
| Üçlü Ümit | 10,086 | 61 | 21.3% | 0 | 27 |
| Çifte Çağla | 7,878 | 88 | 11.4% | 0 | 0 |
| Rastgele Remzi | 9,275 | 88 | 15.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,977 | 18 | 11.1% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,440 | 88 | 40.9% | 0 | 0 |
| Değerci Deniz | 10,222 | 42 | 16.7% | 0 | 0 |
| Stratejik Selin | 9,173 | 42 | 16.7% | 0 | 0 |
| Plase Pınar | 9,545 | 46 | 63.0% | 0 | 42 |
| Dengeli Derya | 9,970 | 28 | 28.6% | 0 | 14 |
| İkili İlhan | 9,495 | 70 | 25.7% | 0 | 18 |
| Sıralı Sibel | 10,010 | 88 | 18.2% | 0 | 0 |
| Üçlü Ümit | 9,600 | 61 | 18.0% | 0 | 27 |
| Çifte Çağla | 8,062 | 88 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,275 | 88 | 15.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,977 | 18 | 11.1% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 | 84 | 39.3% | 0 | 0 |
| Cesur Cemal | 10,000 | 84 | 9.5% | 0 | 0 |
| Bitik Bilal | 19,047 | 116 | 37.9% | 0 | 0 |
| Mantıklı Mehmet | 8,580 | 96 | 43.8% | 0 | 0 |
| Değerci Deniz | 10,938 | 48 | 20.8% | 0 | 0 |
| Stratejik Selin | 9,791 | 47 | 21.3% | 0 | 0 |
| Plase Pınar | 9,380 | 48 | 60.4% | 0 | 48 |
| Dengeli Derya | 10,092 | 31 | 32.3% | 0 | 17 |
| İkili İlhan | 9,555 | 78 | 25.6% | 0 | 18 |
| Sıralı Sibel | 9,680 | 96 | 17.7% | 0 | 0 |
| Üçlü Ümit | 9,722 | 68 | 19.1% | 0 | 28 |
| Çifte Çağla | 8,052 | 96 | 13.5% | 0 | 0 |
| Rastgele Remzi | 9,950 | 96 | 16.7% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,977 | 18 | 11.1% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,312 | 91 | 33.0% | 4 | 1 |
| Cesur Cemal | 8,748 | 90 | 10.0% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 122 |
| Mantıklı Mehmet | 8,232 | 96 | 36.5% | 4 | 0 |
| Değerci Deniz | 11,892 | 143 | 16.8% | 6 | 1 |
| Stratejik Selin | 15,392 | 113 | 17.7% | 6 | 25 |
| Plase Pınar | 9,600 | 49 | 61.2% | 4 | 47 |
| Dengeli Derya | 9,312 | 95 | 26.3% | 6 | 49 |
| İkili İlhan | 8,558 | 77 | 16.9% | 4 | 19 |
| Sıralı Sibel | 10,442 | 96 | 17.7% | 4 | 0 |
| Üçlü Ümit | 9,133 | 64 | 14.1% | 4 | 32 |
| Çifte Çağla | 7,295 | 96 | 10.4% | 4 | 0 |
| Rastgele Remzi | 10,178 | 92 | 17.4% | 4 | 4 |
| Altılı Ayşe | 13,520 | 23 | 4.3% | 1 | 0 |
| Kuponcu Kemal | 6,649 | 22 | 4.5% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,782 | 75 | 36.0% | 4 | 1 |
| Cesur Cemal | 9,142 | 75 | 10.7% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 79 |
| Mantıklı Mehmet | 8,750 | 76 | 36.8% | 4 | 0 |
| Değerci Deniz | 11,682 | 53 | 22.6% | 1 | 0 |
| Stratejik Selin | 11,344 | 53 | 22.6% | 1 | 0 |
| Plase Pınar | 9,540 | 46 | 54.3% | 4 | 30 |
| Dengeli Derya | 10,150 | 31 | 38.7% | 1 | 22 |
| İkili İlhan | 9,490 | 60 | 16.7% | 4 | 16 |
| Sıralı Sibel | 8,915 | 76 | 11.8% | 4 | 0 |
| Üçlü Ümit | 8,842 | 43 | 11.6% | 4 | 33 |
| Çifte Çağla | 8,100 | 76 | 9.2% | 4 | 0 |
| Rastgele Remzi | 8,948 | 73 | 16.4% | 4 | 3 |
| Altılı Ayşe | 4,722 | 35 | 5.7% | 2 | 0 |
| Kuponcu Kemal | 5,838 | 36 | 8.3% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 5,630 | 293 | 30.4% | 0 | 0 |
| Cesur Cemal | 4,868 | 238 | 5.5% | 0 | 1 |
| Bitik Bilal | 17,812 | 114 | 34.2% | 0 | 0 |
| Mantıklı Mehmet | 4,865 | 293 | 28.3% | 0 | 0 |
| Değerci Deniz | 11,038 | 46 | 21.7% | 0 | 0 |
| Stratejik Selin | 10,085 | 46 | 21.7% | 0 | 0 |
| Plase Pınar | 9,190 | 192 | 48.4% | 0 | 101 |
| Dengeli Derya | 10,192 | 29 | 34.5% | 0 | 17 |
| İkili İlhan | 6,935 | 273 | 14.3% | 0 | 20 |
| Sıralı Sibel | 4,620 | 293 | 7.8% | 0 | 0 |
| Üçlü Ümit | 9,375 | 159 | 10.1% | 0 | 134 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 480 | 289 | 7.6% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 67 | 9 | 2 | 379.30 |
| 3'LÜ GANYAN | Kuponcu Kemal | 67 | 9 | 2 | 379.30 |
| 4'LÜ GANYAN | Altılı Ayşe | 38 | 3 | 1 | 394.18 |
| 4'LÜ GANYAN | Kuponcu Kemal | 38 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 46 | 2 | 1 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 46 | 4 | 1 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 11 | 1 | 1 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 11 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 29 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 29 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 135 | 18 | 7 | 151.60 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 81 | 0 | 6 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 48 | 0 | 4 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 48 | 2 | 4 | 39.74 |
