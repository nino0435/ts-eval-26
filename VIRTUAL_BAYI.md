# Sanal Bayi — Canlı Kumarbaz Defteri

> Gerçek para yok. 15 kumarbaz (`docs/KUMARBAZ_BULGULAR.md`), yedi paralel izde: **Track A-v7/v8/v9/v10** kapanışa yakın AGF + ilgili canlı model (`v7_tcjp`, `v8_an`, `v9_kssb`, `v10_hlb`), **Track B / B-v10** sabah erken AGF + `fund_06` / `v10_hlb` (B-v10 3 Aralık 2026'da eklendi), **C-canlı** her koşudan önce `v10_hlb` ile tekil koşu tavsiyesi (altılı/çifte yok, Bitik günde ilk 6 koşu; 3 Aralık 2026'da eklendi). Kasa 10.000 TL; ganyan/plase/ikili/sıralı/üçlü/çifte bahis 50 TL, Altılı Ayşe/Kuponcu Kemal'in kupon maliyeti değişken (en çok 200 TL). Kurallar `ganyan/kumarbaz_personas.py`'de, geriye dönük simülasyonla birebir aynı. A izlerinde altılı yalnız ilk ayak saatine kadarki veriyle kurulur (Altılı Ayşe bu yüzden oynayamaz); sonraki ayakların kapanış verisiyle kurulmuş eski A izi kuponları sayılmaz. **Not:** `v7`/`v8`/`v9` izleri `v10` ve `fund_06`'dan sonra eklendiği için kasa yanında sonuçlanan bahis sayısı da karşılaştırılmalıdır. Bitik Bilal (kaybedince bahis ikiye katlanır) ve Stratejik Selin (çeyrek Kelly) bahis tutarını sonuçlanma sırasına göre belirler; bekleyen bahislerde tutar henüz belli değildir (gösterilen 50 TL yer tutucudur). Selin'in Kelly'nin elediği bahisleri "Boş" sütununa düşer.


## Model Bazlı Kasa Özeti (TL — sonuçlanan bahis)

| Kumarbaz | A-v7 | A-v8 | A-v9 | A-v10 | B-sabah | B-v10 | C-canlı |
|---|---:|---:|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 (72) | 8,330 (72) | 8,330 (72) | 8,362 (76) | 8,638 (79) | 9,108 (63) | 6,820 (247) |
| Cesur Cemal | 10,600 (72) | 10,600 (72) | 10,600 (72) | 10,400 (76) | 9,218 (79) | 9,612 (64) | 4,792 (224) |
| Bitik Bilal | 18,244 (98) | 18,244 (98) | 18,244 (98) | 18,400 (104) | 0 (10) | 0 (29) | 23,792 (96) |
| Mantıklı Mehmet | 8,625 (76) | 8,625 (76) | 8,710 (76) | 8,850 (84) | 8,658 (84) | 9,075 (64) | 5,705 (247) |
| Değerci Deniz | 10,918 (27) | 10,965 (30) | 10,238 (33) | 10,952 (39) | 11,785 (125) | 11,698 (44) | 11,052 (37) |
| Stratejik Selin | 10,255 (27) | 9,803 (30) | 9,376 (33) | 10,068 (38) | 15,930 (98) | 11,546 (44) | 10,370 (37) |
| Plase Pınar | 9,670 (40) | 9,662 (39) | 9,742 (41) | 9,578 (43) | 9,770 (43) | 9,788 (40) | 9,365 (165) |
| Dengeli Derya | 10,745 (15) | 10,408 (17) | 9,735 (21) | 9,908 (23) | 9,622 (85) | 9,915 (24) | 10,008 (21) |
| İkili İlhan | 9,558 (62) | 9,548 (62) | 9,462 (62) | 9,522 (70) | 8,648 (70) | 9,835 (52) | 8,020 (233) |
| Sıralı Sibel | 9,962 (76) | 10,125 (76) | 10,322 (76) | 9,685 (84) | 10,800 (84) | 9,330 (64) | 6,325 (247) |
| Üçlü Ümit | 10,347 (53) | 10,297 (54) | 9,761 (55) | 9,884 (62) | 9,245 (59) | 9,092 (38) | 8,100 (135) |
| Çifte Çağla | 8,575 (76) | 8,325 (76) | 8,510 (76) | 8,500 (84) | 7,742 (84) | 8,548 (64) | 10,000 (0) |
| Rastgele Remzi | 9,875 (76) | 9,875 (76) | 9,875 (76) | 10,550 (84) | 10,572 (80) | 9,342 (61) | 2,048 (244) |
| Altılı Ayşe | 10,000 (0) | 10,000 (0) | 10,000 (0) | 10,000 (0) | 14,060 (20) | 5,299 (29) | 10,000 (0) |
| Kuponcu Kemal | 8,537 (15) | 8,537 (15) | 8,537 (15) | 8,537 (15) | 7,209 (19) | 5,203 (30) | 10,000 (0) |

