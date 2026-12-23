# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 (88) | 8,320 (88) | 8,320 (88) | 8,352 (92) | 8,372 (99) | 8,842 (83) | 5,145 (325) |
| Cesur Cemal | 9,800 (88) | 9,800 (88) | 9,800 (88) | 9,600 (92) | 8,348 (98) | 8,742 (83) | 4,580 (258) |
| Bitik Bilal | 19,211 (122) | 19,211 (122) | 19,211 (122) | 19,367 (128) | 0 (10) | 0 (29) | 12,954 (126) |
| Mantıklı Mehmet | 8,162 (96) | 8,102 (96) | 8,248 (96) | 8,328 (104) | 7,980 (104) | 8,668 (84) | 4,380 (325) |
| Değerci Deniz | 11,312 (37) | 10,900 (40) | 10,072 (45) | 10,638 (54) | 11,712 (155) | 11,482 (57) | 10,738 (52) |
| Stratejik Selin | 10,896 (37) | 9,938 (40) | 8,932 (45) | 9,366 (53) | 14,331 (122) | 10,863 (57) | 9,673 (52) |
| Plase Pınar | 9,448 (50) | 9,438 (48) | 9,518 (50) | 9,302 (53) | 9,572 (53) | 9,575 (52) | 8,890 (213) |
| Dengeli Derya | 11,395 (24) | 10,742 (25) | 9,920 (29) | 10,008 (35) | 9,050 (103) | 10,050 (33) | 10,108 (33) |
| İkili İlhan | 9,290 (76) | 9,162 (76) | 9,195 (76) | 9,255 (84) | 8,745 (83) | 9,190 (66) | 6,210 (303) |
| Sıralı Sibel | 9,250 (96) | 9,412 (96) | 9,610 (96) | 9,280 (104) | 11,110 (104) | 8,515 (84) | 3,495 (325) |
| Üçlü Ümit | 10,386 (62) | 10,186 (66) | 9,700 (66) | 9,822 (73) | 9,233 (69) | 8,592 (48) | 8,976 (174) |
| Çifte Çağla | 7,728 (96) | 7,478 (96) | 7,662 (96) | 7,652 (104) | 7,415 (104) | 7,700 (84) | 10,000 (0) |
| Rastgele Remzi | 9,045 (96) | 9,045 (96) | 9,045 (96) | 9,720 (104) | 9,948 (100) | 8,718 (81) | -570 (321) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 13,153 (25) | 3,986 (39) | 10,000 (0) |
| Kuponcu Kemal | 7,617 (20) | 7,617 (20) | 7,617 (20) | 7,617 (20) | 6,269 (24) | 5,091 (40) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 8,162 | 96 | 39.6% | 0 | 0 |
| Değerci Deniz | 11,312 | 37 | 21.6% | 0 | 0 |
| Stratejik Selin | 10,896 | 37 | 21.6% | 0 | 0 |
| Plase Pınar | 9,448 | 50 | 62.0% | 0 | 46 |
| Dengeli Derya | 11,395 | 24 | 45.8% | 0 | 13 |
| İkili İlhan | 9,290 | 76 | 23.7% | 0 | 20 |
| Sıralı Sibel | 9,250 | 96 | 16.7% | 0 | 0 |
| Üçlü Ümit | 10,386 | 62 | 22.6% | 0 | 34 |
| Çifte Çağla | 7,728 | 96 | 11.5% | 0 | 0 |
| Rastgele Remzi | 9,045 | 96 | 15.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,617 | 20 | 10.0% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 8,102 | 96 | 38.5% | 0 | 0 |
| Değerci Deniz | 10,900 | 40 | 17.5% | 0 | 0 |
| Stratejik Selin | 9,938 | 40 | 17.5% | 0 | 0 |
| Plase Pınar | 9,438 | 48 | 60.4% | 0 | 48 |
| Dengeli Derya | 10,742 | 25 | 32.0% | 0 | 15 |
| İkili İlhan | 9,162 | 76 | 22.4% | 0 | 20 |
| Sıralı Sibel | 9,412 | 96 | 15.6% | 0 | 0 |
| Üçlü Ümit | 10,186 | 66 | 21.2% | 0 | 30 |
| Çifte Çağla | 7,478 | 96 | 10.4% | 0 | 0 |
| Rastgele Remzi | 9,045 | 96 | 15.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,617 | 20 | 10.0% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,320 | 88 | 39.8% | 0 | 0 |
| Cesur Cemal | 9,800 | 88 | 9.1% | 0 | 0 |
| Bitik Bilal | 19,211 | 122 | 36.1% | 0 | 0 |
| Mantıklı Mehmet | 8,248 | 96 | 40.6% | 0 | 0 |
| Değerci Deniz | 10,072 | 45 | 15.6% | 0 | 0 |
| Stratejik Selin | 8,932 | 45 | 15.6% | 0 | 0 |
| Plase Pınar | 9,518 | 50 | 64.0% | 0 | 46 |
| Dengeli Derya | 9,920 | 29 | 27.6% | 0 | 16 |
| İkili İlhan | 9,195 | 76 | 23.7% | 0 | 20 |
| Sıralı Sibel | 9,610 | 96 | 16.7% | 0 | 0 |
| Üçlü Ümit | 9,700 | 66 | 18.2% | 0 | 30 |
| Çifte Çağla | 7,662 | 96 | 11.5% | 0 | 0 |
| Rastgele Remzi | 9,045 | 96 | 15.6% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,617 | 20 | 10.0% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,352 | 92 | 41.3% | 0 | 0 |
| Cesur Cemal | 9,600 | 92 | 8.7% | 0 | 0 |
| Bitik Bilal | 19,367 | 128 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,328 | 104 | 42.3% | 0 | 0 |
| Değerci Deniz | 10,638 | 54 | 18.5% | 0 | 0 |
| Stratejik Selin | 9,366 | 53 | 18.9% | 0 | 0 |
| Plase Pınar | 9,302 | 53 | 60.4% | 0 | 51 |
| Dengeli Derya | 10,008 | 35 | 31.4% | 0 | 19 |
| İkili İlhan | 9,255 | 84 | 23.8% | 0 | 20 |
| Sıralı Sibel | 9,280 | 104 | 16.3% | 0 | 0 |
| Üçlü Ümit | 9,822 | 73 | 19.2% | 0 | 31 |
| Çifte Çağla | 7,652 | 104 | 12.5% | 0 | 0 |
| Rastgele Remzi | 9,720 | 104 | 16.3% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 7,617 | 20 | 10.0% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,372 | 99 | 33.3% | 0 | 1 |
| Cesur Cemal | 8,348 | 98 | 9.2% | 0 | 2 |
| Bitik Bilal | 0 | 10 | 20.0% | 0 | 134 |
| Mantıklı Mehmet | 7,980 | 104 | 35.6% | 0 | 0 |
| Değerci Deniz | 11,712 | 155 | 17.4% | 0 | 1 |
| Stratejik Selin | 14,331 | 122 | 18.0% | 0 | 28 |
| Plase Pınar | 9,572 | 53 | 62.3% | 0 | 51 |
| Dengeli Derya | 9,050 | 103 | 26.2% | 0 | 53 |
| İkili İlhan | 8,745 | 83 | 16.9% | 0 | 21 |
| Sıralı Sibel | 11,110 | 104 | 17.3% | 0 | 0 |
| Üçlü Ümit | 9,233 | 69 | 14.5% | 0 | 35 |
| Çifte Çağla | 7,415 | 104 | 10.6% | 0 | 0 |
| Rastgele Remzi | 9,948 | 100 | 17.0% | 0 | 4 |
| Altılı Ayşe | 13,153 | 25 | 4.0% | 0 | 0 |
| Kuponcu Kemal | 6,269 | 24 | 4.2% | 1 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,842 | 83 | 36.1% | 0 | 1 |
| Cesur Cemal | 8,742 | 83 | 9.6% | 0 | 1 |
| Bitik Bilal | 0 | 29 | 27.6% | 0 | 91 |
| Mantıklı Mehmet | 8,668 | 84 | 36.9% | 0 | 0 |
| Değerci Deniz | 11,482 | 57 | 21.1% | 0 | 0 |
| Stratejik Selin | 10,863 | 57 | 21.1% | 0 | 0 |
| Plase Pınar | 9,575 | 52 | 55.8% | 0 | 32 |
| Dengeli Derya | 10,050 | 33 | 36.4% | 0 | 24 |
| İkili İlhan | 9,190 | 66 | 15.2% | 0 | 18 |
| Sıralı Sibel | 8,515 | 84 | 10.7% | 0 | 0 |
| Üçlü Ümit | 8,592 | 48 | 10.4% | 0 | 36 |
| Çifte Çağla | 7,700 | 84 | 8.3% | 0 | 0 |
| Rastgele Remzi | 8,718 | 81 | 16.0% | 0 | 3 |
| Altılı Ayşe | 3,986 | 39 | 5.1% | 1 | 0 |
| Kuponcu Kemal | 5,091 | 40 | 7.5% | 0 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 5,145 | 325 | 30.2% | 0 | 0 |
| Cesur Cemal | 4,580 | 258 | 5.8% | 0 | 1 |
| Bitik Bilal | 12,954 | 126 | 33.3% | 0 | 0 |
| Mantıklı Mehmet | 4,380 | 325 | 28.3% | 0 | 0 |
| Değerci Deniz | 10,738 | 52 | 19.2% | 0 | 0 |
| Stratejik Selin | 9,673 | 52 | 19.2% | 0 | 0 |
| Plase Pınar | 8,890 | 213 | 48.4% | 0 | 112 |
| Dengeli Derya | 10,108 | 33 | 33.3% | 0 | 19 |
| İkili İlhan | 6,210 | 303 | 13.5% | 0 | 22 |
| Sıralı Sibel | 3,495 | 325 | 7.4% | 0 | 0 |
| Üçlü Ümit | 8,976 | 174 | 9.8% | 0 | 151 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | -570 | 321 | 7.5% | 0 | 4 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 75 | 9 | 0 | 379.30 |
| 3'LÜ GANYAN | Kuponcu Kemal | 75 | 9 | 0 | 379.30 |
| 4'LÜ GANYAN | Altılı Ayşe | 42 | 3 | 0 | 394.18 |
| 4'LÜ GANYAN | Kuponcu Kemal | 42 | 3 | 0 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 50 | 2 | 0 | 742.50 |
| 5'Lİ GANYAN | Kuponcu Kemal | 50 | 4 | 0 | 2,639.99 |
| 7'Lİ GANYAN | Altılı Ayşe | 13 | 1 | 0 | 3,964.20 |
| 7'Lİ GANYAN | Kuponcu Kemal | 13 | 0 | 0 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 33 | 1 | 0 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 33 | 1 | 0 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 150 | 20 | 0 | 180.30 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 91 | 0 | 0 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 55 | 1 | 0 | 2,011.57 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 55 | 3 | 0 | 89.99 |
