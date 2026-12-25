# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 (88) | 8,320 (88) | 8,320 (88) | 8,352 (92) | 8,188 (107) | 8,658 (91) | 4,300 (355) |
| Cesur Cemal | 9,800 (88) | 9,800 (88) | 9,800 (88) | 9,600 (92) | 7,948 (106) | 8,342 (91) | 3,980 (270) |
| Bitik Bilal | 19,211 (122) | 19,211 (122) | 19,211 (122) | 19,367 (128) | 0 (10) | 0 (29) | 14,034 (138) |
| Mantıklı Mehmet | 7,998 (104) | 7,938 (104) | 8,082 (104) | 8,162 (112) | 7,580 (112) | 8,602 (92) | 3,972 (355) |
| Değerci Deniz | 11,112 (41) | 10,700 (44) | 9,872 (49) | 10,438 (58) | 11,730 (167) | 11,082 (65) | 10,538 (56) |
| Stratejik Selin | 10,667 (41) | 9,769 (44) | 8,787 (49) | 9,209 (57) | 15,431 (132) | 10,370 (65) | 9,477 (56) |
| Plase Pınar | 9,492 (53) | 9,482 (51) | 9,542 (52) | 9,328 (55) | 9,638 (55) | 9,478 (55) | 8,980 (230) |
| Dengeli Derya | 11,245 (27) | 10,592 (28) | 9,770 (32) | 9,858 (38) | 8,930 (111) | 9,800 (38) | 9,958 (36) |
| İkili İlhan | 9,348 (82) | 9,270 (81) | 9,302 (81) | 9,362 (89) | 8,852 (88) | 9,298 (71) | 6,525 (330) |
| Sıralı Sibel | 9,172 (104) | 9,335 (104) | 9,532 (104) | 9,202 (112) | 10,710 (112) | 8,898 (92) | 3,350 (355) |
| Üçlü Ümit | 10,236 (65) | 10,036 (69) | 9,550 (69) | 9,672 (76) | 9,083 (72) | 8,392 (52) | 9,660 (189) |
| Çifte Çağla | 7,328 (104) | 7,078 (104) | 7,262 (104) | 7,252 (112) | 7,015 (112) | 7,300 (92) | 10,000 (0) |
| Rastgele Remzi | 9,032 (104) | 9,032 (104) | 9,032 (104) | 9,708 (112) | 9,935 (108) | 8,705 (89) | -1,792 (351) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 12,793 (27) | 3,246 (43) | 10,000 (0) |
| Kuponcu Kemal | 7,237 (22) | 7,237 (22) | 7,237 (22) | 7,237 (22) | 5,889 (26) | 4,362 (44) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 7,998 | 104 | 38.5% | 0 | 0 |
| Değerci Deniz | 11,112 | 41 | 19.5% | 0 | 0 |
| Stratejik Selin | 10,667 | 41 | 19.5% | 0 | 0 |
| Plase Pınar | 9,492 | 53 | 62.3% | 0 | 51 |
| Dengeli Derya | 11,245 | 27 | 40.7% | 0 | 14 |
| İkili İlhan | 9,348 | 82 | 24.4% | 0 | 22 |
| Sıralı Sibel | 9,172 | 104 | 16.3% | 0 | 0 |
| Üçlü Ümit | 10,236 | 65 | 21.5% | 0 | 39 |
| Çifte Çağla | 7,328 | 104 | 10.6% | 0 | 0 |
| Rastgele Remzi | 9,032 | 104 | 15.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,237 | 22 | 9.1% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 7,938 | 104 | 37.5% | 0 | 0 |
| Değerci Deniz | 10,700 | 44 | 15.9% | 0 | 0 |
| Stratejik Selin | 9,769 | 44 | 15.9% | 0 | 0 |
| Plase Pınar | 9,482 | 51 | 60.8% | 0 | 53 |
| Dengeli Derya | 10,592 | 28 | 28.6% | 0 | 16 |
| İkili İlhan | 9,270 | 81 | 23.5% | 0 | 23 |
| Sıralı Sibel | 9,335 | 104 | 15.4% | 0 | 0 |
| Üçlü Ümit | 10,036 | 69 | 20.3% | 0 | 35 |
| Çifte Çağla | 7,078 | 104 | 9.6% | 0 | 0 |
| Rastgele Remzi | 9,032 | 104 | 15.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,237 | 22 | 9.1% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 8,082 | 104 | 39.4% | 0 | 0 |
| Değerci Deniz | 9,872 | 49 | 14.3% | 0 | 0 |
| Stratejik Selin | 8,787 | 49 | 14.3% | 0 | 0 |
| Plase Pınar | 9,542 | 52 | 63.5% | 0 | 52 |
| Dengeli Derya | 9,770 | 32 | 25.0% | 0 | 17 |
| İkili İlhan | 9,302 | 81 | 24.7% | 0 | 23 |
| Sıralı Sibel | 9,532 | 104 | 16.3% | 0 | 0 |
| Üçlü Ümit | 9,550 | 69 | 17.4% | 0 | 35 |
| Çifte Çağla | 7,262 | 104 | 10.6% | 0 | 0 |
| Rastgele Remzi | 9,032 | 104 | 15.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,237 | 22 | 9.1% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 92 | 41.3% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,367 | 128 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,162 | 112 | 41.1% | 0 | 0 |
| Değerci Deniz | 10,438 | 58 | 17.2% | 0 | 0 |
| Stratejik Selin | 9,209 | 57 | 17.5% | 0 | 0 |
| Plase Pınar | 9,328 | 55 | 60.0% | 0 | 57 |
| Dengeli Derya | 9,858 | 38 | 28.9% | 0 | 20 |
| İkili İlhan | 9,362 | 89 | 24.7% | 0 | 23 |
| Sıralı Sibel | 9,202 | 112 | 16.1% | 0 | 0 |
| Üçlü Ümit | 9,672 | 76 | 18.4% | 0 | 36 |
| Çifte Çağla | 7,252 | 112 | 11.6% | 0 | 0 |
| Rastgele Remzi | 9,708 | 112 | 16.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,237 | 22 | 9.1% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,188 | 107 | 31.8% | 0 | 1 |
| Cesur Cemal | 7,948 | 106 | 8.5% | 0 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 146 |
| Mantıklı Mehmet | 7,580 | 112 | 33.0% | 0 | 0 |
| Değerci Deniz | 11,730 | 167 | 17.4% | 0 | 1 |
| Stratejik Selin | 15,431 | 132 | 18.2% | 0 | 30 |
| Plase Pınar | 9,638 | 55 | 63.6% | 0 | 57 |
| Dengeli Derya | 8,930 | 111 | 27.0% | 0 | 57 |
| İkili İlhan | 8,852 | 88 | 18.2% | 0 | 24 |
| Sıralı Sibel | 10,710 | 112 | 16.1% | 0 | 0 |
| Üçlü Ümit | 9,083 | 72 | 13.9% | 0 | 40 |
| Çifte Çağla | 7,015 | 112 | 9.8% | 0 | 0 |
| Rastgele Remzi | 9,935 | 108 | 16.7% | 0 | 4 |
| Altılı Ayşe | 12,793 | 27 | 3.7% | 0 | 0 |
| Kuponcu Kemal | 5,889 | 26 | 3.8% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,658 | 91 | 34.1% | 0 | 1 |
| Cesur Cemal | 8,342 | 91 | 8.8% | 0 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 103 |
| Mantıklı Mehmet | 8,602 | 92 | 35.9% | 0 | 0 |
| Değerci Deniz | 11,082 | 65 | 18.5% | 0 | 0 |
| Stratejik Selin | 10,370 | 65 | 18.5% | 0 | 0 |
| Plase Pınar | 9,478 | 55 | 54.5% | 0 | 37 |
| Dengeli Derya | 9,800 | 38 | 31.6% | 0 | 27 |
| İkili İlhan | 9,298 | 71 | 16.9% | 0 | 21 |
| Sıralı Sibel | 8,898 | 92 | 12.0% | 0 | 0 |
| Üçlü Ümit | 8,392 | 52 | 9.6% | 0 | 40 |
| Çifte Çağla | 7,300 | 92 | 7.6% | 0 | 0 |
| Rastgele Remzi | 8,705 | 89 | 15.7% | 0 | 3 |
| Altılı Ayşe | 3,246 | 43 | 4.7% | 1 | 0 |
| Kuponcu Kemal | 4,362 | 44 | 6.8% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 4,300 | 355 | 29.3% | 0 | 0 |
| Cesur Cemal | 3,980 | 270 | 5.6% | 0 | 1 |
| Bitik Bilal | 14,034 | 138 | 31.9% | 0 | 0 |
| Mantıklı Mehmet | 3,972 | 355 | 28.2% | 0 | 0 |
| Değerci Deniz | 10,538 | 56 | 17.9% | 0 | 0 |
| Stratejik Selin | 9,477 | 56 | 17.9% | 0 | 0 |
| Plase Pınar | 8,980 | 230 | 49.6% | 0 | 125 |
| Dengeli Derya | 9,958 | 36 | 30.6% | 0 | 20 |
| İkili İlhan | 6,525 | 330 | 14.2% | 0 | 25 |
| Sıralı Sibel | 3,350 | 355 | 7.6% | 0 | 0 |
| Üçlü Ümit | 9,660 | 189 | 10.6% | 0 | 166 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -1,792 | 351 | 7.4% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 82 | 11 | 0 | 559.50 |
| 3'LÜ GANYAN | Kuponcu Kemal | 82 | 10 | 0 | 444.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 46 | 5 | 0 | 1,042.90 |
| 4'LÜ GANYAN | Kuponcu Kemal | 46 | 3 | 0 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 54 | 2 | 0 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 54 | 4 | 0 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 15 | 1 | 0 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 15 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 36 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 36 | 2 | 0 | 126.10 |
| PLASE İKİLİ | İkili İlhan | 164 | 22 | 0 | 192.00 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 98 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 60 | 1 | 0 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 60 | 3 | 0 | 89.99 |
