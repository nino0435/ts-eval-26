# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,255 (104) | 8,255 (104) | 8,255 (104) | 8,288 (108) | 8,032 (123) | 8,502 (107) | 3,470 (423) |
| Cesur Cemal | 9,702 (103) | 9,702 (103) | 9,702 (103) | 9,502 (107) | 7,962 (121) | 8,358 (106) | 2,740 (329) |
| Bitik Bilal | 20,031 (140) | 20,031 (140) | 20,031 (140) | 20,187 (146) | 0 (10) | 0 (29) | 11,386 (162) |
| Mantıklı Mehmet | 7,752 (120) | 7,692 (120) | 8,028 (120) | 8,108 (128) | 7,580 (126) | 8,265 (107) | 2,958 (423) |
| Değerci Deniz | 10,912 (45) | 10,400 (50) | 9,372 (59) | 9,838 (70) | 11,430 (190) | 10,720 (79) | 9,938 (68) |
| Stratejik Selin | 10,518 (45) | 9,453 (50) | 8,322 (59) | 8,605 (69) | 13,666 (151) | 9,899 (76) | 8,825 (68) |
| Plase Pınar | 9,462 (59) | 9,465 (57) | 9,528 (59) | 9,315 (63) | 9,602 (60) | 9,275 (63) | 8,785 (274) |
| Dengeli Derya | 11,145 (29) | 10,442 (31) | 9,762 (39) | 9,858 (45) | 8,712 (128) | 9,638 (48) | 9,958 (43) |
| İkili İlhan | 9,048 (98) | 8,970 (97) | 9,002 (97) | 9,062 (105) | 8,310 (103) | 8,905 (86) | 5,565 (396) |
| Sıralı Sibel | 8,535 (120) | 8,698 (120) | 8,895 (120) | 8,565 (128) | 10,072 (128) | 8,602 (108) | 1,650 (423) |
| Üçlü Ümit | 10,670 (76) | 10,470 (80) | 9,934 (81) | 10,107 (87) | 8,884 (82) | 7,998 (64) | 8,795 (226) |
| Çifte Çağla | 7,325 (120) | 6,912 (120) | 7,098 (120) | 7,250 (128) | 7,230 (128) | 6,500 (108) | 10,000 (0) |
| Rastgele Remzi | 8,232 (120) | 8,232 (120) | 8,232 (120) | 8,908 (128) | 9,135 (124) | 7,905 (105) | -3,885 (418) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,073 (31) | 1,971 (50) | 10,000 (0) |
| Kuponcu Kemal | 6,974 (26) | 6,974 (26) | 6,974 (26) | 6,974 (26) | 5,122 (30) | 2,859 (52) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,255 | 104 | 43.3% | 0 | 0 |
| Cesur Cemal | 9,702 | 103 | 8.7% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 7,752 | 120 | 40.0% | 0 | 0 |
| Değerci Deniz | 10,912 | 45 | 17.8% | 0 | 0 |
| Stratejik Selin | 10,518 | 45 | 17.8% | 0 | 0 |
| Plase Pınar | 9,462 | 59 | 62.7% | 0 | 61 |
| Dengeli Derya | 11,145 | 29 | 37.9% | 0 | 16 |
| İkili İlhan | 9,048 | 98 | 24.5% | 0 | 22 |
| Sıralı Sibel | 8,535 | 120 | 15.0% | 0 | 0 |
| Üçlü Ümit | 10,670 | 76 | 23.7% | 0 | 44 |
| Çifte Çağla | 7,325 | 120 | 12.5% | 0 | 0 |
| Rastgele Remzi | 8,232 | 120 | 13.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,974 | 26 | 11.5% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,255 | 104 | 43.3% | 0 | 0 |
| Cesur Cemal | 9,702 | 103 | 8.7% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 7,692 | 120 | 39.2% | 0 | 0 |
| Değerci Deniz | 10,400 | 50 | 14.0% | 0 | 0 |
| Stratejik Selin | 9,453 | 50 | 14.0% | 0 | 0 |
| Plase Pınar | 9,465 | 57 | 61.4% | 0 | 63 |
| Dengeli Derya | 10,442 | 31 | 25.8% | 0 | 19 |
| İkili İlhan | 8,970 | 97 | 23.7% | 0 | 23 |
| Sıralı Sibel | 8,698 | 120 | 14.2% | 0 | 0 |
| Üçlü Ümit | 10,470 | 80 | 22.5% | 0 | 40 |
| Çifte Çağla | 6,912 | 120 | 10.8% | 0 | 0 |
| Rastgele Remzi | 8,232 | 120 | 13.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,974 | 26 | 11.5% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,255 | 104 | 43.3% | 0 | 0 |
| Cesur Cemal | 9,702 | 103 | 8.7% | 1 | 0 |
| Bitik Bilal | 20,031 | 140 | 38.6% | 0 | 0 |
| Mantıklı Mehmet | 8,028 | 120 | 42.5% | 0 | 0 |
| Değerci Deniz | 9,372 | 59 | 11.9% | 0 | 0 |
| Stratejik Selin | 8,322 | 59 | 11.9% | 0 | 0 |
| Plase Pınar | 9,528 | 59 | 64.4% | 0 | 61 |
| Dengeli Derya | 9,762 | 39 | 25.6% | 0 | 20 |
| İkili İlhan | 9,002 | 97 | 24.7% | 0 | 23 |
| Sıralı Sibel | 8,895 | 120 | 15.0% | 0 | 0 |
| Üçlü Ümit | 9,934 | 81 | 19.8% | 0 | 39 |
| Çifte Çağla | 7,098 | 120 | 11.7% | 0 | 0 |
| Rastgele Remzi | 8,232 | 120 | 13.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,974 | 26 | 11.5% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,288 | 108 | 44.4% | 0 | 0 |
| Cesur Cemal | 9,502 | 107 | 8.4% | 1 | 0 |
| Bitik Bilal | 20,187 | 146 | 39.0% | 0 | 0 |
| Mantıklı Mehmet | 8,108 | 128 | 43.8% | 0 | 0 |
| Değerci Deniz | 9,838 | 70 | 14.3% | 0 | 0 |
| Stratejik Selin | 8,605 | 69 | 14.5% | 0 | 0 |
| Plase Pınar | 9,315 | 63 | 61.9% | 0 | 65 |
| Dengeli Derya | 9,858 | 45 | 28.9% | 0 | 25 |
| İkili İlhan | 9,062 | 105 | 24.8% | 0 | 23 |
| Sıralı Sibel | 8,565 | 128 | 14.8% | 0 | 0 |
| Üçlü Ümit | 10,107 | 87 | 20.7% | 0 | 41 |
| Çifte Çağla | 7,250 | 128 | 13.3% | 0 | 0 |
| Rastgele Remzi | 8,908 | 128 | 14.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,974 | 26 | 11.5% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,032 | 123 | 34.1% | 4 | 1 |
| Cesur Cemal | 7,962 | 121 | 8.3% | 5 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 170 |
| Mantıklı Mehmet | 7,580 | 126 | 36.5% | 4 | 2 |
| Değerci Deniz | 11,430 | 190 | 17.4% | 6 | 2 |
| Stratejik Selin | 13,666 | 151 | 18.5% | 6 | 35 |
| Plase Pınar | 9,602 | 60 | 63.3% | 4 | 68 |
| Dengeli Derya | 8,712 | 128 | 28.9% | 6 | 64 |
| İkili İlhan | 8,310 | 103 | 17.5% | 4 | 25 |
| Sıralı Sibel | 10,072 | 128 | 14.8% | 4 | 0 |
| Üçlü Ümit | 8,884 | 82 | 13.4% | 4 | 46 |
| Çifte Çağla | 7,230 | 128 | 12.5% | 4 | 0 |
| Rastgele Remzi | 9,135 | 124 | 14.5% | 4 | 4 |
| Altılı Ayşe | 12,073 | 31 | 3.2% | 1 | 0 |
| Kuponcu Kemal | 5,122 | 30 | 3.3% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,502 | 107 | 36.4% | 4 | 1 |
| Cesur Cemal | 8,358 | 106 | 8.5% | 5 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 127 |
| Mantıklı Mehmet | 8,265 | 107 | 36.4% | 4 | 1 |
| Değerci Deniz | 10,720 | 79 | 16.5% | 3 | 1 |
| Stratejik Selin | 9,899 | 76 | 17.1% | 7 | 0 |
| Plase Pınar | 9,275 | 63 | 52.4% | 4 | 45 |
| Dengeli Derya | 9,638 | 48 | 29.2% | 3 | 32 |
| İkili İlhan | 8,905 | 86 | 17.4% | 4 | 22 |
| Sıralı Sibel | 8,602 | 108 | 12.0% | 4 | 0 |
| Üçlü Ümit | 7,998 | 64 | 9.4% | 4 | 44 |
| Çifte Çağla | 6,500 | 108 | 6.5% | 4 | 0 |
| Rastgele Remzi | 7,905 | 105 | 13.3% | 4 | 3 |
| Altılı Ayşe | 1,971 | 50 | 4.0% | 3 | 0 |
| Kuponcu Kemal | 2,859 | 52 | 5.8% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 3,470 | 423 | 30.7% | 1 | 0 |
| Cesur Cemal | 2,740 | 329 | 5.2% | 1 | 1 |
| Bitik Bilal | 11,386 | 162 | 32.7% | 0 | 0 |
| Mantıklı Mehmet | 2,958 | 423 | 29.3% | 1 | 0 |
| Değerci Deniz | 9,938 | 68 | 14.7% | 0 | 0 |
| Stratejik Selin | 8,825 | 68 | 14.7% | 0 | 0 |
| Plase Pınar | 8,785 | 274 | 50.7% | 1 | 149 |
| Dengeli Derya | 9,958 | 43 | 30.2% | 0 | 25 |
| İkili İlhan | 5,565 | 396 | 14.9% | 1 | 27 |
| Sıralı Sibel | 1,650 | 423 | 7.6% | 1 | 0 |
| Üçlü Ümit | 8,795 | 226 | 10.6% | 1 | 197 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -3,885 | 418 | 7.9% | 1 | 5 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 97 | 13 | 3 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 97 | 13 | 3 | 724.10 |
| 4'LÜ GANYAN | Altılı Ayşe | 53 | 6 | 2 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 53 | 5 | 2 | 1,179.13 |
| 5'Lİ GANYAN | Altılı Ayşe | 66 | 2 | 2 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 66 | 5 | 2 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 21 | 1 | 2 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 21 | 0 | 2 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 43 | 2 | 2 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 43 | 3 | 2 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 196 | 27 | 8 | 222.80 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 107 | 0 | 1 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 72 | 1 | 3 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 73 | 3 | 3 | 89.99 |
