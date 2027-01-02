# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,905 (116) | 7,905 (116) | 7,905 (116) | 7,938 (120) | 7,832 (135) | 8,302 (119) | 3,412 (470) |
| Cesur Cemal | 9,102 (115) | 9,102 (115) | 9,102 (115) | 8,902 (119) | 7,605 (133) | 8,000 (118) | 1,202 (367) |
| Bitik Bilal | 21,964 (158) | 21,964 (158) | 21,964 (158) | 22,120 (164) | 0 (10) | 0 (29) | 32,476 (180) |
| Mantıklı Mehmet | 7,772 (132) | 7,712 (132) | 7,912 (132) | 7,992 (140) | 7,370 (138) | 7,922 (119) | 3,115 (470) |
| Değerci Deniz | 10,912 (50) | 10,350 (56) | 9,372 (64) | 9,788 (76) | 11,600 (208) | 10,620 (86) | 9,888 (74) |
| Stratejik Selin | 10,554 (50) | 9,537 (56) | 8,433 (64) | 8,843 (75) | 15,180 (166) | 9,899 (76) | 9,129 (74) |
| Plase Pınar | 9,480 (66) | 9,445 (63) | 9,545 (66) | 9,295 (69) | 9,482 (65) | 9,052 (69) | 8,708 (302) |
| Dengeli Derya | 11,318 (33) | 10,565 (36) | 9,740 (43) | 9,980 (50) | 9,360 (139) | 9,570 (54) | 10,080 (48) |
| İkili İlhan | 8,845 (105) | 8,768 (104) | 8,800 (104) | 8,860 (112) | 7,960 (110) | 8,505 (94) | 6,190 (436) |
| Sıralı Sibel | 8,365 (132) | 8,528 (132) | 8,725 (132) | 8,395 (140) | 9,652 (140) | 8,182 (120) | 2,525 (470) |
| Üçlü Ümit | 10,420 (81) | 10,220 (85) | 9,684 (86) | 9,857 (92) | 9,104 (86) | 8,018 (72) | 8,194 (250) |
| Çifte Çağla | 7,000 (132) | 6,588 (132) | 6,772 (132) | 6,925 (140) | 6,718 (140) | 5,988 (120) | 10,000 (0) |
| Rastgele Remzi | 7,968 (132) | 7,968 (132) | 7,968 (132) | 8,642 (140) | 8,920 (135) | 7,690 (116) | -5,692 (464) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,487 (34) | 880 (56) | 10,000 (0) |
| Kuponcu Kemal | 6,434 (29) | 6,434 (29) | 6,434 (29) | 6,434 (29) | 4,582 (33) | 2,734 (58) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,905 | 116 | 41.4% | 0 | 0 |
| Cesur Cemal | 9,102 | 115 | 7.8% | 1 | 0 |
| Bitik Bilal | 21,964 | 158 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 7,772 | 132 | 40.9% | 0 | 0 |
| Değerci Deniz | 10,912 | 50 | 18.0% | 0 | 0 |
| Stratejik Selin | 10,554 | 50 | 18.0% | 0 | 0 |
| Plase Pınar | 9,480 | 66 | 62.1% | 0 | 66 |
| Dengeli Derya | 11,318 | 33 | 42.4% | 0 | 17 |
| İkili İlhan | 8,845 | 105 | 23.8% | 0 | 27 |
| Sıralı Sibel | 8,365 | 132 | 15.2% | 0 | 0 |
| Üçlü Ümit | 10,420 | 81 | 22.2% | 0 | 51 |
| Çifte Çağla | 7,000 | 132 | 12.9% | 0 | 0 |
| Rastgele Remzi | 7,968 | 132 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,434 | 29 | 10.3% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,905 | 116 | 41.4% | 0 | 0 |
| Cesur Cemal | 9,102 | 115 | 7.8% | 1 | 0 |
| Bitik Bilal | 21,964 | 158 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 7,712 | 132 | 40.2% | 0 | 0 |
| Değerci Deniz | 10,350 | 56 | 14.3% | 0 | 0 |
| Stratejik Selin | 9,537 | 56 | 14.3% | 0 | 0 |
| Plase Pınar | 9,445 | 63 | 60.3% | 0 | 69 |
| Dengeli Derya | 10,565 | 36 | 30.6% | 0 | 20 |
| İkili İlhan | 8,768 | 104 | 23.1% | 0 | 28 |
| Sıralı Sibel | 8,528 | 132 | 14.4% | 0 | 0 |
| Üçlü Ümit | 10,220 | 85 | 21.2% | 0 | 47 |
| Çifte Çağla | 6,588 | 132 | 11.4% | 0 | 0 |
| Rastgele Remzi | 7,968 | 132 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,434 | 29 | 10.3% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,905 | 116 | 41.4% | 0 | 0 |
| Cesur Cemal | 9,102 | 115 | 7.8% | 1 | 0 |
| Bitik Bilal | 21,964 | 158 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 7,912 | 132 | 42.4% | 0 | 0 |
| Değerci Deniz | 9,372 | 64 | 12.5% | 0 | 0 |
| Stratejik Selin | 8,433 | 64 | 12.5% | 0 | 0 |
| Plase Pınar | 9,545 | 66 | 63.6% | 0 | 66 |
| Dengeli Derya | 9,740 | 43 | 27.9% | 0 | 21 |
| İkili İlhan | 8,800 | 104 | 24.0% | 0 | 28 |
| Sıralı Sibel | 8,725 | 132 | 15.2% | 0 | 0 |
| Üçlü Ümit | 9,684 | 86 | 18.6% | 0 | 46 |
| Çifte Çağla | 6,772 | 132 | 12.1% | 0 | 0 |
| Rastgele Remzi | 7,968 | 132 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,434 | 29 | 10.3% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,938 | 120 | 42.5% | 0 | 0 |
| Cesur Cemal | 8,902 | 119 | 7.6% | 1 | 0 |
| Bitik Bilal | 22,120 | 164 | 38.4% | 0 | 0 |
| Mantıklı Mehmet | 7,992 | 140 | 43.6% | 0 | 0 |
| Değerci Deniz | 9,788 | 76 | 14.5% | 0 | 0 |
| Stratejik Selin | 8,843 | 75 | 14.7% | 0 | 0 |
| Plase Pınar | 9,295 | 69 | 60.9% | 0 | 71 |
| Dengeli Derya | 9,980 | 50 | 32.0% | 0 | 26 |
| İkili İlhan | 8,860 | 112 | 24.1% | 0 | 28 |
| Sıralı Sibel | 8,395 | 140 | 15.0% | 0 | 0 |
| Üçlü Ümit | 9,857 | 92 | 19.6% | 0 | 48 |
| Çifte Çağla | 6,925 | 140 | 13.6% | 0 | 0 |
| Rastgele Remzi | 8,642 | 140 | 13.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,434 | 29 | 10.3% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,832 | 135 | 34.8% | 4 | 1 |
| Cesur Cemal | 7,605 | 133 | 9.0% | 5 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 188 |
| Mantıklı Mehmet | 7,370 | 138 | 37.0% | 4 | 2 |
| Değerci Deniz | 11,600 | 208 | 17.3% | 6 | 2 |
| Stratejik Selin | 15,180 | 166 | 18.1% | 6 | 38 |
| Plase Pınar | 9,482 | 65 | 61.5% | 4 | 75 |
| Dengeli Derya | 9,360 | 139 | 30.2% | 6 | 71 |
| İkili İlhan | 7,960 | 110 | 16.4% | 4 | 30 |
| Sıralı Sibel | 9,652 | 140 | 14.3% | 4 | 0 |
| Üçlü Ümit | 9,104 | 86 | 14.0% | 4 | 54 |
| Çifte Çağla | 6,718 | 140 | 12.1% | 4 | 0 |
| Rastgele Remzi | 8,920 | 135 | 14.1% | 4 | 5 |
| Altılı Ayşe | 12,487 | 34 | 5.9% | 1 | 0 |
| Kuponcu Kemal | 4,582 | 33 | 3.0% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,302 | 119 | 37.0% | 4 | 1 |
| Cesur Cemal | 8,000 | 118 | 9.3% | 5 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 145 |
| Mantıklı Mehmet | 7,922 | 119 | 35.3% | 4 | 1 |
| Değerci Deniz | 10,620 | 86 | 16.3% | 4 | 1 |
| Stratejik Selin | 9,899 | 76 | 17.1% | 15 | 0 |
| Plase Pınar | 9,052 | 69 | 49.3% | 4 | 51 |
| Dengeli Derya | 9,570 | 54 | 29.6% | 4 | 33 |
| İkili İlhan | 8,505 | 94 | 16.0% | 4 | 26 |
| Sıralı Sibel | 8,182 | 120 | 11.7% | 4 | 0 |
| Üçlü Ümit | 8,018 | 72 | 9.7% | 4 | 48 |
| Çifte Çağla | 5,988 | 120 | 6.7% | 4 | 0 |
| Rastgele Remzi | 7,690 | 116 | 12.9% | 4 | 4 |
| Altılı Ayşe | 880 | 56 | 3.6% | 3 | 0 |
| Kuponcu Kemal | 2,734 | 58 | 6.9% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 3,412 | 470 | 31.5% | 1 | 0 |
| Cesur Cemal | 1,202 | 367 | 4.9% | 1 | 1 |
| Bitik Bilal | 32,476 | 180 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 3,115 | 470 | 30.4% | 1 | 0 |
| Değerci Deniz | 9,888 | 74 | 14.9% | 0 | 0 |
| Stratejik Selin | 9,129 | 74 | 14.9% | 0 | 0 |
| Plase Pınar | 8,708 | 302 | 51.3% | 1 | 168 |
| Dengeli Derya | 10,080 | 48 | 33.3% | 0 | 26 |
| İkili İlhan | 6,190 | 436 | 15.6% | 1 | 34 |
| Sıralı Sibel | 2,525 | 470 | 8.3% | 1 | 0 |
| Üçlü Ümit | 8,194 | 250 | 10.4% | 1 | 220 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -5,692 | 464 | 7.5% | 1 | 6 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 108 | 13 | 3 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 108 | 14 | 3 | 783.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 59 | 6 | 2 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 59 | 6 | 2 | 1,280.63 |
| 5'Lİ GANYAN | Altılı Ayşe | 73 | 3 | 2 | 890.17 |
| 5'Lİ GANYAN | Kuponcu Kemal | 73 | 6 | 2 | 3,189.28 |
| 7'Lİ GANYAN | Altılı Ayşe | 25 | 1 | 2 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 25 | 0 | 2 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 48 | 2 | 2 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 48 | 3 | 2 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 212 | 30 | 4 | 239.10 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 108 | 0 | 2 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 77 | 1 | 2 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 78 | 3 | 2 | 89.99 |
