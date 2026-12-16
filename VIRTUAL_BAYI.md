# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,552 (64) | 8,552 (64) | 8,552 (64) | 8,585 (68) | 8,988 (67) | 9,458 (51) | 7,510 (200) |
| Cesur Cemal | 9,925 (64) | 9,925 (64) | 9,925 (64) | 9,725 (68) | 9,462 (67) | 9,858 (52) | 5,650 (195) |
| Bitik Bilal | 12,194 (92) | 12,194 (92) | 12,194 (92) | 12,350 (98) | 0 (10) | 0 (29) | 17,140 (78) |
| Mantıklı Mehmet | 8,665 (64) | 8,665 (64) | 8,750 (64) | 8,890 (72) | 8,800 (72) | 9,338 (52) | 6,522 (200) |
| Değerci Deniz | 10,592 (22) | 10,690 (24) | 10,292 (28) | 10,802 (33) | 11,285 (107) | 11,742 (38) | 10,952 (30) |
| Stratejik Selin | 10,285 (22) | 9,908 (24) | 9,464 (28) | 9,968 (32) | 12,866 (83) | 11,752 (38) | 10,301 (30) |
| Plase Pınar | 9,755 (34) | 9,748 (33) | 9,828 (35) | 9,662 (37) | 9,668 (36) | 9,818 (32) | 9,390 (132) |
| Dengeli Derya | 10,318 (11) | 9,980 (13) | 9,762 (17) | 9,828 (18) | 9,332 (71) | 9,608 (20) | 9,928 (16) |
| İkili İlhan | 9,185 (50) | 9,175 (50) | 9,358 (50) | 9,418 (58) | 8,992 (59) | 9,795 (40) | 7,418 (187) |
| Sıralı Sibel | 9,612 (64) | 9,415 (64) | 9,612 (64) | 9,518 (72) | 10,990 (72) | 9,368 (52) | 6,422 (200) |
| Üçlü Ümit | 10,641 (45) | 10,591 (46) | 10,105 (46) | 10,284 (54) | 9,795 (48) | 9,435 (29) | 8,420 (107) |
| Çifte Çağla | 8,875 (64) | 8,625 (64) | 8,810 (64) | 8,800 (72) | 8,042 (72) | 8,975 (52) | 10,000 (0) |
| Rastgele Remzi | 10,110 (64) | 10,110 (64) | 10,110 (64) | 10,785 (72) | 10,808 (68) | 9,578 (49) | 3,742 (198) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 6,749 (17) | 6,383 (23) | 10,000 (0) |
| Kuponcu Kemal | 8,484 (12) | 8,484 (12) | 8,484 (12) | 8,484 (12) | 7,764 (16) | 6,326 (24) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,552 | 64 | 35.9% | 0 | 0 |
| Cesur Cemal | 9,925 | 64 | 9.4% | 0 | 0 |
| Bitik Bilal | 12,194 | 92 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 8,665 | 64 | 35.9% | 0 | 0 |
| Değerci Deniz | 10,592 | 22 | 22.7% | 0 | 0 |
| Stratejik Selin | 10,285 | 22 | 22.7% | 0 | 0 |
| Plase Pınar | 9,755 | 34 | 64.7% | 0 | 30 |
| Dengeli Derya | 10,318 | 11 | 36.4% | 0 | 11 |
| İkili İlhan | 9,185 | 50 | 18.0% | 0 | 14 |
| Sıralı Sibel | 9,612 | 64 | 15.6% | 0 | 0 |
| Üçlü Ümit | 10,641 | 45 | 24.4% | 0 | 19 |
| Çifte Çağla | 8,875 | 64 | 12.5% | 0 | 0 |
| Rastgele Remzi | 10,110 | 64 | 18.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,484 | 12 | 8.3% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,552 | 64 | 35.9% | 0 | 0 |
| Cesur Cemal | 9,925 | 64 | 9.4% | 0 | 0 |
| Bitik Bilal | 12,194 | 92 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 8,665 | 64 | 35.9% | 0 | 0 |
| Değerci Deniz | 10,690 | 24 | 20.8% | 0 | 0 |
| Stratejik Selin | 9,908 | 24 | 20.8% | 0 | 0 |
| Plase Pınar | 9,748 | 33 | 63.6% | 0 | 31 |
| Dengeli Derya | 9,980 | 13 | 23.1% | 0 | 11 |
| İkili İlhan | 9,175 | 50 | 18.0% | 0 | 14 |
| Sıralı Sibel | 9,415 | 64 | 14.1% | 0 | 0 |
| Üçlü Ümit | 10,591 | 46 | 23.9% | 0 | 18 |
| Çifte Çağla | 8,625 | 64 | 10.9% | 0 | 0 |
| Rastgele Remzi | 10,110 | 64 | 18.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,484 | 12 | 8.3% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,552 | 64 | 35.9% | 0 | 0 |
| Cesur Cemal | 9,925 | 64 | 9.4% | 0 | 0 |
| Bitik Bilal | 12,194 | 92 | 38.0% | 0 | 0 |
| Mantıklı Mehmet | 8,750 | 64 | 37.5% | 0 | 0 |
| Değerci Deniz | 10,292 | 28 | 17.9% | 0 | 0 |
| Stratejik Selin | 9,464 | 28 | 17.9% | 0 | 0 |
| Plase Pınar | 9,828 | 35 | 68.6% | 0 | 29 |
| Dengeli Derya | 9,762 | 17 | 17.6% | 0 | 11 |
| İkili İlhan | 9,358 | 50 | 20.0% | 0 | 14 |
| Sıralı Sibel | 9,612 | 64 | 15.6% | 0 | 0 |
| Üçlü Ümit | 10,105 | 46 | 19.6% | 0 | 18 |
| Çifte Çağla | 8,810 | 64 | 12.5% | 0 | 0 |
| Rastgele Remzi | 10,110 | 64 | 18.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,484 | 12 | 8.3% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,585 | 68 | 38.2% | 0 | 0 |
| Cesur Cemal | 9,725 | 68 | 8.8% | 0 | 0 |
| Bitik Bilal | 12,350 | 98 | 38.8% | 0 | 0 |
| Mantıklı Mehmet | 8,890 | 72 | 41.7% | 0 | 0 |
| Değerci Deniz | 10,802 | 33 | 21.2% | 0 | 0 |
| Stratejik Selin | 9,968 | 32 | 21.9% | 0 | 0 |
| Plase Pınar | 9,662 | 37 | 64.9% | 0 | 35 |
| Dengeli Derya | 9,828 | 18 | 22.2% | 0 | 15 |
| İkili İlhan | 9,418 | 58 | 20.7% | 0 | 14 |
| Sıralı Sibel | 9,518 | 72 | 15.3% | 0 | 0 |
| Üçlü Ümit | 10,284 | 54 | 22.2% | 0 | 18 |
| Çifte Çağla | 8,800 | 72 | 13.9% | 0 | 0 |
| Rastgele Remzi | 10,785 | 72 | 19.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,484 | 12 | 8.3% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,988 | 67 | 34.3% | 4 | 1 |
| Cesur Cemal | 9,462 | 67 | 10.4% | 4 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 87 |
| Mantıklı Mehmet | 8,800 | 72 | 37.5% | 4 | 0 |
| Değerci Deniz | 11,285 | 107 | 17.8% | 6 | 1 |
| Stratejik Selin | 12,866 | 83 | 18.1% | 6 | 19 |
| Plase Pınar | 9,668 | 36 | 63.9% | 4 | 36 |
| Dengeli Derya | 9,332 | 71 | 25.4% | 6 | 37 |
| İkili İlhan | 8,992 | 59 | 15.3% | 4 | 13 |
| Sıralı Sibel | 10,990 | 72 | 18.1% | 4 | 0 |
| Üçlü Ümit | 9,795 | 48 | 16.7% | 4 | 24 |
| Çifte Çağla | 8,042 | 72 | 9.7% | 4 | 0 |
| Rastgele Remzi | 10,808 | 68 | 19.1% | 4 | 4 |
| Altılı Ayşe | 6,749 | 17 | 0.0% | 1 | 0 |
| Kuponcu Kemal | 7,764 | 16 | 6.2% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,458 | 51 | 39.2% | 4 | 1 |
| Cesur Cemal | 9,858 | 52 | 11.5% | 4 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 44 |
| Mantıklı Mehmet | 9,338 | 52 | 38.5% | 4 | 0 |
| Değerci Deniz | 11,742 | 38 | 26.3% | 3 | 0 |
| Stratejik Selin | 11,752 | 38 | 26.3% | 3 | 0 |
| Plase Pınar | 9,818 | 32 | 59.4% | 4 | 20 |
| Dengeli Derya | 9,608 | 20 | 30.0% | 3 | 18 |
| İkili İlhan | 9,795 | 40 | 15.0% | 4 | 12 |
| Sıralı Sibel | 9,368 | 52 | 11.5% | 4 | 0 |
| Üçlü Ümit | 9,435 | 29 | 13.8% | 4 | 23 |
| Çifte Çağla | 8,975 | 52 | 9.6% | 4 | 0 |
| Rastgele Remzi | 9,578 | 49 | 18.4% | 4 | 3 |
| Altılı Ayşe | 6,383 | 23 | 4.3% | 2 | 0 |
| Kuponcu Kemal | 6,326 | 24 | 4.2% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,510 | 200 | 31.0% | 0 | 0 |
| Cesur Cemal | 5,650 | 195 | 5.1% | 0 | 1 |
| Bitik Bilal | 17,140 | 78 | 34.6% | 0 | 0 |
| Mantıklı Mehmet | 6,522 | 200 | 28.5% | 0 | 0 |
| Değerci Deniz | 10,952 | 30 | 23.3% | 0 | 0 |
| Stratejik Selin | 10,301 | 30 | 23.3% | 0 | 0 |
| Plase Pınar | 9,390 | 132 | 47.7% | 0 | 68 |
| Dengeli Derya | 9,928 | 16 | 25.0% | 0 | 14 |
| İkili İlhan | 7,418 | 187 | 12.3% | 0 | 13 |
| Sıralı Sibel | 6,422 | 200 | 7.5% | 0 | 0 |
| Üçlü Ümit | 8,420 | 107 | 10.3% | 0 | 93 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 3,742 | 198 | 7.6% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 46 | 5 | 2 | 201.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 46 | 5 | 2 | 201.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 26 | 2 | 1 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 26 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 31 | 1 | 2 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 31 | 3 | 2 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 6 | 0 | 1 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 6 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 20 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 20 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 92 | 12 | 11 | 88.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 58 | 0 | 8 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 35 | 0 | 3 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 35 | 1 | 3 | 19.12 |
