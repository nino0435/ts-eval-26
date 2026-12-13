# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,882 (56) | 8,882 (56) | 8,882 (56) | 8,915 (60) | 9,040 (60) | 9,510 (44) | 8,048 (173) |
| Cesur Cemal | 9,780 (56) | 9,780 (56) | 9,780 (56) | 9,580 (60) | 9,315 (59) | 9,710 (44) | 6,468 (168) |
| Bitik Bilal | 13,024 (81) | 13,024 (81) | 13,024 (81) | 13,180 (87) | 0 (10) | 0 (29) | 17,940 (66) |
| Mantıklı Mehmet | 8,715 (56) | 8,715 (56) | 8,800 (56) | 8,948 (64) | 8,858 (64) | 9,332 (44) | 6,928 (173) |
| Değerci Deniz | 10,060 (17) | 10,158 (19) | 9,660 (25) | 10,220 (29) | 11,402 (95) | 11,842 (31) | 10,370 (26) |
| Stratejik Selin | 9,913 (17) | 9,743 (19) | 9,194 (25) | 9,662 (28) | 13,081 (74) | 11,933 (31) | 9,986 (26) |
| Plase Pınar | 9,825 (29) | 9,818 (28) | 9,898 (30) | 9,798 (33) | 9,788 (31) | 9,942 (27) | 9,330 (112) |
| Dengeli Derya | 10,318 (8) | 10,030 (9) | 9,712 (15) | 9,712 (15) | 9,388 (61) | 9,742 (16) | 9,812 (13) |
| İkili İlhan | 9,190 (43) | 9,180 (43) | 9,362 (43) | 9,422 (51) | 9,342 (52) | 10,145 (33) | 7,270 (161) |
| Sıralı Sibel | 9,035 (56) | 8,838 (56) | 9,035 (56) | 8,940 (64) | 11,078 (64) | 8,782 (44) | 5,560 (173) |
| Üçlü Ümit | 10,622 (39) | 10,622 (39) | 10,136 (39) | 10,315 (47) | 9,492 (42) | 9,685 (24) | 8,243 (91) |
| Çifte Çağla | 8,998 (56) | 8,748 (56) | 8,932 (56) | 8,922 (64) | 8,442 (64) | 9,375 (44) | 10,000 (0) |
| Rastgele Remzi | 10,162 (56) | 10,162 (56) | 10,162 (56) | 10,838 (64) | 10,860 (60) | 9,630 (41) | 4,590 (171) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 7,149 (15) | 7,111 (19) | 10,000 (0) |
| Kuponcu Kemal | 8,857 (10) | 8,857 (10) | 8,857 (10) | 8,857 (10) | 8,137 (14) | 7,046 (20) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,882 | 56 | 39.3% | 0 | 0 |
| Cesur Cemal | 9,780 | 56 | 8.9% | 0 | 0 |
| Bitik Bilal | 13,024 | 81 | 40.7% | 0 | 0 |
| Mantıklı Mehmet | 8,715 | 56 | 35.7% | 0 | 0 |
| Değerci Deniz | 10,060 | 17 | 17.6% | 0 | 0 |
| Stratejik Selin | 9,913 | 17 | 17.6% | 0 | 0 |
| Plase Pınar | 9,825 | 29 | 69.0% | 0 | 27 |
| Dengeli Derya | 10,318 | 8 | 37.5% | 0 | 9 |
| İkili İlhan | 9,190 | 43 | 18.6% | 0 | 13 |
| Sıralı Sibel | 9,035 | 56 | 14.3% | 0 | 0 |
| Üçlü Ümit | 10,622 | 39 | 25.6% | 0 | 17 |
| Çifte Çağla | 8,998 | 56 | 12.5% | 0 | 0 |
| Rastgele Remzi | 10,162 | 56 | 17.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,857 | 10 | 10.0% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,882 | 56 | 39.3% | 0 | 0 |
| Cesur Cemal | 9,780 | 56 | 8.9% | 0 | 0 |
| Bitik Bilal | 13,024 | 81 | 40.7% | 0 | 0 |
| Mantıklı Mehmet | 8,715 | 56 | 35.7% | 0 | 0 |
| Değerci Deniz | 10,158 | 19 | 15.8% | 0 | 0 |
| Stratejik Selin | 9,743 | 19 | 15.8% | 0 | 0 |
| Plase Pınar | 9,818 | 28 | 67.9% | 0 | 28 |
| Dengeli Derya | 10,030 | 9 | 22.2% | 0 | 10 |
| İkili İlhan | 9,180 | 43 | 18.6% | 0 | 13 |
| Sıralı Sibel | 8,838 | 56 | 12.5% | 0 | 0 |
| Üçlü Ümit | 10,622 | 39 | 25.6% | 0 | 17 |
| Çifte Çağla | 8,748 | 56 | 10.7% | 0 | 0 |
| Rastgele Remzi | 10,162 | 56 | 17.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,857 | 10 | 10.0% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,882 | 56 | 39.3% | 0 | 0 |
| Cesur Cemal | 9,780 | 56 | 8.9% | 0 | 0 |
| Bitik Bilal | 13,024 | 81 | 40.7% | 0 | 0 |
| Mantıklı Mehmet | 8,800 | 56 | 37.5% | 0 | 0 |
| Değerci Deniz | 9,660 | 25 | 12.0% | 0 | 0 |
| Stratejik Selin | 9,194 | 25 | 12.0% | 0 | 0 |
| Plase Pınar | 9,898 | 30 | 73.3% | 0 | 26 |
| Dengeli Derya | 9,712 | 15 | 13.3% | 0 | 10 |
| İkili İlhan | 9,362 | 43 | 20.9% | 0 | 13 |
| Sıralı Sibel | 9,035 | 56 | 14.3% | 0 | 0 |
| Üçlü Ümit | 10,136 | 39 | 20.5% | 0 | 17 |
| Çifte Çağla | 8,932 | 56 | 12.5% | 0 | 0 |
| Rastgele Remzi | 10,162 | 56 | 17.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,857 | 10 | 10.0% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,915 | 60 | 41.7% | 0 | 0 |
| Cesur Cemal | 9,580 | 60 | 8.3% | 0 | 0 |
| Bitik Bilal | 13,180 | 87 | 41.4% | 0 | 0 |
| Mantıklı Mehmet | 8,948 | 64 | 42.2% | 0 | 0 |
| Değerci Deniz | 10,220 | 29 | 17.2% | 0 | 0 |
| Stratejik Selin | 9,662 | 28 | 17.9% | 0 | 0 |
| Plase Pınar | 9,798 | 33 | 69.7% | 0 | 31 |
| Dengeli Derya | 9,712 | 15 | 13.3% | 0 | 14 |
| İkili İlhan | 9,422 | 51 | 21.6% | 0 | 13 |
| Sıralı Sibel | 8,940 | 64 | 14.1% | 0 | 0 |
| Üçlü Ümit | 10,315 | 47 | 23.4% | 0 | 17 |
| Çifte Çağla | 8,922 | 64 | 14.1% | 0 | 0 |
| Rastgele Remzi | 10,838 | 64 | 18.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,857 | 10 | 10.0% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,040 | 60 | 35.0% | 0 | 0 |
| Cesur Cemal | 9,315 | 59 | 8.5% | 0 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 76 |
| Mantıklı Mehmet | 8,858 | 64 | 37.5% | 0 | 0 |
| Değerci Deniz | 11,402 | 95 | 16.8% | 0 | 1 |
| Stratejik Selin | 13,081 | 74 | 17.6% | 0 | 16 |
| Plase Pınar | 9,788 | 31 | 67.7% | 0 | 33 |
| Dengeli Derya | 9,388 | 61 | 23.0% | 0 | 35 |
| İkili İlhan | 9,342 | 52 | 17.3% | 0 | 12 |
| Sıralı Sibel | 11,078 | 64 | 18.8% | 0 | 0 |
| Üçlü Ümit | 9,492 | 42 | 16.7% | 0 | 22 |
| Çifte Çağla | 8,442 | 64 | 10.9% | 0 | 0 |
| Rastgele Remzi | 10,860 | 60 | 18.3% | 0 | 4 |
| Altılı Ayşe | 7,149 | 15 | 0.0% | 0 | 0 |
| Kuponcu Kemal | 8,137 | 14 | 7.1% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,510 | 44 | 40.9% | 0 | 0 |
| Cesur Cemal | 9,710 | 44 | 9.1% | 0 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 33 |
| Mantıklı Mehmet | 9,332 | 44 | 38.6% | 0 | 0 |
| Değerci Deniz | 11,842 | 31 | 29.0% | 0 | 0 |
| Stratejik Selin | 11,933 | 31 | 29.0% | 0 | 0 |
| Plase Pınar | 9,942 | 27 | 66.7% | 0 | 17 |
| Dengeli Derya | 9,742 | 16 | 31.2% | 0 | 15 |
| İkili İlhan | 10,145 | 33 | 18.2% | 0 | 11 |
| Sıralı Sibel | 8,782 | 44 | 9.1% | 0 | 0 |
| Üçlü Ümit | 9,685 | 24 | 16.7% | 0 | 20 |
| Çifte Çağla | 9,375 | 44 | 11.4% | 0 | 0 |
| Rastgele Remzi | 9,630 | 41 | 17.1% | 0 | 3 |
| Altılı Ayşe | 7,111 | 19 | 5.3% | 1 | 0 |
| Kuponcu Kemal | 7,046 | 20 | 5.0% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,048 | 173 | 31.8% | 0 | 0 |
| Cesur Cemal | 6,468 | 168 | 5.4% | 0 | 1 |
| Bitik Bilal | 17,940 | 66 | 37.9% | 0 | 0 |
| Mantıklı Mehmet | 6,928 | 173 | 28.3% | 0 | 0 |
| Değerci Deniz | 10,370 | 26 | 19.2% | 0 | 0 |
| Stratejik Selin | 9,986 | 26 | 19.2% | 0 | 0 |
| Plase Pınar | 9,330 | 112 | 50.9% | 0 | 61 |
| Dengeli Derya | 9,812 | 13 | 15.4% | 0 | 13 |
| İkili İlhan | 7,270 | 161 | 11.8% | 0 | 12 |
| Sıralı Sibel | 5,560 | 173 | 6.4% | 0 | 0 |
| Üçlü Ümit | 8,243 | 91 | 9.9% | 0 | 82 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 4,590 | 171 | 7.6% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 40 | 5 | 0 | 201.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 40 | 5 | 0 | 201.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 22 | 2 | 0 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 22 | 3 | 0 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 27 | 1 | 0 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 27 | 3 | 0 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 5 | 0 | 0 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 5 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 18 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 18 | 1 | 0 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 78 | 11 | 0 | 81.20 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 51 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 31 | 0 | 0 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 31 | 1 | 0 | 19.12 |
