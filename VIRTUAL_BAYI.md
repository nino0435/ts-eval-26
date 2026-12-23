# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,380 (84) | 8,380 (84) | 8,380 (84) | 8,412 (88) | 8,338 (95) | 8,808 (79) | 5,410 (309) |
| Cesur Cemal | 10,000 (84) | 10,000 (84) | 10,000 (84) | 9,800 (88) | 8,548 (94) | 8,942 (79) | 4,952 (245) |
| Bitik Bilal | 18,781 (116) | 18,781 (116) | 18,781 (116) | 18,937 (122) | 0 (10) | 0 (29) | 12,524 (120) |
| Mantıklı Mehmet | 8,302 (92) | 8,302 (92) | 8,388 (92) | 8,528 (100) | 8,180 (100) | 8,868 (80) | 4,645 (309) |
| Değerci Deniz | 11,362 (36) | 10,950 (39) | 10,172 (43) | 10,888 (49) | 11,720 (149) | 11,632 (54) | 10,988 (47) |
| Stratejik Selin | 10,953 (36) | 9,996 (39) | 9,082 (43) | 9,701 (48) | 14,433 (118) | 11,307 (54) | 9,993 (47) |
| Plase Pınar | 9,448 (50) | 9,438 (48) | 9,518 (50) | 9,352 (52) | 9,572 (53) | 9,532 (50) | 9,035 (204) |
| Dengeli Derya | 11,445 (23) | 10,792 (24) | 9,920 (29) | 10,042 (32) | 9,165 (99) | 10,150 (31) | 10,142 (30) |
| İkili İlhan | 9,390 (74) | 9,262 (74) | 9,295 (74) | 9,355 (82) | 8,845 (81) | 9,290 (64) | 6,645 (289) |
| Sıralı Sibel | 9,450 (92) | 9,612 (92) | 9,810 (92) | 9,480 (100) | 11,310 (100) | 8,715 (80) | 3,820 (309) |
| Üçlü Ümit | 10,436 (61) | 10,236 (65) | 9,750 (65) | 9,872 (72) | 9,283 (68) | 8,642 (47) | 9,326 (167) |
| Çifte Çağla | 7,928 (92) | 7,678 (92) | 7,862 (92) | 7,852 (100) | 7,615 (100) | 7,900 (80) | 10,000 (0) |
| Rastgele Remzi | 9,245 (92) | 9,245 (92) | 9,245 (92) | 9,920 (100) | 10,148 (96) | 8,918 (77) | -265 (305) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 13,333 (24) | 4,373 (37) | 10,000 (0) |
| Kuponcu Kemal | 7,797 (19) | 7,797 (19) | 7,797 (19) | 7,797 (19) | 6,469 (23) | 5,478 (38) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,380 | 84 | 39.3% | 0 | 0 |
| Cesur Cemal | 10,000 | 84 | 9.5% | 0 | 0 |
| Bitik Bilal | 18,781 | 116 | 37.1% | 0 | 0 |
| Mantıklı Mehmet | 8,302 | 92 | 40.2% | 0 | 0 |
| Değerci Deniz | 11,362 | 36 | 22.2% | 0 | 0 |
| Stratejik Selin | 10,953 | 36 | 22.2% | 0 | 0 |
| Plase Pınar | 9,448 | 50 | 62.0% | 0 | 42 |
| Dengeli Derya | 11,445 | 23 | 47.8% | 0 | 13 |
| İkili İlhan | 9,390 | 74 | 24.3% | 0 | 18 |
| Sıralı Sibel | 9,450 | 92 | 17.4% | 0 | 0 |
| Üçlü Ümit | 10,436 | 61 | 23.0% | 0 | 31 |
| Çifte Çağla | 7,928 | 92 | 12.0% | 0 | 0 |
| Rastgele Remzi | 9,245 | 92 | 16.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,797 | 19 | 10.5% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,380 | 84 | 39.3% | 0 | 0 |
| Cesur Cemal | 10,000 | 84 | 9.5% | 0 | 0 |
| Bitik Bilal | 18,781 | 116 | 37.1% | 0 | 0 |
| Mantıklı Mehmet | 8,302 | 92 | 40.2% | 0 | 0 |
| Değerci Deniz | 10,950 | 39 | 17.9% | 0 | 0 |
| Stratejik Selin | 9,996 | 39 | 17.9% | 0 | 0 |
| Plase Pınar | 9,438 | 48 | 60.4% | 0 | 44 |
| Dengeli Derya | 10,792 | 24 | 33.3% | 0 | 15 |
| İkili İlhan | 9,262 | 74 | 23.0% | 0 | 18 |
| Sıralı Sibel | 9,612 | 92 | 16.3% | 0 | 0 |
| Üçlü Ümit | 10,236 | 65 | 21.5% | 0 | 27 |
| Çifte Çağla | 7,678 | 92 | 10.9% | 0 | 0 |
| Rastgele Remzi | 9,245 | 92 | 16.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,797 | 19 | 10.5% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,380 | 84 | 39.3% | 0 | 0 |
| Cesur Cemal | 10,000 | 84 | 9.5% | 0 | 0 |
| Bitik Bilal | 18,781 | 116 | 37.1% | 0 | 0 |
| Mantıklı Mehmet | 8,388 | 92 | 41.3% | 0 | 0 |
| Değerci Deniz | 10,172 | 43 | 16.3% | 0 | 0 |
| Stratejik Selin | 9,082 | 43 | 16.3% | 0 | 0 |
| Plase Pınar | 9,518 | 50 | 64.0% | 0 | 42 |
| Dengeli Derya | 9,920 | 29 | 27.6% | 0 | 14 |
| İkili İlhan | 9,295 | 74 | 24.3% | 0 | 18 |
| Sıralı Sibel | 9,810 | 92 | 17.4% | 0 | 0 |
| Üçlü Ümit | 9,750 | 65 | 18.5% | 0 | 27 |
| Çifte Çağla | 7,862 | 92 | 12.0% | 0 | 0 |
| Rastgele Remzi | 9,245 | 92 | 16.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,797 | 19 | 10.5% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,412 | 88 | 40.9% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 18,937 | 122 | 37.7% | 0 | 0 |
| Mantıklı Mehmet | 8,528 | 100 | 44.0% | 0 | 0 |
| Değerci Deniz | 10,888 | 49 | 20.4% | 0 | 0 |
| Stratejik Selin | 9,701 | 48 | 20.8% | 0 | 0 |
| Plase Pınar | 9,352 | 52 | 61.5% | 0 | 48 |
| Dengeli Derya | 10,042 | 32 | 31.2% | 0 | 17 |
| İkili İlhan | 9,355 | 82 | 24.4% | 0 | 18 |
| Sıralı Sibel | 9,480 | 100 | 17.0% | 0 | 0 |
| Üçlü Ümit | 9,872 | 72 | 19.4% | 0 | 28 |
| Çifte Çağla | 7,852 | 100 | 13.0% | 0 | 0 |
| Rastgele Remzi | 9,920 | 100 | 17.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,797 | 19 | 10.5% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,338 | 95 | 33.7% | 4 | 1 |
| Cesur Cemal | 8,548 | 94 | 9.6% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 128 |
| Mantıklı Mehmet | 8,180 | 100 | 37.0% | 4 | 0 |
| Değerci Deniz | 11,720 | 149 | 16.8% | 6 | 1 |
| Stratejik Selin | 14,433 | 118 | 17.8% | 6 | 26 |
| Plase Pınar | 9,572 | 53 | 62.3% | 4 | 47 |
| Dengeli Derya | 9,165 | 99 | 26.3% | 6 | 51 |
| İkili İlhan | 8,845 | 81 | 17.3% | 4 | 19 |
| Sıralı Sibel | 11,310 | 100 | 18.0% | 4 | 0 |
| Üçlü Ümit | 9,283 | 68 | 14.7% | 4 | 32 |
| Çifte Çağla | 7,615 | 100 | 11.0% | 4 | 0 |
| Rastgele Remzi | 10,148 | 96 | 17.7% | 4 | 4 |
| Altılı Ayşe | 13,333 | 24 | 4.2% | 1 | 0 |
| Kuponcu Kemal | 6,469 | 23 | 4.3% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,808 | 79 | 36.7% | 4 | 1 |
| Cesur Cemal | 8,942 | 79 | 10.1% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 85 |
| Mantıklı Mehmet | 8,868 | 80 | 38.8% | 4 | 0 |
| Değerci Deniz | 11,632 | 54 | 22.2% | 3 | 0 |
| Stratejik Selin | 11,307 | 54 | 22.2% | 3 | 0 |
| Plase Pınar | 9,532 | 50 | 56.0% | 4 | 30 |
| Dengeli Derya | 10,150 | 31 | 38.7% | 3 | 23 |
| İkili İlhan | 9,290 | 64 | 15.6% | 4 | 16 |
| Sıralı Sibel | 8,715 | 80 | 11.2% | 4 | 0 |
| Üçlü Ümit | 8,642 | 47 | 10.6% | 4 | 33 |
| Çifte Çağla | 7,900 | 80 | 8.8% | 4 | 0 |
| Rastgele Remzi | 8,918 | 77 | 16.9% | 4 | 3 |
| Altılı Ayşe | 4,373 | 37 | 5.4% | 2 | 0 |
| Kuponcu Kemal | 5,478 | 38 | 7.9% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 5,410 | 309 | 30.4% | 0 | 0 |
| Cesur Cemal | 4,952 | 245 | 5.7% | 0 | 1 |
| Bitik Bilal | 12,524 | 120 | 34.2% | 0 | 0 |
| Mantıklı Mehmet | 4,645 | 309 | 28.5% | 0 | 0 |
| Değerci Deniz | 10,988 | 47 | 21.3% | 0 | 0 |
| Stratejik Selin | 9,993 | 47 | 21.3% | 0 | 0 |
| Plase Pınar | 9,035 | 204 | 48.5% | 0 | 105 |
| Dengeli Derya | 10,142 | 30 | 33.3% | 0 | 17 |
| İkili İlhan | 6,645 | 289 | 13.8% | 0 | 20 |
| Sıralı Sibel | 3,820 | 309 | 7.4% | 0 | 0 |
| Üçlü Ümit | 9,326 | 167 | 10.2% | 0 | 142 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -265 | 305 | 7.5% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 71 | 9 | 2 | 379.30 |
| 3'LÜ GANYAN | Kuponcu Kemal | 71 | 9 | 2 | 379.30 |
| 4'LÜ GANYAN | Altılı Ayşe | 40 | 3 | 1 | 394.18 |
| 4'LÜ GANYAN | Kuponcu Kemal | 40 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 48 | 2 | 1 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 48 | 4 | 1 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 13 | 1 | 1 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 13 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 31 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 31 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 142 | 18 | 8 | 151.60 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 85 | 0 | 6 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 52 | 0 | 3 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 52 | 2 | 3 | 39.74 |
