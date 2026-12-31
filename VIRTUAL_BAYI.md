# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,055 (108) | 8,055 (108) | 8,055 (108) | 8,088 (112) | 7,832 (127) | 8,302 (111) | 3,760 (439) |
| Cesur Cemal | 9,502 (107) | 9,502 (107) | 9,502 (107) | 9,302 (111) | 7,762 (125) | 8,158 (110) | 2,140 (341) |
| Bitik Bilal | 21,201 (146) | 21,201 (146) | 21,201 (146) | 21,357 (152) | 0 (10) | 0 (29) | 32,326 (168) |
| Mantıklı Mehmet | 7,725 (124) | 7,665 (124) | 8,000 (124) | 8,080 (132) | 7,380 (130) | 8,065 (111) | 3,212 (439) |
| Değerci Deniz | 10,862 (46) | 10,350 (51) | 9,372 (59) | 9,788 (71) | 11,130 (196) | 10,620 (81) | 9,888 (69) |
| Stratejik Selin | 10,484 (46) | 9,440 (51) | 8,322 (59) | 8,587 (70) | 12,573 (157) | 9,899 (76) | 8,808 (69) |
| Plase Pınar | 9,412 (63) | 9,415 (61) | 9,478 (63) | 9,265 (67) | 9,452 (63) | 9,075 (67) | 8,665 (286) |
| Dengeli Derya | 11,290 (30) | 10,588 (32) | 9,762 (39) | 10,002 (46) | 9,158 (134) | 9,538 (50) | 10,102 (44) |
| İkili İlhan | 8,848 (102) | 8,770 (101) | 8,802 (101) | 8,862 (109) | 8,110 (107) | 8,705 (90) | 5,462 (412) |
| Sıralı Sibel | 8,335 (124) | 8,498 (124) | 8,695 (124) | 8,365 (132) | 9,872 (132) | 8,402 (112) | 1,412 (439) |
| Üçlü Ümit | 10,470 (80) | 10,270 (84) | 9,734 (85) | 9,907 (91) | 9,154 (85) | 8,218 (68) | 8,715 (236) |
| Çifte Çağla | 7,125 (124) | 6,712 (124) | 6,898 (124) | 7,050 (132) | 7,030 (132) | 6,300 (112) | 10,000 (0) |
| Rastgele Remzi | 8,032 (124) | 8,032 (124) | 8,032 (124) | 8,708 (132) | 8,935 (128) | 7,705 (109) | -4,262 (434) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 11,893 (32) | 1,611 (52) | 10,000 (0) |
| Kuponcu Kemal | 6,794 (27) | 6,794 (27) | 6,794 (27) | 6,794 (27) | 4,942 (31) | 2,499 (54) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,055 | 108 | 41.7% | 0 | 0 |
| Cesur Cemal | 9,502 | 107 | 8.4% | 1 | 0 |
| Bitik Bilal | 21,201 | 146 | 37.7% | 0 | 0 |
| Mantıklı Mehmet | 7,725 | 124 | 39.5% | 0 | 0 |
| Değerci Deniz | 10,862 | 46 | 17.4% | 0 | 0 |
| Stratejik Selin | 10,484 | 46 | 17.4% | 0 | 0 |
| Plase Pınar | 9,412 | 63 | 60.3% | 0 | 61 |
| Dengeli Derya | 11,290 | 30 | 40.0% | 0 | 16 |
| İkili İlhan | 8,848 | 102 | 23.5% | 0 | 22 |
| Sıralı Sibel | 8,335 | 124 | 14.5% | 0 | 0 |
| Üçlü Ümit | 10,470 | 80 | 22.5% | 0 | 44 |
| Çifte Çağla | 7,125 | 124 | 12.1% | 0 | 0 |
| Rastgele Remzi | 8,032 | 124 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,794 | 27 | 11.1% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,055 | 108 | 41.7% | 0 | 0 |
| Cesur Cemal | 9,502 | 107 | 8.4% | 1 | 0 |
| Bitik Bilal | 21,201 | 146 | 37.7% | 0 | 0 |
| Mantıklı Mehmet | 7,665 | 124 | 38.7% | 0 | 0 |
| Değerci Deniz | 10,350 | 51 | 13.7% | 0 | 0 |
| Stratejik Selin | 9,440 | 51 | 13.7% | 0 | 0 |
| Plase Pınar | 9,415 | 61 | 59.0% | 0 | 63 |
| Dengeli Derya | 10,588 | 32 | 28.1% | 0 | 19 |
| İkili İlhan | 8,770 | 101 | 22.8% | 0 | 23 |
| Sıralı Sibel | 8,498 | 124 | 13.7% | 0 | 0 |
| Üçlü Ümit | 10,270 | 84 | 21.4% | 0 | 40 |
| Çifte Çağla | 6,712 | 124 | 10.5% | 0 | 0 |
| Rastgele Remzi | 8,032 | 124 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,794 | 27 | 11.1% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,055 | 108 | 41.7% | 0 | 0 |
| Cesur Cemal | 9,502 | 107 | 8.4% | 1 | 0 |
| Bitik Bilal | 21,201 | 146 | 37.7% | 0 | 0 |
| Mantıklı Mehmet | 8,000 | 124 | 41.9% | 0 | 0 |
| Değerci Deniz | 9,372 | 59 | 11.9% | 0 | 0 |
| Stratejik Selin | 8,322 | 59 | 11.9% | 0 | 0 |
| Plase Pınar | 9,478 | 63 | 61.9% | 0 | 61 |
| Dengeli Derya | 9,762 | 39 | 25.6% | 0 | 20 |
| İkili İlhan | 8,802 | 101 | 23.8% | 0 | 23 |
| Sıralı Sibel | 8,695 | 124 | 14.5% | 0 | 0 |
| Üçlü Ümit | 9,734 | 85 | 18.8% | 0 | 39 |
| Çifte Çağla | 6,898 | 124 | 11.3% | 0 | 0 |
| Rastgele Remzi | 8,032 | 124 | 12.9% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,794 | 27 | 11.1% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,088 | 112 | 42.9% | 0 | 0 |
| Cesur Cemal | 9,302 | 111 | 8.1% | 1 | 0 |
| Bitik Bilal | 21,357 | 152 | 38.2% | 0 | 0 |
| Mantıklı Mehmet | 8,080 | 132 | 43.2% | 0 | 0 |
| Değerci Deniz | 9,788 | 71 | 14.1% | 0 | 0 |
| Stratejik Selin | 8,587 | 70 | 14.3% | 0 | 0 |
| Plase Pınar | 9,265 | 67 | 59.7% | 0 | 65 |
| Dengeli Derya | 10,002 | 46 | 30.4% | 0 | 25 |
| İkili İlhan | 8,862 | 109 | 23.9% | 0 | 23 |
| Sıralı Sibel | 8,365 | 132 | 14.4% | 0 | 0 |
| Üçlü Ümit | 9,907 | 91 | 19.8% | 0 | 41 |
| Çifte Çağla | 7,050 | 132 | 12.9% | 0 | 0 |
| Rastgele Remzi | 8,708 | 132 | 13.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 6,794 | 27 | 11.1% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 7,832 | 127 | 33.1% | 4 | 1 |
| Cesur Cemal | 7,762 | 125 | 8.0% | 5 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 176 |
| Mantıklı Mehmet | 7,380 | 130 | 35.4% | 4 | 2 |
| Değerci Deniz | 11,130 | 196 | 16.8% | 6 | 2 |
| Stratejik Selin | 12,573 | 157 | 17.8% | 6 | 35 |
| Plase Pınar | 9,452 | 63 | 60.3% | 4 | 69 |
| Dengeli Derya | 9,158 | 134 | 29.1% | 6 | 64 |
| İkili İlhan | 8,110 | 107 | 16.8% | 4 | 25 |
| Sıralı Sibel | 9,872 | 132 | 14.4% | 4 | 0 |
| Üçlü Ümit | 9,154 | 85 | 14.1% | 4 | 47 |
| Çifte Çağla | 7,030 | 132 | 12.1% | 4 | 0 |
| Rastgele Remzi | 8,935 | 128 | 14.1% | 4 | 4 |
| Altılı Ayşe | 11,893 | 32 | 3.1% | 1 | 0 |
| Kuponcu Kemal | 4,942 | 31 | 3.2% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,302 | 111 | 35.1% | 4 | 1 |
| Cesur Cemal | 8,158 | 110 | 8.2% | 5 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 133 |
| Mantıklı Mehmet | 8,065 | 111 | 35.1% | 4 | 1 |
| Değerci Deniz | 10,620 | 81 | 16.0% | 4 | 1 |
| Stratejik Selin | 9,899 | 76 | 17.1% | 10 | 0 |
| Plase Pınar | 9,075 | 67 | 49.3% | 4 | 45 |
| Dengeli Derya | 9,538 | 50 | 28.0% | 4 | 32 |
| İkili İlhan | 8,705 | 90 | 16.7% | 4 | 22 |
| Sıralı Sibel | 8,402 | 112 | 11.6% | 4 | 0 |
| Üçlü Ümit | 8,218 | 68 | 10.3% | 4 | 44 |
| Çifte Çağla | 6,300 | 112 | 6.2% | 4 | 0 |
| Rastgele Remzi | 7,705 | 109 | 12.8% | 4 | 3 |
| Altılı Ayşe | 1,611 | 52 | 3.8% | 3 | 0 |
| Kuponcu Kemal | 2,499 | 54 | 5.6% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 3,760 | 439 | 31.0% | 1 | 0 |
| Cesur Cemal | 2,140 | 341 | 5.0% | 1 | 1 |
| Bitik Bilal | 32,326 | 168 | 32.7% | 0 | 0 |
| Mantıklı Mehmet | 3,212 | 439 | 29.6% | 1 | 0 |
| Değerci Deniz | 9,888 | 69 | 14.5% | 0 | 0 |
| Stratejik Selin | 8,808 | 69 | 14.5% | 0 | 0 |
| Plase Pınar | 8,665 | 286 | 50.3% | 1 | 153 |
| Dengeli Derya | 10,102 | 44 | 31.8% | 0 | 25 |
| İkili İlhan | 5,462 | 412 | 14.8% | 1 | 27 |
| Sıralı Sibel | 1,412 | 439 | 7.5% | 1 | 0 |
| Üçlü Ümit | 8,715 | 236 | 10.6% | 1 | 203 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -4,262 | 434 | 7.8% | 1 | 5 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 101 | 13 | 3 | 648.80 |
| 3'LÜ GANYAN | Kuponcu Kemal | 101 | 13 | 3 | 724.10 |
| 4'LÜ GANYAN | Altılı Ayşe | 55 | 6 | 2 | 1,124.71 |
| 4'LÜ GANYAN | Kuponcu Kemal | 55 | 5 | 2 | 1,179.13 |
| 5'Lİ GANYAN | Altılı Ayşe | 68 | 2 | 2 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 68 | 5 | 2 | 3,041.61 |
| 7'Lİ GANYAN | Altılı Ayşe | 23 | 1 | 2 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 23 | 0 | 2 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 45 | 2 | 2 | 136.10 |
| 7'Lİ PLASE | Kuponcu Kemal | 45 | 3 | 2 | 203.70 |
| PLASE İKİLİ | İkili İlhan | 203 | 28 | 7 | 230.80 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 107 | 0 | 1 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 74 | 1 | 3 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 75 | 3 | 3 | 89.99 |