## Track A-v7 (kapanış + v7_tcjp)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 | 72 | 34.7% | 0 | 0 |
| Cesur Cemal | 10,600 | 72 | 11.1% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,625 | 76 | 39.5% | 0 | 0 |
| Değerci Deniz | 10,918 | 27 | 22.2% | 0 | 0 |
| Stratejik Selin | 10,255 | 27 | 22.2% | 0 | 0 |
| Plase Pınar | 9,670 | 40 | 65.0% | 0 | 36 |
| Dengeli Derya | 10,745 | 15 | 40.0% | 0 | 12 |
| İkili İlhan | 9,558 | 62 | 22.6% | 0 | 14 |
| Sıralı Sibel | 9,962 | 76 | 18.4% | 0 | 0 |
| Üçlü Ümit | 10,347 | 53 | 22.6% | 0 | 23 |
| Çifte Çağla | 8,575 | 76 | 13.2% | 0 | 0 |
| Rastgele Remzi | 9,875 | 76 | 18.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,537 | 15 | 13.3% | 1 | 0 |

## Track A-v8 (kapanış + v8_an)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 | 72 | 34.7% | 0 | 0 |
| Cesur Cemal | 10,600 | 72 | 11.1% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,625 | 76 | 39.5% | 0 | 0 |
| Değerci Deniz | 10,965 | 30 | 20.0% | 0 | 0 |
| Stratejik Selin | 9,803 | 30 | 20.0% | 0 | 0 |
| Plase Pınar | 9,662 | 39 | 64.1% | 0 | 37 |
| Dengeli Derya | 10,408 | 17 | 29.4% | 0 | 13 |
| İkili İlhan | 9,548 | 62 | 22.6% | 0 | 14 |
| Sıralı Sibel | 10,125 | 76 | 17.1% | 0 | 0 |
| Üçlü Ümit | 10,297 | 54 | 22.2% | 0 | 22 |
| Çifte Çağla | 8,325 | 76 | 11.8% | 0 | 0 |
| Rastgele Remzi | 9,875 | 76 | 18.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,537 | 15 | 13.3% | 1 | 0 |

## Track A-v9 (kapanış + v9_kssb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,330 | 72 | 34.7% | 0 | 0 |
| Cesur Cemal | 10,600 | 72 | 11.1% | 0 | 0 |
| Bitik Bilal | 18,244 | 98 | 36.7% | 0 | 0 |
| Mantıklı Mehmet | 8,710 | 76 | 40.8% | 0 | 0 |
| Değerci Deniz | 10,238 | 33 | 18.2% | 0 | 0 |
| Stratejik Selin | 9,376 | 33 | 18.2% | 0 | 0 |
| Plase Pınar | 9,742 | 41 | 68.3% | 0 | 35 |
| Dengeli Derya | 9,735 | 21 | 23.8% | 0 | 12 |
| İkili İlhan | 9,462 | 62 | 22.6% | 0 | 14 |
| Sıralı Sibel | 10,322 | 76 | 18.4% | 0 | 0 |
| Üçlü Ümit | 9,761 | 55 | 18.2% | 0 | 21 |
| Çifte Çağla | 8,510 | 76 | 13.2% | 0 | 0 |
| Rastgele Remzi | 9,875 | 76 | 18.4% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,537 | 15 | 13.3% | 1 | 0 |

