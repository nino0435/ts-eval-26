# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 (68) | 8,352 (68) | 8,352 (68) | 8,385 (72) | 8,788 (71) | 9,258 (55) | 6,835 (218) |
| Cesur Cemal | 10,225 (68) | 10,225 (68) | 10,225 (68) | 10,025 (72) | 9,262 (71) | 9,658 (56) | 5,342 (213) |
| Bitik Bilal | 18,244 (98) | 18,244 (98) | 18,244 (98) | 18,400 (104) | 0 (10) | 0 (29) | 23,190 (84) |
| Mantıklı Mehmet | 8,552 (68) | 8,552 (68) | 8,638 (68) | 8,778 (76) | 8,600 (76) | 9,138 (56) | 5,862 (218) |
| Değerci Deniz | 10,492 (24) | 10,590 (26) | 10,338 (31) | 11,052 (37) | 10,985 (113) | 11,848 (41) | 11,152 (35) |
| Stratejik Selin | 10,250 (24) | 9,876 (26) | 9,485 (31) | 10,172 (36) | 11,837 (88) | 11,666 (41) | 10,477 (35) |
| Plase Pınar | 9,708 (36) | 9,700 (35) | 9,780 (37) | 9,615 (39) | 9,832 (38) | 9,760 (35) | 9,352 (145) |
| Dengeli Derya | 10,268 (12) | 9,930 (14) | 9,735 (19) | 9,908 (21) | 9,380 (76) | 9,915 (22) | 10,008 (19) |
| İkili İlhan | 9,252 (54) | 9,242 (54) | 9,158 (54) | 9,218 (62) | 8,792 (63) | 9,595 (44) | 7,682 (205) |
| Sıralı Sibel | 9,412 (68) | 9,215 (68) | 9,412 (68) | 9,318 (76) | 10,790 (76) | 9,168 (56) | 5,522 (218) |
| Üçlü Ümit | 10,491 (48) | 10,441 (49) | 9,955 (49) | 10,134 (57) | 9,595 (52) | 9,285 (32) | 7,870 (118) |
| Çifte Çağla | 8,675 (68) | 8,425 (68) | 8,610 (68) | 8,600 (76) | 7,842 (76) | 8,775 (56) | 10,000 (0) |
| Rastgele Remzi | 9,910 (68) | 9,910 (68) | 9,910 (68) | 10,585 (76) | 10,608 (72) | 9,378 (53) | 3,360 (216) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 6,569 (18) | 6,016 (25) | 10,000 (0) |
| Kuponcu Kemal | 8,297 (13) | 8,297 (13) | 8,297 (13) | 8,297 (13) | 7,577 (17) | 5,951 (26) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,552 | 68 | 35.3% | 0 | 0 |
| Değerci Deniz | 10,492 | 24 | 20.8% | 0 | 0 |
| Stratejik Selin | 10,250 | 24 | 20.8% | 0 | 0 |
| Plase Pınar | 9,708 | 36 | 63.9% | 0 | 32 |
| Dengeli Derya | 10,268 | 12 | 33.3% | 0 | 12 |
| İkili İlhan | 9,252 | 54 | 18.5% | 0 | 14 |
| Sıralı Sibel | 9,412 | 68 | 14.7% | 0 | 0 |
| Üçlü Ümit | 10,491 | 48 | 22.9% | 0 | 20 |
| Çifte Çağla | 8,675 | 68 | 11.8% | 0 | 0 |
| Rastgele Remzi | 9,910 | 68 | 17.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,297 | 13 | 7.7% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,552 | 68 | 35.3% | 0 | 0 |
| Değerci Deniz | 10,590 | 26 | 19.2% | 0 | 0 |
| Stratejik Selin | 9,876 | 26 | 19.2% | 0 | 0 |
| Plase Pınar | 9,700 | 35 | 62.9% | 0 | 33 |
| Dengeli Derya | 9,930 | 14 | 21.4% | 0 | 12 |
| İkili İlhan | 9,242 | 54 | 18.5% | 0 | 14 |
| Sıralı Sibel | 9,215 | 68 | 13.2% | 0 | 0 |
| Üçlü Ümit | 10,441 | 49 | 22.4% | 0 | 19 |
| Çifte Çağla | 8,425 | 68 | 10.3% | 0 | 0 |
| Rastgele Remzi | 9,910 | 68 | 17.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,297 | 13 | 7.7% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,638 | 68 | 36.8% | 0 | 0 |
| Değerci Deniz | 10,338 | 31 | 19.4% | 0 | 0 |
| Stratejik Selin | 9,485 | 31 | 19.4% | 0 | 0 |
| Plase Pınar | 9,780 | 37 | 67.6% | 0 | 31 |
| Dengeli Derya | 9,735 | 19 | 21.1% | 0 | 12 |
| İkili İlhan | 9,158 | 54 | 18.5% | 0 | 14 |
| Sıralı Sibel | 9,412 | 68 | 14.7% | 0 | 0 |
| Üçlü Ümit | 9,955 | 49 | 18.4% | 0 | 19 |
| Çifte Çağla | 8,610 | 68 | 11.8% | 0 | 0 |
| Rastgele Remzi | 9,910 | 68 | 17.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,297 | 13 | 7.7% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,385 | 72 | 36.1% | 0 | 0 |
| Cesur Cemal | 10,025 | 72 | 9.7% | 0 | 0 |
| Bitik Bilal | 18,400 | 104 | 37.5% | 0 | 0 |
| Mantıklı Mehmet | 8,778 | 76 | 40.8% | 0 | 0 |
| Değerci Deniz | 11,052 | 37 | 24.3% | 0 | 0 |
| Stratejik Selin | 10,172 | 36 | 25.0% | 0 | 0 |
| Plase Pınar | 9,615 | 39 | 64.1% | 0 | 37 |
| Dengeli Derya | 9,908 | 21 | 28.6% | 0 | 16 |
| İkili İlhan | 9,218 | 62 | 19.4% | 0 | 14 |
| Sıralı Sibel | 9,318 | 76 | 14.5% | 0 | 0 |
| Üçlü Ümit | 10,134 | 57 | 21.1% | 0 | 19 |
| Çifte Çağla | 8,600 | 76 | 13.2% | 0 | 0 |
| Rastgele Remzi | 10,585 | 76 | 18.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,297 | 13 | 7.7% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,788 | 71 | 32.4% | 0 | 1 |
| Cesur Cemal | 9,262 | 71 | 9.9% | 0 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 93 |
| Mantıklı Mehmet | 8,600 | 76 | 35.5% | 0 | 0 |
| Değerci Deniz | 10,985 | 113 | 16.8% | 0 | 1 |
| Stratejik Selin | 11,837 | 88 | 17.0% | 0 | 20 |
| Plase Pınar | 9,832 | 38 | 65.8% | 0 | 38 |
| Dengeli Derya | 9,380 | 76 | 26.3% | 0 | 38 |
| İkili İlhan | 8,792 | 63 | 14.3% | 0 | 13 |
| Sıralı Sibel | 10,790 | 76 | 17.1% | 0 | 0 |
| Üçlü Ümit | 9,595 | 52 | 15.4% | 0 | 24 |
| Çifte Çağla | 7,842 | 76 | 9.2% | 0 | 0 |
| Rastgele Remzi | 10,608 | 72 | 18.1% | 0 | 4 |
| Altılı Ayşe | 6,569 | 18 | 0.0% | 0 | 0 |
| Kuponcu Kemal | 7,577 | 17 | 5.9% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,258 | 55 | 36.4% | 0 | 1 |
| Cesur Cemal | 9,658 | 56 | 10.7% | 0 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 50 |
| Mantıklı Mehmet | 9,138 | 56 | 35.7% | 0 | 0 |
| Değerci Deniz | 11,848 | 41 | 26.8% | 0 | 0 |
| Stratejik Selin | 11,666 | 41 | 26.8% | 0 | 0 |
| Plase Pınar | 9,760 | 35 | 57.1% | 0 | 21 |
| Dengeli Derya | 9,915 | 22 | 36.4% | 0 | 19 |
| İkili İlhan | 9,595 | 44 | 13.6% | 0 | 12 |
| Sıralı Sibel | 9,168 | 56 | 10.7% | 0 | 0 |
| Üçlü Ümit | 9,285 | 32 | 12.5% | 0 | 24 |
| Çifte Çağla | 8,775 | 56 | 8.9% | 0 | 0 |
| Rastgele Remzi | 9,378 | 53 | 17.0% | 0 | 3 |
| Altılı Ayşe | 6,016 | 25 | 4.0% | 1 | 0 |
| Kuponcu Kemal | 5,951 | 26 | 3.8% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 6,835 | 218 | 29.4% | 0 | 0 |
| Cesur Cemal | 5,342 | 213 | 5.2% | 0 | 1 |
| Bitik Bilal | 23,190 | 84 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 5,862 | 218 | 27.1% | 0 | 0 |
| Değerci Deniz | 11,152 | 35 | 25.7% | 0 | 0 |
| Stratejik Selin | 10,477 | 35 | 25.7% | 0 | 0 |
| Plase Pınar | 9,352 | 145 | 48.3% | 0 | 73 |
| Dengeli Derya | 10,008 | 19 | 31.6% | 0 | 16 |
| İkili İlhan | 7,682 | 205 | 12.7% | 0 | 13 |
| Sıralı Sibel | 5,522 | 218 | 6.9% | 0 | 0 |
| Üçlü Ümit | 7,870 | 118 | 9.3% | 0 | 100 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 3,360 | 216 | 7.4% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 50 | 5 | 0 | 201.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 50 | 5 | 0 | 201.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 28 | 2 | 0 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 28 | 3 | 0 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 35 | 1 | 0 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 35 | 3 | 0 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 6 | 0 | 0 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 6 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 22 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 22 | 1 | 0 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 103 | 14 | 0 | 112.60 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 64 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 38 | 0 | 0 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 38 | 1 | 0 | 19.12 |
