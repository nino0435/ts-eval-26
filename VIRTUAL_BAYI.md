# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 (88) | 8,320 (88) | 8,320 (88) | 8,352 (92) | 8,388 (103) | 8,858 (87) | 4,652 (341) |
| Cesur Cemal | 9,800 (88) | 9,800 (88) | 9,800 (88) | 9,600 (92) | 8,148 (102) | 8,542 (87) | 3,980 (270) |
| Bitik Bilal | 19,211 (122) | 19,211 (122) | 19,211 (122) | 19,367 (128) | 0 (10) | 0 (29) | 12,464 (132) |
| Mantıklı Mehmet | 7,962 (100) | 7,902 (100) | 8,048 (100) | 8,128 (108) | 7,780 (108) | 8,802 (88) | 3,888 (341) |
| Değerci Deniz | 11,162 (40) | 10,750 (43) | 10,022 (46) | 10,588 (55) | 11,800 (161) | 11,282 (61) | 10,688 (53) |
| Stratejik Selin | 10,720 (40) | 9,839 (43) | 8,886 (46) | 9,348 (54) | 15,276 (127) | 10,700 (61) | 9,654 (53) |
| Plase Pınar | 9,418 (52) | 9,408 (50) | 9,468 (51) | 9,252 (54) | 9,592 (54) | 9,578 (53) | 8,918 (221) |
| Dengeli Derya | 11,295 (26) | 10,642 (27) | 9,870 (30) | 9,958 (36) | 9,038 (106) | 9,900 (36) | 10,058 (34) |
| İkili İlhan | 9,140 (79) | 9,062 (78) | 9,095 (78) | 9,155 (86) | 8,645 (85) | 9,090 (68) | 6,480 (317) |
| Sıralı Sibel | 9,050 (100) | 9,212 (100) | 9,410 (100) | 9,080 (108) | 10,910 (108) | 8,775 (88) | 3,062 (341) |
| Üçlü Ümit | 10,336 (63) | 10,136 (67) | 9,650 (67) | 9,772 (74) | 9,133 (71) | 8,492 (50) | 9,596 (181) |
| Çifte Çağla | 7,528 (100) | 7,278 (100) | 7,462 (100) | 7,452 (108) | 7,215 (108) | 7,500 (88) | 10,000 (0) |
| Rastgele Remzi | 9,232 (100) | 9,232 (100) | 9,232 (100) | 9,908 (108) | 10,135 (104) | 8,905 (85) | -1,272 (337) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,973 (26) | 3,606 (41) | 10,000 (0) |
| Kuponcu Kemal | 7,417 (21) | 7,417 (21) | 7,417 (21) | 7,417 (21) | 6,069 (25) | 4,722 (42) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 7,962 | 100 | 38.0% | 0 | 0 |
| Değerci Deniz | 11,162 | 40 | 20.0% | 0 | 0 |
| Stratejik Selin | 10,720 | 40 | 20.0% | 0 | 0 |
| Plase Pınar | 9,418 | 52 | 61.5% | 0 | 48 |
| Dengeli Derya | 11,295 | 26 | 42.3% | 0 | 14 |
| İkili İlhan | 9,140 | 79 | 22.8% | 0 | 21 |
| Sıralı Sibel | 9,050 | 100 | 16.0% | 0 | 0 |
| Üçlü Ümit | 10,336 | 63 | 22.2% | 0 | 37 |
| Çifte Çağla | 7,528 | 100 | 11.0% | 0 | 0 |
| Rastgele Remzi | 9,232 | 100 | 16.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,417 | 21 | 9.5% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 7,902 | 100 | 37.0% | 0 | 0 |
| Değerci Deniz | 10,750 | 43 | 16.3% | 0 | 0 |
| Stratejik Selin | 9,839 | 43 | 16.3% | 0 | 0 |
| Plase Pınar | 9,408 | 50 | 60.0% | 0 | 50 |
| Dengeli Derya | 10,642 | 27 | 29.6% | 0 | 16 |
| İkili İlhan | 9,062 | 78 | 21.8% | 0 | 22 |
| Sıralı Sibel | 9,212 | 100 | 15.0% | 0 | 0 |
| Üçlü Ümit | 10,136 | 67 | 20.9% | 0 | 33 |
| Çifte Çağla | 7,278 | 100 | 10.0% | 0 | 0 |
| Rastgele Remzi | 9,232 | 100 | 16.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,417 | 21 | 9.5% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 8,048 | 100 | 39.0% | 0 | 0 |
| Değerci Deniz | 10,022 | 46 | 15.2% | 0 | 0 |
| Stratejik Selin | 8,886 | 46 | 15.2% | 0 | 0 |
| Plase Pınar | 9,468 | 51 | 62.7% | 0 | 49 |
| Dengeli Derya | 9,870 | 30 | 26.7% | 0 | 16 |
| İkili İlhan | 9,095 | 78 | 23.1% | 0 | 22 |
| Sıralı Sibel | 9,410 | 100 | 16.0% | 0 | 0 |
| Üçlü Ümit | 9,650 | 67 | 17.9% | 0 | 33 |
| Çifte Çağla | 7,462 | 100 | 11.0% | 0 | 0 |
| Rastgele Remzi | 9,232 | 100 | 16.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,417 | 21 | 9.5% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 92 | 41.3% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,367 | 128 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,128 | 108 | 40.7% | 0 | 0 |
| Değerci Deniz | 10,588 | 55 | 18.2% | 0 | 0 |
| Stratejik Selin | 9,348 | 54 | 18.5% | 0 | 0 |
| Plase Pınar | 9,252 | 54 | 59.3% | 0 | 54 |
| Dengeli Derya | 9,958 | 36 | 30.6% | 0 | 19 |
| İkili İlhan | 9,155 | 86 | 23.3% | 0 | 22 |
| Sıralı Sibel | 9,080 | 108 | 15.7% | 0 | 0 |
| Üçlü Ümit | 9,772 | 74 | 18.9% | 0 | 34 |
| Çifte Çağla | 7,452 | 108 | 12.0% | 0 | 0 |
| Rastgele Remzi | 9,908 | 108 | 16.7% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,417 | 21 | 9.5% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,388 | 103 | 33.0% | 4 | 1 |
| Cesur Cemal | 8,148 | 102 | 8.8% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 140 |
| Mantıklı Mehmet | 7,780 | 108 | 34.3% | 4 | 0 |
| Değerci Deniz | 11,800 | 161 | 17.4% | 6 | 1 |
| Stratejik Selin | 15,276 | 127 | 18.1% | 6 | 29 |
| Plase Pınar | 9,592 | 54 | 63.0% | 4 | 54 |
| Dengeli Derya | 9,038 | 106 | 27.4% | 6 | 56 |
| İkili İlhan | 8,645 | 85 | 16.5% | 4 | 23 |
| Sıralı Sibel | 10,910 | 108 | 16.7% | 4 | 0 |
| Üçlü Ümit | 9,133 | 71 | 14.1% | 4 | 37 |
| Çifte Çağla | 7,215 | 108 | 10.2% | 4 | 0 |
| Rastgele Remzi | 10,135 | 104 | 17.3% | 4 | 4 |
| Altılı Ayşe | 12,973 | 26 | 3.8% | 1 | 0 |
| Kuponcu Kemal | 6,069 | 25 | 4.0% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,858 | 87 | 35.6% | 4 | 1 |
| Cesur Cemal | 8,542 | 87 | 9.2% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 97 |
| Mantıklı Mehmet | 8,802 | 88 | 37.5% | 4 | 0 |
| Değerci Deniz | 11,282 | 61 | 19.7% | 4 | 0 |
| Stratejik Selin | 10,700 | 61 | 19.7% | 4 | 0 |
| Plase Pınar | 9,578 | 53 | 56.6% | 4 | 35 |
| Dengeli Derya | 9,900 | 36 | 33.3% | 4 | 25 |
| İkili İlhan | 9,090 | 68 | 14.7% | 4 | 20 |
| Sıralı Sibel | 8,775 | 88 | 11.4% | 4 | 0 |
| Üçlü Ümit | 8,492 | 50 | 10.0% | 4 | 38 |
| Çifte Çağla | 7,500 | 88 | 8.0% | 4 | 0 |
| Rastgele Remzi | 8,905 | 85 | 16.5% | 4 | 3 |
| Altılı Ayşe | 3,606 | 41 | 4.9% | 2 | 0 |
| Kuponcu Kemal | 4,722 | 42 | 7.1% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 4,652 | 341 | 29.6% | 0 | 0 |
| Cesur Cemal | 3,980 | 270 | 5.6% | 0 | 1 |
| Bitik Bilal | 12,464 | 132 | 32.6% | 0 | 0 |
| Mantıklı Mehmet | 3,888 | 341 | 27.9% | 0 | 0 |
| Değerci Deniz | 10,688 | 53 | 18.9% | 0 | 0 |
| Stratejik Selin | 9,654 | 53 | 18.9% | 0 | 0 |
| Plase Pınar | 8,918 | 221 | 49.3% | 0 | 120 |
| Dengeli Derya | 10,058 | 34 | 32.4% | 0 | 19 |
| İkili İlhan | 6,480 | 317 | 13.9% | 0 | 24 |
| Sıralı Sibel | 3,062 | 341 | 7.3% | 0 | 0 |
| Üçlü Ümit | 9,596 | 181 | 10.5% | 0 | 160 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -1,272 | 337 | 7.4% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 79 | 9 | 2 | 379.30 |
| 3'LÜ GANYAN | Kuponcu Kemal | 79 | 9 | 2 | 379.30 |
| 4'LÜ GANYAN | Altılı Ayşe | 44 | 3 | 1 | 394.18 |
| 4'LÜ GANYAN | Kuponcu Kemal | 44 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 52 | 2 | 1 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 52 | 4 | 1 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 14 | 1 | 1 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 14 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 35 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 35 | 2 | 1 | 126.10 |
| PLASE İKİLİ | İkili İlhan | 157 | 21 | 7 | 185.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 94 | 0 | 4 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 58 | 1 | 2 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 58 | 3 | 2 | 89.99 |
