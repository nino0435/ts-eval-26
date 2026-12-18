# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 (68) | 8,352 (68) | 8,352 (68) | 8,385 (72) | 8,838 (75) | 9,308 (59) | 6,760 (233) |
| Cesur Cemal | 10,225 (68) | 10,225 (68) | 10,225 (68) | 10,025 (72) | 9,062 (75) | 9,458 (60) | 5,042 (219) |
| Bitik Bilal | 18,244 (98) | 18,244 (98) | 18,244 (98) | 18,400 (104) | 0 (10) | 0 (29) | 23,578 (90) |
| Mantıklı Mehmet | 8,648 (72) | 8,648 (72) | 8,732 (72) | 8,872 (80) | 8,770 (80) | 9,188 (60) | 5,788 (233) |
| Değerci Deniz | 10,492 (24) | 10,540 (27) | 10,338 (31) | 11,052 (37) | 11,305 (119) | 11,798 (42) | 11,152 (35) |
| Stratejik Selin | 10,250 (24) | 9,817 (27) | 9,485 (31) | 10,172 (36) | 13,648 (93) | 11,624 (42) | 10,477 (35) |
| Plase Pınar | 9,720 (39) | 9,712 (38) | 9,792 (40) | 9,628 (42) | 9,870 (41) | 9,790 (38) | 9,318 (155) |
| Dengeli Derya | 10,268 (12) | 9,930 (14) | 9,735 (19) | 9,908 (21) | 9,492 (80) | 9,915 (22) | 10,008 (19) |
| İkili İlhan | 9,472 (58) | 9,462 (58) | 9,378 (58) | 9,438 (66) | 8,765 (66) | 9,395 (48) | 7,690 (219) |
| Sıralı Sibel | 9,600 (72) | 9,762 (72) | 9,960 (72) | 9,322 (80) | 10,795 (80) | 8,968 (60) | 5,520 (233) |
| Üçlü Ümit | 10,341 (51) | 10,291 (52) | 9,805 (52) | 9,984 (60) | 9,445 (55) | 9,135 (35) | 7,420 (127) |
| Çifte Çağla | 8,775 (72) | 8,525 (72) | 8,710 (72) | 8,700 (80) | 7,942 (80) | 8,748 (60) | 10,000 (0) |
| Rastgele Remzi | 9,868 (72) | 9,868 (72) | 9,868 (72) | 10,542 (80) | 10,565 (76) | 9,335 (57) | 2,610 (231) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 14,240 (19) | 5,659 (27) | 10,000 (0) |
| Kuponcu Kemal | 8,717 (14) | 8,717 (14) | 8,717 (14) | 8,717 (14) | 7,389 (18) | 5,583 (28) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,648 | 72 | 38.9% | 0 | 0 |
| Değerci Deniz | 10,492 | 24 | 20.8% | 0 | 0 |
| Stratejik Selin | 10,250 | 24 | 20.8% | 0 | 0 |
| Plase Pınar | 9,720 | 39 | 66.7% | 0 | 33 |
| Dengeli Derya | 10,268 | 12 | 33.3% | 0 | 12 |
| İkili İlhan | 9,472 | 58 | 20.7% | 0 | 14 |
| Sıralı Sibel | 9,600 | 72 | 16.7% | 0 | 0 |
| Üçlü Ümit | 10,341 | 51 | 21.6% | 0 | 21 |
| Çifte Çağla | 8,775 | 72 | 13.9% | 0 | 0 |
| Rastgele Remzi | 9,868 | 72 | 18.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,717 | 14 | 14.3% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,648 | 72 | 38.9% | 0 | 0 |
| Değerci Deniz | 10,540 | 27 | 18.5% | 0 | 0 |
| Stratejik Selin | 9,817 | 27 | 18.5% | 0 | 0 |
| Plase Pınar | 9,712 | 38 | 65.8% | 0 | 34 |
| Dengeli Derya | 9,930 | 14 | 21.4% | 0 | 13 |
| İkili İlhan | 9,462 | 58 | 20.7% | 0 | 14 |
| Sıralı Sibel | 9,762 | 72 | 15.3% | 0 | 0 |
| Üçlü Ümit | 10,291 | 52 | 21.2% | 0 | 20 |
| Çifte Çağla | 8,525 | 72 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,868 | 72 | 18.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,717 | 14 | 14.3% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 68 | 33.8% | 0 | 0 |
| Cesur Cemal | 10,225 | 68 | 10.3% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,732 | 72 | 40.3% | 0 | 0 |
| Değerci Deniz | 10,338 | 31 | 19.4% | 0 | 0 |
| Stratejik Selin | 9,485 | 31 | 19.4% | 0 | 0 |
| Plase Pınar | 9,792 | 40 | 70.0% | 0 | 32 |
| Dengeli Derya | 9,735 | 19 | 21.1% | 0 | 12 |
| İkili İlhan | 9,378 | 58 | 20.7% | 0 | 14 |
| Sıralı Sibel | 9,960 | 72 | 16.7% | 0 | 0 |
| Üçlü Ümit | 9,805 | 52 | 17.3% | 0 | 20 |
| Çifte Çağla | 8,710 | 72 | 13.9% | 0 | 0 |
| Rastgele Remzi | 9,868 | 72 | 18.1% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,717 | 14 | 14.3% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,385 | 72 | 36.1% | 0 | 0 |
| Cesur Cemal | 10,025 | 72 | 9.7% | 0 | 0 |
| Bitik Bilal | 18,400 | 104 | 37.5% | 0 | 0 |
| Mantıklı Mehmet | 8,872 | 80 | 43.8% | 0 | 0 |
| Değerci Deniz | 11,052 | 37 | 24.3% | 0 | 0 |
| Stratejik Selin | 10,172 | 36 | 25.0% | 0 | 0 |
| Plase Pınar | 9,628 | 42 | 66.7% | 0 | 38 |
| Dengeli Derya | 9,908 | 21 | 28.6% | 0 | 16 |
| İkili İlhan | 9,438 | 66 | 21.2% | 0 | 14 |
| Sıralı Sibel | 9,322 | 80 | 15.0% | 0 | 0 |
| Üçlü Ümit | 9,984 | 60 | 20.0% | 0 | 20 |
| Çifte Çağla | 8,700 | 80 | 15.0% | 0 | 0 |
| Rastgele Remzi | 10,542 | 80 | 18.8% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,717 | 14 | 14.3% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,838 | 75 | 34.7% | 4 | 1 |
| Cesur Cemal | 9,062 | 75 | 9.3% | 4 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 99 |
| Mantıklı Mehmet | 8,770 | 80 | 38.8% | 4 | 0 |
| Değerci Deniz | 11,305 | 119 | 17.6% | 6 | 1 |
| Stratejik Selin | 13,648 | 93 | 18.3% | 6 | 21 |
| Plase Pınar | 9,870 | 41 | 68.3% | 4 | 39 |
| Dengeli Derya | 9,492 | 80 | 27.5% | 6 | 40 |
| İkili İlhan | 8,765 | 66 | 15.2% | 4 | 14 |
| Sıralı Sibel | 10,795 | 80 | 17.5% | 4 | 0 |
| Üçlü Ümit | 9,445 | 55 | 14.5% | 4 | 25 |
| Çifte Çağla | 7,942 | 80 | 11.2% | 4 | 0 |
| Rastgele Remzi | 10,565 | 76 | 18.4% | 4 | 4 |
| Altılı Ayşe | 14,240 | 19 | 5.3% | 1 | 0 |
| Kuponcu Kemal | 7,389 | 18 | 5.6% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,308 | 59 | 39.0% | 4 | 1 |
| Cesur Cemal | 9,458 | 60 | 10.0% | 4 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 56 |
| Mantıklı Mehmet | 9,188 | 60 | 38.3% | 4 | 0 |
| Değerci Deniz | 11,798 | 42 | 26.2% | 2 | 0 |
| Stratejik Selin | 11,624 | 42 | 26.2% | 2 | 0 |
| Plase Pınar | 9,790 | 38 | 60.5% | 4 | 22 |
| Dengeli Derya | 9,915 | 22 | 36.4% | 2 | 20 |
| İkili İlhan | 9,395 | 48 | 12.5% | 4 | 12 |
| Sıralı Sibel | 8,968 | 60 | 10.0% | 4 | 0 |
| Üçlü Ümit | 9,135 | 35 | 11.4% | 4 | 25 |
| Çifte Çağla | 8,748 | 60 | 10.0% | 4 | 0 |
| Rastgele Remzi | 9,335 | 57 | 17.5% | 4 | 3 |
| Altılı Ayşe | 5,659 | 27 | 3.7% | 2 | 0 |
| Kuponcu Kemal | 5,583 | 28 | 3.6% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 6,760 | 233 | 30.5% | 0 | 0 |
| Cesur Cemal | 5,042 | 219 | 5.0% | 0 | 1 |
| Bitik Bilal | 23,578 | 90 | 35.6% | 0 | 0 |
| Mantıklı Mehmet | 5,788 | 233 | 28.3% | 0 | 0 |
| Değerci Deniz | 11,152 | 35 | 25.7% | 0 | 0 |
| Stratejik Selin | 10,477 | 35 | 25.7% | 0 | 0 |
| Plase Pınar | 9,318 | 155 | 49.7% | 0 | 78 |
| Dengeli Derya | 10,008 | 19 | 31.6% | 0 | 16 |
| İkili İlhan | 7,690 | 219 | 13.2% | 0 | 14 |
| Sıralı Sibel | 5,520 | 233 | 7.3% | 0 | 0 |
| Üçlü Ümit | 7,420 | 127 | 8.7% | 0 | 106 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 2,610 | 231 | 6.9% | 0 | 2 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 53 | 6 | 2 | 238.60 |
| 3'LÜ GANYAN | Kuponcu Kemal | 53 | 6 | 2 | 238.60 |
| 4'LÜ GANYAN | Altılı Ayşe | 30 | 2 | 1 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 30 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 38 | 1 | 1 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 38 | 3 | 1 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 7 | 0 | 1 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 7 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 23 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 23 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 109 | 14 | 8 | 112.60 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 68 | 0 | 4 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 40 | 0 | 3 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 40 | 1 | 3 | 19.12 |
