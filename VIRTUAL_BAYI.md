# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,015 (52) | 9,015 (52) | 9,015 (52) | 9,048 (56) | 9,172 (56) | 9,642 (40) | 8,532 (156) |
| Cesur Cemal | 9,980 (52) | 9,980 (52) | 9,980 (52) | 9,780 (56) | 9,515 (55) | 9,910 (40) | 6,490 (152) |
| Bitik Bilal | 13,024 (75) | 13,024 (75) | 13,024 (75) | 13,180 (81) | 0 (10) | 0 (29) | 17,940 (60) |
| Mantıklı Mehmet | 8,752 (52) | 8,752 (52) | 8,838 (52) | 8,985 (60) | 8,990 (60) | 9,465 (40) | 7,412 (156) |
| Değerci Deniz | 10,110 (16) | 10,258 (17) | 9,760 (23) | 10,320 (27) | 10,910 (89) | 11,942 (29) | 10,470 (24) |
| Stratejik Selin | 9,946 (16) | 9,861 (17) | 9,355 (23) | 9,863 (26) | 14,218 (69) | 12,104 (29) | 10,193 (24) |
| Plase Pınar | 9,875 (28) | 9,868 (27) | 9,948 (29) | 9,848 (32) | 9,835 (29) | 10,042 (25) | 9,428 (101) |
| Dengeli Derya | 10,368 (7) | 10,080 (8) | 9,762 (14) | 9,762 (14) | 9,188 (55) | 9,792 (15) | 9,862 (12) |
| İkili İlhan | 9,232 (40) | 9,222 (40) | 9,405 (40) | 9,465 (48) | 9,385 (49) | 10,295 (30) | 7,612 (145) |
| Sıralı Sibel | 9,048 (52) | 8,850 (52) | 9,048 (52) | 8,952 (60) | 11,278 (60) | 8,982 (40) | 6,222 (156) |
| Üçlü Ümit | 10,722 (37) | 10,722 (37) | 10,236 (37) | 10,415 (45) | 9,642 (39) | 9,835 (21) | 8,743 (81) |
| Çifte Çağla | 8,882 (52) | 8,632 (52) | 8,818 (52) | 8,808 (60) | 8,642 (60) | 9,575 (40) | 10,000 (0) |
| Rastgele Remzi | 10,175 (52) | 10,175 (52) | 10,175 (52) | 10,850 (60) | 10,872 (56) | 9,642 (37) | 4,595 (154) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 7,349 (14) | 7,511 (17) | 10,000 (0) |
| Kuponcu Kemal | 9,044 (9) | 9,044 (9) | 9,044 (9) | 9,044 (9) | 8,324 (13) | 7,413 (18) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,015 | 52 | 40.4% | 0 | 0 |
| Cesur Cemal | 9,980 | 52 | 9.6% | 0 | 0 |
| Bitik Bilal | 13,024 | 75 | 41.3% | 0 | 0 |
| Mantıklı Mehmet | 8,752 | 52 | 34.6% | 0 | 0 |
| Değerci Deniz | 10,110 | 16 | 18.8% | 0 | 0 |
| Stratejik Selin | 9,946 | 16 | 18.8% | 0 | 0 |
| Plase Pınar | 9,875 | 28 | 71.4% | 0 | 24 |
| Dengeli Derya | 10,368 | 7 | 42.9% | 0 | 9 |
| İkili İlhan | 9,232 | 40 | 17.5% | 0 | 12 |
| Sıralı Sibel | 9,048 | 52 | 13.5% | 0 | 0 |
| Üçlü Ümit | 10,722 | 37 | 27.0% | 0 | 15 |
| Çifte Çağla | 8,882 | 52 | 11.5% | 0 | 0 |
| Rastgele Remzi | 10,175 | 52 | 17.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 9,044 | 9 | 11.1% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,015 | 52 | 40.4% | 0 | 0 |
| Cesur Cemal | 9,980 | 52 | 9.6% | 0 | 0 |
| Bitik Bilal | 13,024 | 75 | 41.3% | 0 | 0 |
| Mantıklı Mehmet | 8,752 | 52 | 34.6% | 0 | 0 |
| Değerci Deniz | 10,258 | 17 | 17.6% | 0 | 0 |
| Stratejik Selin | 9,861 | 17 | 17.6% | 0 | 0 |
| Plase Pınar | 9,868 | 27 | 70.4% | 0 | 25 |
| Dengeli Derya | 10,080 | 8 | 25.0% | 0 | 9 |
| İkili İlhan | 9,222 | 40 | 17.5% | 0 | 12 |
| Sıralı Sibel | 8,850 | 52 | 11.5% | 0 | 0 |
| Üçlü Ümit | 10,722 | 37 | 27.0% | 0 | 15 |
| Çifte Çağla | 8,632 | 52 | 9.6% | 0 | 0 |
| Rastgele Remzi | 10,175 | 52 | 17.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 9,044 | 9 | 11.1% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,015 | 52 | 40.4% | 0 | 0 |
| Cesur Cemal | 9,980 | 52 | 9.6% | 0 | 0 |
| Bitik Bilal | 13,024 | 75 | 41.3% | 0 | 0 |
| Mantıklı Mehmet | 8,838 | 52 | 36.5% | 0 | 0 |
| Değerci Deniz | 9,760 | 23 | 13.0% | 0 | 0 |
| Stratejik Selin | 9,355 | 23 | 13.0% | 0 | 0 |
| Plase Pınar | 9,948 | 29 | 75.9% | 0 | 23 |
| Dengeli Derya | 9,762 | 14 | 14.3% | 0 | 9 |
| İkili İlhan | 9,405 | 40 | 20.0% | 0 | 12 |
| Sıralı Sibel | 9,048 | 52 | 13.5% | 0 | 0 |
| Üçlü Ümit | 10,236 | 37 | 21.6% | 0 | 15 |
| Çifte Çağla | 8,818 | 52 | 11.5% | 0 | 0 |
| Rastgele Remzi | 10,175 | 52 | 17.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 9,044 | 9 | 11.1% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,048 | 56 | 42.9% | 0 | 0 |
| Cesur Cemal | 9,780 | 56 | 8.9% | 0 | 0 |
| Bitik Bilal | 13,180 | 81 | 42.0% | 0 | 0 |
| Mantıklı Mehmet | 8,985 | 60 | 41.7% | 0 | 0 |
| Değerci Deniz | 10,320 | 27 | 18.5% | 0 | 0 |
| Stratejik Selin | 9,863 | 26 | 19.2% | 0 | 0 |
| Plase Pınar | 9,848 | 32 | 71.9% | 0 | 28 |
| Dengeli Derya | 9,762 | 14 | 14.3% | 0 | 13 |
| İkili İlhan | 9,465 | 48 | 20.8% | 0 | 12 |
| Sıralı Sibel | 8,952 | 60 | 13.3% | 0 | 0 |
| Üçlü Ümit | 10,415 | 45 | 24.4% | 0 | 15 |
| Çifte Çağla | 8,808 | 60 | 13.3% | 0 | 0 |
| Rastgele Remzi | 10,850 | 60 | 18.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 9,044 | 9 | 11.1% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,172 | 56 | 35.7% | 4 | 0 |
| Cesur Cemal | 9,515 | 55 | 9.1% | 4 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 70 |
| Mantıklı Mehmet | 8,990 | 60 | 38.3% | 4 | 0 |
| Değerci Deniz | 10,910 | 89 | 16.9% | 6 | 1 |
| Stratejik Selin | 14,218 | 69 | 18.8% | 6 | 15 |
| Plase Pınar | 9,835 | 29 | 69.0% | 4 | 31 |
| Dengeli Derya | 9,188 | 55 | 21.8% | 6 | 35 |
| İkili İlhan | 9,385 | 49 | 16.3% | 4 | 11 |
| Sıralı Sibel | 11,278 | 60 | 20.0% | 4 | 0 |
| Üçlü Ümit | 9,642 | 39 | 17.9% | 4 | 21 |
| Çifte Çağla | 8,642 | 60 | 11.7% | 4 | 0 |
| Rastgele Remzi | 10,872 | 56 | 17.9% | 4 | 4 |
| Altılı Ayşe | 7,349 | 14 | 0.0% | 1 | 0 |
| Kuponcu Kemal | 8,324 | 13 | 7.7% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,642 | 40 | 42.5% | 4 | 0 |
| Cesur Cemal | 9,910 | 40 | 10.0% | 4 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 27 |
| Mantıklı Mehmet | 9,465 | 40 | 40.0% | 4 | 0 |
| Değerci Deniz | 11,942 | 29 | 31.0% | 2 | 0 |
| Stratejik Selin | 12,104 | 29 | 31.0% | 2 | 0 |
| Plase Pınar | 10,042 | 25 | 72.0% | 4 | 15 |
| Dengeli Derya | 9,792 | 15 | 33.3% | 2 | 14 |
| İkili İlhan | 10,295 | 30 | 20.0% | 4 | 10 |
| Sıralı Sibel | 8,982 | 40 | 10.0% | 4 | 0 |
| Üçlü Ümit | 9,835 | 21 | 19.0% | 4 | 19 |
| Çifte Çağla | 9,575 | 40 | 12.5% | 4 | 0 |
| Rastgele Remzi | 9,642 | 37 | 16.2% | 4 | 3 |
| Altılı Ayşe | 7,511 | 17 | 5.9% | 2 | 0 |
| Kuponcu Kemal | 7,413 | 18 | 5.6% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,532 | 156 | 32.7% | 0 | 0 |
| Cesur Cemal | 6,490 | 152 | 5.3% | 0 | 1 |
| Bitik Bilal | 17,940 | 60 | 38.3% | 0 | 0 |
| Mantıklı Mehmet | 7,412 | 156 | 28.8% | 0 | 0 |
| Değerci Deniz | 10,470 | 24 | 20.8% | 0 | 0 |
| Stratejik Selin | 10,193 | 24 | 20.8% | 0 | 0 |
| Plase Pınar | 9,428 | 101 | 51.5% | 0 | 55 |
| Dengeli Derya | 9,862 | 12 | 16.7% | 0 | 12 |
| İkili İlhan | 7,612 | 145 | 11.7% | 0 | 11 |
| Sıralı Sibel | 6,222 | 156 | 6.4% | 0 | 0 |
| Üçlü Ümit | 8,743 | 81 | 11.1% | 0 | 75 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 4,595 | 154 | 7.1% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 36 | 5 | 2 | 201.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 36 | 5 | 2 | 201.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 20 | 2 | 1 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 20 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 24 | 1 | 1 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 24 | 3 | 1 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 5 | 0 | 1 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 5 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 16 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 16 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 69 | 9 | 9 | 73.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 45 | 0 | 6 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 29 | 0 | 2 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 29 | 1 | 2 | 19.12 |
