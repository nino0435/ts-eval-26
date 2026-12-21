# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 (80) | 8,298 (80) | 8,298 (80) | 8,330 (84) | 8,512 (87) | 8,982 (71) | 6,330 (279) |
| Cesur Cemal | 10,200 (80) | 10,200 (80) | 10,200 (80) | 10,000 (84) | 8,868 (86) | 9,262 (71) | 4,450 (236) |
| Bitik Bilal | 18,891 (110) | 18,891 (110) | 18,891 (110) | 19,047 (116) | 0 (10) | 0 (29) | 24,112 (108) |
| Mantıklı Mehmet | 8,555 (84) | 8,555 (84) | 8,640 (84) | 8,780 (92) | 8,432 (92) | 8,950 (72) | 5,130 (279) |
| Değerci Deniz | 11,178 (31) | 10,765 (34) | 9,988 (38) | 10,752 (43) | 11,265 (137) | 11,448 (49) | 10,852 (41) |
| Stratejik Selin | 10,414 (31) | 9,535 (34) | 8,999 (38) | 9,689 (42) | 13,943 (108) | 11,164 (49) | 9,980 (41) |
| Plase Pınar | 9,675 (42) | 9,665 (40) | 9,745 (42) | 9,580 (44) | 9,722 (45) | 9,740 (42) | 9,408 (181) |
| Dengeli Derya | 11,160 (19) | 10,508 (20) | 9,965 (25) | 10,138 (27) | 9,562 (90) | 10,145 (28) | 10,238 (25) |
| İkili İlhan | 9,790 (66) | 9,662 (66) | 9,695 (66) | 9,755 (74) | 8,758 (73) | 9,690 (56) | 7,635 (259) |
| Sıralı Sibel | 9,850 (84) | 10,012 (84) | 10,210 (84) | 9,880 (92) | 10,642 (92) | 9,115 (72) | 5,320 (279) |
| Üçlü Ümit | 10,386 (55) | 10,286 (57) | 9,750 (58) | 9,872 (65) | 9,283 (61) | 8,992 (40) | 9,825 (150) |
| Çifte Çağla | 8,328 (84) | 8,078 (84) | 8,262 (84) | 8,252 (92) | 7,495 (92) | 8,300 (72) | 10,000 (0) |
| Rastgele Remzi | 9,475 (84) | 9,475 (84) | 9,475 (84) | 10,150 (92) | 10,378 (88) | 9,148 (69) | 1,180 (275) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 13,700 (22) | 5,090 (33) | 10,000 (0) |
| Kuponcu Kemal | 8,157 (17) | 8,157 (17) | 8,157 (17) | 8,157 (17) | 6,829 (21) | 6,218 (34) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,555 | 84 | 41.7% | 0 | 0 |
| Değerci Deniz | 11,178 | 31 | 22.6% | 0 | 0 |
| Stratejik Selin | 10,414 | 31 | 22.6% | 0 | 0 |
| Plase Pınar | 9,675 | 42 | 66.7% | 0 | 42 |
| Dengeli Derya | 11,160 | 19 | 47.4% | 0 | 12 |
| İkili İlhan | 9,790 | 66 | 27.3% | 0 | 18 |
| Sıralı Sibel | 9,850 | 84 | 19.0% | 0 | 0 |
| Üçlü Ümit | 10,386 | 55 | 23.6% | 0 | 29 |
| Çifte Çağla | 8,328 | 84 | 13.1% | 0 | 0 |
| Rastgele Remzi | 9,475 | 84 | 16.7% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,157 | 17 | 11.8% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,555 | 84 | 41.7% | 0 | 0 |
| Değerci Deniz | 10,765 | 34 | 17.6% | 0 | 0 |
| Stratejik Selin | 9,535 | 34 | 17.6% | 0 | 0 |
| Plase Pınar | 9,665 | 40 | 65.0% | 0 | 44 |
| Dengeli Derya | 10,508 | 20 | 30.0% | 0 | 14 |
| İkili İlhan | 9,662 | 66 | 25.8% | 0 | 18 |
| Sıralı Sibel | 10,012 | 84 | 17.9% | 0 | 0 |
| Üçlü Ümit | 10,286 | 57 | 22.8% | 0 | 27 |
| Çifte Çağla | 8,078 | 84 | 11.9% | 0 | 0 |
| Rastgele Remzi | 9,475 | 84 | 16.7% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,157 | 17 | 11.8% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,298 | 80 | 37.5% | 0 | 0 |
| Cesur Cemal | 10,200 | 80 | 10.0% | 0 | 0 |
| Bitik Bilal | 18,891 | 110 | 37.3% | 0 | 0 |
| Mantıklı Mehmet | 8,640 | 84 | 42.9% | 0 | 0 |
| Değerci Deniz | 9,988 | 38 | 15.8% | 0 | 0 |
| Stratejik Selin | 8,999 | 38 | 15.8% | 0 | 0 |
| Plase Pınar | 9,745 | 42 | 69.0% | 0 | 42 |
| Dengeli Derya | 9,965 | 25 | 28.0% | 0 | 13 |
| İkili İlhan | 9,695 | 66 | 27.3% | 0 | 18 |
| Sıralı Sibel | 10,210 | 84 | 19.0% | 0 | 0 |
| Üçlü Ümit | 9,750 | 58 | 19.0% | 0 | 26 |
| Çifte Çağla | 8,262 | 84 | 13.1% | 0 | 0 |
| Rastgele Remzi | 9,475 | 84 | 16.7% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,157 | 17 | 11.8% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 | 84 | 39.3% | 0 | 0 |
| Cesur Cemal | 10,000 | 84 | 9.5% | 0 | 0 |
| Bitik Bilal | 19,047 | 116 | 37.9% | 0 | 0 |
| Mantıklı Mehmet | 8,780 | 92 | 45.7% | 0 | 0 |
| Değerci Deniz | 10,752 | 43 | 20.9% | 0 | 0 |
| Stratejik Selin | 9,689 | 42 | 21.4% | 0 | 0 |
| Plase Pınar | 9,580 | 44 | 65.9% | 0 | 48 |
| Dengeli Derya | 10,138 | 27 | 33.3% | 0 | 16 |
| İkili İlhan | 9,755 | 74 | 27.0% | 0 | 18 |
| Sıralı Sibel | 9,880 | 92 | 18.5% | 0 | 0 |
| Üçlü Ümit | 9,872 | 65 | 20.0% | 0 | 27 |
| Çifte Çağla | 8,252 | 92 | 14.1% | 0 | 0 |
| Rastgele Remzi | 10,150 | 92 | 17.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,157 | 17 | 11.8% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,512 | 87 | 34.5% | 4 | 1 |
| Cesur Cemal | 8,868 | 86 | 9.3% | 4 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 5 | 117 |
| Mantıklı Mehmet | 8,432 | 92 | 38.0% | 4 | 0 |
| Değerci Deniz | 11,265 | 137 | 16.8% | 6 | 1 |
| Stratejik Selin | 13,943 | 108 | 17.6% | 6 | 24 |
| Plase Pınar | 9,722 | 45 | 64.4% | 4 | 47 |
| Dengeli Derya | 9,562 | 90 | 27.8% | 6 | 48 |
| İkili İlhan | 8,758 | 73 | 17.8% | 4 | 19 |
| Sıralı Sibel | 10,642 | 92 | 18.5% | 4 | 0 |
| Üçlü Ümit | 9,283 | 61 | 14.8% | 4 | 31 |
| Çifte Çağla | 7,495 | 92 | 10.9% | 4 | 0 |
| Rastgele Remzi | 10,378 | 88 | 18.2% | 4 | 4 |
| Altılı Ayşe | 13,700 | 22 | 4.5% | 1 | 0 |
| Kuponcu Kemal | 6,829 | 21 | 4.8% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,982 | 71 | 38.0% | 4 | 1 |
| Cesur Cemal | 9,262 | 71 | 9.9% | 4 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 5 | 74 |
| Mantıklı Mehmet | 8,950 | 72 | 38.9% | 4 | 0 |
| Değerci Deniz | 11,448 | 49 | 22.4% | 4 | 0 |
| Stratejik Selin | 11,164 | 49 | 22.4% | 4 | 0 |
| Plase Pınar | 9,740 | 42 | 59.5% | 4 | 30 |
| Dengeli Derya | 10,145 | 28 | 39.3% | 4 | 21 |
| İkili İlhan | 9,690 | 56 | 17.9% | 4 | 16 |
| Sıralı Sibel | 9,115 | 72 | 12.5% | 4 | 0 |
| Üçlü Ümit | 8,992 | 40 | 12.5% | 4 | 32 |
| Çifte Çağla | 8,300 | 72 | 9.7% | 4 | 0 |
| Rastgele Remzi | 9,148 | 69 | 17.4% | 4 | 3 |
| Altılı Ayşe | 5,090 | 33 | 6.1% | 2 | 0 |
| Kuponcu Kemal | 6,218 | 34 | 8.8% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 6,330 | 279 | 31.9% | 0 | 0 |
| Cesur Cemal | 4,450 | 236 | 5.1% | 0 | 1 |
| Bitik Bilal | 24,112 | 108 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 5,130 | 279 | 29.4% | 0 | 0 |
| Değerci Deniz | 10,852 | 41 | 22.0% | 0 | 0 |
| Stratejik Selin | 9,980 | 41 | 22.0% | 0 | 0 |
| Plase Pınar | 9,408 | 181 | 49.7% | 0 | 98 |
| Dengeli Derya | 10,238 | 25 | 36.0% | 0 | 16 |
| İkili İlhan | 7,635 | 259 | 15.1% | 0 | 20 |
| Sıralı Sibel | 5,320 | 279 | 8.2% | 0 | 0 |
| Üçlü Ümit | 9,825 | 150 | 10.7% | 0 | 129 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 1,180 | 275 | 8.0% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 64 | 9 | 1 | 379.30 |
| 3'LÜ GANYAN | Kuponcu Kemal | 64 | 9 | 1 | 379.30 |
| 4'LÜ GANYAN | Altılı Ayşe | 36 | 3 | 1 | 394.18 |
| 4'LÜ GANYAN | Kuponcu Kemal | 36 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 44 | 2 | 1 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 44 | 4 | 1 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 11 | 1 | 0 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 11 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 28 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 28 | 1 | 0 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 126 | 17 | 9 | 138.90 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 78 | 0 | 4 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 46 | 0 | 2 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 46 | 1 | 2 | 19.12 |
