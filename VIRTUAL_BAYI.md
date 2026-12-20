# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,345 (76) | 8,345 (76) | 8,345 (76) | 8,378 (80) | 8,652 (83) | 9,122 (67) | 6,698 (263) |
| Cesur Cemal | 10,400 (76) | 10,400 (76) | 10,400 (76) | 10,200 (80) | 9,068 (82) | 9,462 (67) | 4,442 (231) |
| Bitik Bilal | 17,929 (104) | 17,929 (104) | 17,929 (104) | 18,085 (110) | 0 (10) | 0 (29) | 23,478 (102) |
| Mantıklı Mehmet | 8,635 (80) | 8,635 (80) | 8,720 (80) | 8,860 (88) | 8,512 (88) | 9,090 (68) | 5,498 (263) |
| Değerci Deniz | 10,818 (29) | 10,865 (32) | 10,088 (36) | 10,852 (41) | 11,565 (131) | 11,598 (46) | 10,952 (39) |
| Stratejik Selin | 10,105 (29) | 9,708 (32) | 9,285 (36) | 9,985 (40) | 15,155 (103) | 11,346 (46) | 10,284 (39) |
| Plase Pınar | 9,670 (40) | 9,662 (39) | 9,742 (41) | 9,578 (43) | 9,720 (44) | 9,788 (40) | 9,278 (173) |
| Dengeli Derya | 11,075 (17) | 10,608 (18) | 10,065 (23) | 10,238 (25) | 9,605 (87) | 10,245 (26) | 10,338 (23) |
| İkili İlhan | 9,700 (64) | 9,572 (64) | 9,605 (64) | 9,665 (72) | 8,672 (72) | 9,735 (54) | 7,822 (247) |
| Sıralı Sibel | 9,948 (80) | 10,110 (80) | 10,308 (80) | 9,978 (88) | 10,740 (88) | 9,315 (68) | 6,018 (263) |
| Üçlü Ümit | 10,436 (54) | 10,386 (55) | 9,850 (56) | 9,972 (63) | 9,333 (60) | 9,042 (39) | 7,963 (144) |
| Çifte Çağla | 8,375 (80) | 8,125 (80) | 8,310 (80) | 8,300 (88) | 7,542 (88) | 8,348 (68) | 10,000 (0) |
| Rastgele Remzi | 9,675 (80) | 9,675 (80) | 9,675 (80) | 10,350 (88) | 10,578 (84) | 9,348 (65) | 1,695 (259) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 13,880 (21) | 4,939 (31) | 10,000 (0) |
| Kuponcu Kemal | 8,337 (16) | 8,337 (16) | 8,337 (16) | 8,337 (16) | 7,029 (20) | 6,088 (32) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,345 | 76 | 36.8% | 0 | 0 |
| Cesur Cemal | 10,400 | 76 | 10.5% | 0 | 0 |
| Bitik Bilal | 17,929 | 104 | 36.5% | 0 | 0 |
| Mantıklı Mehmet | 8,635 | 80 | 41.2% | 0 | 0 |
| Değerci Deniz | 10,818 | 29 | 20.7% | 0 | 0 |
| Stratejik Selin | 10,105 | 29 | 20.7% | 0 | 0 |
| Plase Pınar | 9,670 | 40 | 65.0% | 0 | 40 |
| Dengeli Derya | 11,075 | 17 | 47.1% | 0 | 12 |
| İkili İlhan | 9,700 | 64 | 25.0% | 0 | 16 |
| Sıralı Sibel | 9,948 | 80 | 18.8% | 0 | 0 |
| Üçlü Ümit | 10,436 | 54 | 24.1% | 0 | 26 |
| Çifte Çağla | 8,375 | 80 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,675 | 80 | 17.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,337 | 16 | 12.5% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,345 | 76 | 36.8% | 0 | 0 |
| Cesur Cemal | 10,400 | 76 | 10.5% | 0 | 0 |
| Bitik Bilal | 17,929 | 104 | 36.5% | 0 | 0 |
| Mantıklı Mehmet | 8,635 | 80 | 41.2% | 0 | 0 |
| Değerci Deniz | 10,865 | 32 | 18.8% | 0 | 0 |
| Stratejik Selin | 9,708 | 32 | 18.8% | 0 | 0 |
| Plase Pınar | 9,662 | 39 | 64.1% | 0 | 41 |
| Dengeli Derya | 10,608 | 18 | 33.3% | 0 | 14 |
| İkili İlhan | 9,572 | 64 | 23.4% | 0 | 16 |
| Sıralı Sibel | 10,110 | 80 | 17.5% | 0 | 0 |
| Üçlü Ümit | 10,386 | 55 | 23.6% | 0 | 25 |
| Çifte Çağla | 8,125 | 80 | 11.2% | 0 | 0 |
| Rastgele Remzi | 9,675 | 80 | 17.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,337 | 16 | 12.5% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,345 | 76 | 36.8% | 0 | 0 |
| Cesur Cemal | 10,400 | 76 | 10.5% | 0 | 0 |
| Bitik Bilal | 17,929 | 104 | 36.5% | 0 | 0 |
| Mantıklı Mehmet | 8,720 | 80 | 42.5% | 0 | 0 |
| Değerci Deniz | 10,088 | 36 | 16.7% | 0 | 0 |
| Stratejik Selin | 9,285 | 36 | 16.7% | 0 | 0 |
| Plase Pınar | 9,742 | 41 | 68.3% | 0 | 39 |
| Dengeli Derya | 10,065 | 23 | 30.4% | 0 | 13 |
| İkili İlhan | 9,605 | 64 | 25.0% | 0 | 16 |
| Sıralı Sibel | 10,308 | 80 | 18.8% | 0 | 0 |
| Üçlü Ümit | 9,850 | 56 | 19.6% | 0 | 24 |
| Çifte Çağla | 8,310 | 80 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,675 | 80 | 17.5% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,337 | 16 | 12.5% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,378 | 80 | 38.8% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,085 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,860 | 88 | 45.5% | 0 | 0 |
| Değerci Deniz | 10,852 | 41 | 22.0% | 0 | 0 |
| Stratejik Selin | 9,985 | 40 | 22.5% | 0 | 0 |
| Plase Pınar | 9,578 | 43 | 65.1% | 0 | 45 |
| Dengeli Derya | 10,238 | 25 | 36.0% | 0 | 16 |
| İkili İlhan | 9,665 | 72 | 25.0% | 0 | 16 |
| Sıralı Sibel | 9,978 | 88 | 18.2% | 0 | 0 |
| Üçlü Ümit | 9,972 | 63 | 20.6% | 0 | 25 |
| Çifte Çağla | 8,300 | 88 | 13.6% | 0 | 0 |
| Rastgele Remzi | 10,350 | 88 | 18.2% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,337 | 16 | 12.5% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,652 | 83 | 34.9% | 4 | 1 |
| Cesur Cemal | 9,068 | 82 | 9.8% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 111 |
| Mantıklı Mehmet | 8,512 | 88 | 37.5% | 4 | 0 |
| Değerci Deniz | 11,565 | 131 | 17.6% | 6 | 1 |
| Stratejik Selin | 15,155 | 103 | 18.4% | 6 | 23 |
| Plase Pınar | 9,720 | 44 | 63.6% | 4 | 44 |
| Dengeli Derya | 9,605 | 87 | 27.6% | 6 | 45 |
| İkili İlhan | 8,672 | 72 | 16.7% | 4 | 16 |
| Sıralı Sibel | 10,740 | 88 | 18.2% | 4 | 0 |
| Üçlü Ümit | 9,333 | 60 | 15.0% | 4 | 28 |
| Çifte Çağla | 7,542 | 88 | 10.2% | 4 | 0 |
| Rastgele Remzi | 10,578 | 84 | 19.0% | 4 | 4 |
| Altılı Ayşe | 13,880 | 21 | 4.8% | 1 | 0 |
| Kuponcu Kemal | 7,029 | 20 | 5.0% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,122 | 67 | 38.8% | 4 | 1 |
| Cesur Cemal | 9,462 | 67 | 10.4% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 68 |
| Mantıklı Mehmet | 9,090 | 68 | 39.7% | 4 | 0 |
| Değerci Deniz | 11,598 | 46 | 23.9% | 3 | 0 |
| Stratejik Selin | 11,346 | 46 | 23.9% | 3 | 0 |
| Plase Pınar | 9,788 | 40 | 60.0% | 4 | 28 |
| Dengeli Derya | 10,245 | 26 | 42.3% | 3 | 20 |
| İkili İlhan | 9,735 | 54 | 16.7% | 4 | 14 |
| Sıralı Sibel | 9,315 | 68 | 13.2% | 4 | 0 |
| Üçlü Ümit | 9,042 | 39 | 12.8% | 4 | 29 |
| Çifte Çağla | 8,348 | 68 | 8.8% | 4 | 0 |
| Rastgele Remzi | 9,348 | 65 | 18.5% | 4 | 3 |
| Altılı Ayşe | 4,939 | 31 | 3.2% | 2 | 0 |
| Kuponcu Kemal | 6,088 | 32 | 6.2% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 6,698 | 263 | 31.9% | 0 | 0 |
| Cesur Cemal | 4,442 | 231 | 4.8% | 0 | 1 |
| Bitik Bilal | 23,478 | 102 | 35.3% | 0 | 0 |
| Mantıklı Mehmet | 5,498 | 263 | 29.3% | 0 | 0 |
| Değerci Deniz | 10,952 | 39 | 23.1% | 0 | 0 |
| Stratejik Selin | 10,284 | 39 | 23.1% | 0 | 0 |
| Plase Pınar | 9,278 | 173 | 48.6% | 0 | 90 |
| Dengeli Derya | 10,338 | 23 | 39.1% | 0 | 16 |
| İkili İlhan | 7,822 | 247 | 14.6% | 0 | 16 |
| Sıralı Sibel | 6,018 | 263 | 8.4% | 0 | 0 |
| Üçlü Ümit | 7,963 | 144 | 10.4% | 0 | 119 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 1,695 | 259 | 7.3% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 60 | 8 | 2 | 344.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 60 | 8 | 2 | 344.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 34 | 2 | 1 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 34 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 42 | 1 | 1 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 42 | 3 | 1 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 9 | 0 | 1 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 9 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 26 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 26 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 121 | 16 | 5 | 124.30 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 75 | 0 | 3 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 44 | 0 | 2 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 44 | 1 | 2 | 19.12 |