## Track A-v10 (kapanış + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,362 | 76 | 36.8% | 0 | 0 |
| Cesur Cemal | 10,400 | 76 | 10.5% | 0 | 0 |
| Bitik Bilal | 18,400 | 104 | 37.5% | 0 | 0 |
| Mantıklı Mehmet | 8,850 | 84 | 44.0% | 0 | 0 |
| Değerci Deniz | 10,952 | 39 | 23.1% | 0 | 0 |
| Stratejik Selin | 10,068 | 38 | 23.7% | 0 | 0 |
| Plase Pınar | 9,578 | 43 | 65.1% | 0 | 41 |
| Dengeli Derya | 9,908 | 23 | 30.4% | 0 | 16 |
| İkili İlhan | 9,522 | 70 | 22.9% | 0 | 14 |
| Sıralı Sibel | 9,685 | 84 | 16.7% | 0 | 0 |
| Üçlü Ümit | 9,884 | 62 | 19.4% | 0 | 22 |
| Çifte Çağla | 8,500 | 84 | 14.3% | 0 | 0 |
| Rastgele Remzi | 10,550 | 84 | 19.0% | 0 | 0 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 8,537 | 15 | 13.3% | 1 | 0 |

## Track B (sabah + fund_06)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 8,638 | 79 | 32.9% | 4 | 1 |
| Cesur Cemal | 9,218 | 79 | 10.1% | 4 | 1 |
| Bitik Bilal | 0 | 10 | 20.0% | 6 | 105 |
| Mantıklı Mehmet | 8,658 | 84 | 38.1% | 4 | 0 |
| Değerci Deniz | 11,785 | 125 | 17.6% | 6 | 1 |
| Stratejik Selin | 15,930 | 98 | 18.4% | 6 | 22 |
| Plase Pınar | 9,770 | 43 | 65.1% | 4 | 41 |
| Dengeli Derya | 9,622 | 85 | 27.1% | 6 | 41 |
| İkili İlhan | 8,648 | 70 | 15.7% | 4 | 14 |
| Sıralı Sibel | 10,800 | 84 | 17.9% | 4 | 0 |
| Üçlü Ümit | 9,245 | 59 | 13.6% | 4 | 25 |
| Çifte Çağla | 7,742 | 84 | 10.7% | 4 | 0 |
| Rastgele Remzi | 10,572 | 80 | 18.8% | 4 | 4 |
| Altılı Ayşe | 14,060 | 20 | 5.0% | 1 | 0 |
| Kuponcu Kemal | 7,209 | 19 | 5.3% | 2 | 0 |

## Track B-v10 (sabah + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 9,108 | 63 | 36.5% | 4 | 1 |
| Cesur Cemal | 9,612 | 64 | 10.9% | 4 | 0 |
| Bitik Bilal | 0 | 29 | 27.6% | 6 | 62 |
| Mantıklı Mehmet | 9,075 | 64 | 37.5% | 4 | 0 |
| Değerci Deniz | 11,698 | 44 | 25.0% | 2 | 0 |
| Stratejik Selin | 11,546 | 44 | 25.0% | 2 | 0 |
| Plase Pınar | 9,788 | 40 | 60.0% | 4 | 24 |
| Dengeli Derya | 9,915 | 24 | 37.5% | 2 | 20 |
| İkili İlhan | 9,835 | 52 | 17.3% | 4 | 12 |
| Sıralı Sibel | 9,330 | 64 | 12.5% | 4 | 0 |
| Üçlü Ümit | 9,092 | 38 | 13.2% | 4 | 26 |
| Çifte Çağla | 8,548 | 64 | 9.4% | 4 | 0 |
| Rastgele Remzi | 9,342 | 61 | 18.0% | 4 | 3 |
| Altılı Ayşe | 5,299 | 29 | 3.4% | 2 | 0 |
| Kuponcu Kemal | 5,203 | 30 | 3.3% | 1 | 0 |

