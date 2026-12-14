# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,682 (60) | 8,682 (60) | 8,682 (60) | 8,715 (64) | 9,005 (64) | 9,475 (48) | 7,690 (186) |
| Cesur Cemal | 9,580 (60) | 9,580 (60) | 9,580 (60) | 9,380 (64) | 9,548 (63) | 9,942 (48) | 5,818 (181) |
| Bitik Bilal | 13,514 (86) | 13,514 (86) | 13,514 (86) | 13,670 (92) | 0 (10) | 0 (29) | 18,230 (72) |
| Mantıklı Mehmet | 8,515 (60) | 8,515 (60) | 8,600 (60) | 8,748 (68) | 8,658 (68) | 9,298 (48) | 6,570 (186) |
| Değerci Deniz | 10,160 (20) | 10,258 (22) | 9,810 (27) | 10,370 (31) | 11,345 (101) | 11,792 (37) | 10,520 (28) |
| Stratejik Selin | 10,088 (20) | 9,752 (22) | 9,272 (27) | 9,739 (30) | 13,278 (78) | 11,787 (37) | 10,065 (28) |
| Plase Pınar | 9,675 (32) | 9,668 (31) | 9,748 (33) | 9,648 (36) | 9,652 (35) | 9,868 (31) | 9,602 (122) |
| Dengeli Derya | 10,268 (9) | 9,930 (11) | 9,662 (16) | 9,662 (16) | 9,202 (66) | 9,608 (20) | 9,762 (14) |
| İkili İlhan | 8,990 (47) | 8,980 (47) | 9,162 (47) | 9,222 (55) | 9,142 (56) | 9,945 (37) | 7,380 (174) |
| Sıralı Sibel | 8,835 (60) | 8,638 (60) | 8,835 (60) | 8,740 (68) | 10,878 (68) | 9,255 (48) | 5,582 (186) |
| Üçlü Ümit | 10,422 (43) | 10,422 (43) | 9,936 (43) | 10,115 (51) | 9,945 (45) | 9,535 (27) | 8,552 (98) |
| Çifte Çağla | 8,798 (60) | 8,548 (60) | 8,732 (60) | 8,722 (68) | 8,242 (68) | 9,175 (48) | 10,000 (0) |
| Rastgele Remzi | 10,240 (60) | 10,240 (60) | 10,240 (60) | 10,915 (68) | 10,938 (64) | 9,708 (45) | 4,442 (184) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 6,949 (16) | 6,743 (21) | 10,000 (0) |
| Kuponcu Kemal | 8,664 (11) | 8,664 (11) | 8,664 (11) | 8,664 (11) | 7,944 (15) | 6,686 (22) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,682 | 60 | 36.7% | 0 | 0 |
| Cesur Cemal | 9,580 | 60 | 8.3% | 0 | 0 |
| Bitik Bilal | 13,514 | 86 | 39.5% | 0 | 0 |
| Mantıklı Mehmet | 8,515 | 60 | 33.3% | 0 | 0 |
| Değerci Deniz | 10,160 | 20 | 20.0% | 0 | 0 |
| Stratejik Selin | 10,088 | 20 | 20.0% | 0 | 0 |
| Plase Pınar | 9,675 | 32 | 62.5% | 0 | 28 |
| Dengeli Derya | 10,268 | 9 | 33.3% | 0 | 11 |
| İkili İlhan | 8,990 | 47 | 17.0% | 0 | 13 |
| Sıralı Sibel | 8,835 | 60 | 13.3% | 0 | 0 |
| Üçlü Ümit | 10,422 | 43 | 23.3% | 0 | 17 |
| Çifte Çağla | 8,798 | 60 | 11.7% | 0 | 0 |
| Rastgele Remzi | 10,240 | 60 | 18.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,664 | 11 | 9.1% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,682 | 60 | 36.7% | 0 | 0 |
| Cesur Cemal | 9,580 | 60 | 8.3% | 0 | 0 |
| Bitik Bilal | 13,514 | 86 | 39.5% | 0 | 0 |
| Mantıklı Mehmet | 8,515 | 60 | 33.3% | 0 | 0 |
| Değerci Deniz | 10,258 | 22 | 18.2% | 0 | 0 |
| Stratejik Selin | 9,752 | 22 | 18.2% | 0 | 0 |
| Plase Pınar | 9,668 | 31 | 61.3% | 0 | 29 |
| Dengeli Derya | 9,930 | 11 | 18.2% | 0 | 11 |
| İkili İlhan | 8,980 | 47 | 17.0% | 0 | 13 |
| Sıralı Sibel | 8,638 | 60 | 11.7% | 0 | 0 |
| Üçlü Ümit | 10,422 | 43 | 23.3% | 0 | 17 |
| Çifte Çağla | 8,548 | 60 | 10.0% | 0 | 0 |
| Rastgele Remzi | 10,240 | 60 | 18.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,664 | 11 | 9.1% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,682 | 60 | 36.7% | 0 | 0 |
| Cesur Cemal | 9,580 | 60 | 8.3% | 0 | 0 |
| Bitik Bilal | 13,514 | 86 | 39.5% | 0 | 0 |
| Mantıklı Mehmet | 8,600 | 60 | 35.0% | 0 | 0 |
| Değerci Deniz | 9,810 | 27 | 14.8% | 0 | 0 |
| Stratejik Selin | 9,272 | 27 | 14.8% | 0 | 0 |
| Plase Pınar | 9,748 | 33 | 66.7% | 0 | 27 |
| Dengeli Derya | 9,662 | 16 | 12.5% | 0 | 11 |
| İkili İlhan | 9,162 | 47 | 19.1% | 0 | 13 |
| Sıralı Sibel | 8,835 | 60 | 13.3% | 0 | 0 |
| Üçlü Ümit | 9,936 | 43 | 18.6% | 0 | 17 |
| Çifte Çağla | 8,732 | 60 | 11.7% | 0 | 0 |
| Rastgele Remzi | 10,240 | 60 | 18.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,664 | 11 | 9.1% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,715 | 64 | 39.1% | 0 | 0 |
| Cesur Cemal | 9,380 | 64 | 7.8% | 0 | 0 |
| Bitik Bilal | 13,670 | 92 | 40.2% | 0 | 0 |
| Mantıklı Mehmet | 8,748 | 68 | 39.7% | 0 | 0 |
| Değerci Deniz | 10,370 | 31 | 19.4% | 0 | 0 |
| Stratejik Selin | 9,739 | 30 | 20.0% | 0 | 0 |
| Plase Pınar | 9,648 | 36 | 63.9% | 0 | 32 |
| Dengeli Derya | 9,662 | 16 | 12.5% | 0 | 15 |
| İkili İlhan | 9,222 | 55 | 20.0% | 0 | 13 |
| Sıralı Sibel | 8,740 | 68 | 13.2% | 0 | 0 |
| Üçlü Ümit | 10,115 | 51 | 21.6% | 0 | 17 |
| Çifte Çağla | 8,722 | 68 | 13.2% | 0 | 0 |
| Rastgele Remzi | 10,915 | 68 | 19.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,664 | 11 | 9.1% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,005 | 64 | 34.4% | 0 | 0 |
| Cesur Cemal | 9,548 | 63 | 9.5% | 0 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 81 |
| Mantıklı Mehmet | 8,658 | 68 | 35.3% | 0 | 0 |
| Değerci Deniz | 11,345 | 101 | 16.8% | 0 | 1 |
| Stratejik Selin | 13,278 | 78 | 17.9% | 0 | 18 |
| Plase Pınar | 9,652 | 35 | 62.9% | 0 | 33 |
| Dengeli Derya | 9,202 | 66 | 22.7% | 0 | 36 |
| İkili İlhan | 9,142 | 56 | 16.1% | 0 | 12 |
| Sıralı Sibel | 10,878 | 68 | 17.6% | 0 | 0 |
| Üçlü Ümit | 9,945 | 45 | 17.8% | 0 | 23 |
| Çifte Çağla | 8,242 | 68 | 10.3% | 0 | 0 |
| Rastgele Remzi | 10,938 | 64 | 18.8% | 0 | 4 |
| Altılı Ayşe | 6,949 | 16 | 0.0% | 0 | 0 |
| Kuponcu Kemal | 7,944 | 15 | 6.7% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,475 | 48 | 39.6% | 0 | 0 |
| Cesur Cemal | 9,942 | 48 | 10.4% | 0 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 38 |
| Mantıklı Mehmet | 9,298 | 48 | 37.5% | 0 | 0 |
| Değerci Deniz | 11,792 | 37 | 27.0% | 0 | 0 |
| Stratejik Selin | 11,787 | 37 | 27.0% | 0 | 0 |
| Plase Pınar | 9,868 | 31 | 61.3% | 0 | 17 |
| Dengeli Derya | 9,608 | 20 | 30.0% | 0 | 17 |
| İkili İlhan | 9,945 | 37 | 16.2% | 0 | 11 |
| Sıralı Sibel | 9,255 | 48 | 10.4% | 0 | 0 |
| Üçlü Ümit | 9,535 | 27 | 14.8% | 0 | 21 |
| Çifte Çağla | 9,175 | 48 | 10.4% | 0 | 0 |
| Rastgele Remzi | 9,708 | 45 | 17.8% | 0 | 3 |
| Altılı Ayşe | 6,743 | 21 | 4.8% | 1 | 0 |
| Kuponcu Kemal | 6,686 | 22 | 4.5% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,690 | 186 | 30.6% | 0 | 0 |
| Cesur Cemal | 5,818 | 181 | 5.0% | 0 | 1 |
| Bitik Bilal | 18,230 | 72 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 6,570 | 186 | 27.4% | 0 | 0 |
| Değerci Deniz | 10,520 | 28 | 21.4% | 0 | 0 |
| Stratejik Selin | 10,065 | 28 | 21.4% | 0 | 0 |
| Plase Pınar | 9,602 | 122 | 49.2% | 0 | 64 |
| Dengeli Derya | 9,762 | 14 | 14.3% | 0 | 14 |
| İkili İlhan | 7,380 | 174 | 12.1% | 0 | 12 |
| Sıralı Sibel | 5,582 | 186 | 6.5% | 0 | 0 |
| Üçlü Ümit | 8,552 | 98 | 10.2% | 0 | 88 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 4,442 | 184 | 8.2% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 43 | 5 | 0 | 201.40 |
| 3'LÜ GANYAN | Kuponcu Kemal | 43 | 5 | 0 | 201.40 |
| 4'LÜ GANYAN | Altılı Ayşe | 24 | 2 | 0 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 24 | 3 | 0 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 29 | 1 | 0 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 29 | 3 | 0 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 6 | 0 | 0 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 6 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 19 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 19 | 1 | 0 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 85 | 12 | 0 | 88.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 56 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 34 | 0 | 0 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 34 | 1 | 0 | 19.12 |