## Track C (canlı + v10_hlb)

| Kumarbaz | Kasa (TL) | Sonuçlanan | İsabet | Bekleyen | Boş (oynanmamış) |
|---|---:|---:|---:|---:|---:|
| Temkinli Tarık | 6,820 | 247 | 31.2% | 0 | 0 |
| Cesur Cemal | 4,792 | 224 | 4.9% | 0 | 1 |
| Bitik Bilal | 23,792 | 96 | 35.4% | 0 | 0 |
| Mantıklı Mehmet | 5,705 | 247 | 28.7% | 0 | 0 |
| Değerci Deniz | 11,052 | 37 | 24.3% | 0 | 0 |
| Stratejik Selin | 10,370 | 37 | 24.3% | 0 | 0 |
| Plase Pınar | 9,365 | 165 | 49.1% | 0 | 82 |
| Dengeli Derya | 10,008 | 21 | 33.3% | 0 | 16 |
| İkili İlhan | 8,020 | 233 | 14.2% | 0 | 14 |
| Sıralı Sibel | 6,325 | 247 | 8.1% | 0 | 0 |
| Üçlü Ümit | 8,100 | 135 | 9.6% | 0 | 112 |
| Çifte Çağla | 10,000 | 0 | — | 0 | 0 |
| Rastgele Remzi | 2,048 | 244 | 7.0% | 0 | 3 |
| Altılı Ayşe | 10,000 | 0 | — | 0 | 0 |
| Kuponcu Kemal | 10,000 | 0 | — | 0 | 0 |

## Diğer bahis türleri (Track B-v10; kasaya yazılmaz)

| Tür | Kumarbaz | Sonuçlanan | Tutan | Bekleyen | Tutanların resmî ikramiye toplamı (TL) |
|---|---|---:|---:|---:|---:|
| 3'LÜ GANYAN | Altılı Ayşe | 56 | 6 | 2 | 238.60 |
| 3'LÜ GANYAN | Kuponcu Kemal | 56 | 6 | 2 | 238.60 |
| 4'LÜ GANYAN | Altılı Ayşe | 32 | 2 | 1 | 183.83 |
| 4'LÜ GANYAN | Kuponcu Kemal | 32 | 3 | 1 | 907.10 |
| 5'Lİ GANYAN | Altılı Ayşe | 40 | 1 | 1 | 205.20 |
| 5'Lİ GANYAN | Kuponcu Kemal | 40 | 3 | 1 | 2,102.69 |
| 7'Lİ GANYAN | Altılı Ayşe | 7 | 0 | 1 | 0.00 |
| 7'Lİ GANYAN | Kuponcu Kemal | 7 | 0 | 1 | 0.00 |
| 7'Lİ PLASE | Altılı Ayşe | 24 | 1 | 1 | 58.50 |
| 7'Lİ PLASE | Kuponcu Kemal | 24 | 1 | 1 | 58.50 |
| PLASE İKİLİ | İkili İlhan | 117 | 16 | 4 | 124.30 |
| SIRALI 5 Lİ BAHİS | Sıralı Sibel | 72 | 0 | 3 | 0.00 |
| TABELA BAHİS | Üçlü Ümit | 43 | 0 | 1 | 0.00 |
| TABELA BAHİS SIRASIZ | Üçlü Ümit | 43 | 1 | 1 | 19.12 |
