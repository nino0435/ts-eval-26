# KenterAt (kenterat.com) ile KENTER karşılaştırması

Tarih: 2026-12-13. Kaynaklar: kenterat.com ana sayfa, bulten, simulasyon, kuponlar, vip sayfaları (metin olarak okundu; tablo ve canlı AGF alanları sayfada "yükleniyor" olarak geldi, bu yüzden dinamik veriler doğrulanamadı). Kendi sitemiz: `site/index.html`, `site/app.js`, `site/coupon_math.js`, `site/kilavuz.html`.

## Rakibin öne çıkan özellikleri
- Yarış bülteni: AGF, KGS, son 6 yarış, kompozit skor, simülasyon yüzdesi.
- Canlı AGF / "akıllı para" radarı: erken AGF ile canlı AGF arasındaki ani para akışı.
- "Bombacı Mülayim" simülasyonu: 10.000 iterasyon iddiası (bazı sayfalarda 1.000).
- Kuponlar: altılı ganyan, banko, çifte; kupon yayını 12:00.
- "Gizli güç / komiser raporu" radarı ve "Şans Çarkı" (VIP).
- Bildirimler: koşuya 15 dk kala para akışı alarmı, SMS ve push.
- Mobil uygulama (App Store / Google Play / APK butonları).
- Fiyat: haftalık 250 TL, aylık 750 TL, 90 günlük 1.850 TL. İndirim kodu alanı var.

## Bizim öne çıkan özelliklerimiz
- **Kupon kurucu** (`app.js`, `coupon_math.js`): tek/çok ayaklı kupon, her ayakta banko ve "hepsi" kilidi, misli (1x–10x), çifte, sıralı üçlü, plan modları (tekli, 2'li, 3'lü, kademeli).
- **Sanal kasa ve limit yönetimi** (`renderWalletBar`, `openWalletModal`): bakiye, harcama limitleri (gün/hafta/ay/yıl) ve üye yönetimi. Rakipte karşılığı görünmüyor.
- **Karne** (`renderPersonasScorecard`, `Karnem`): kayıtlı kuponların ✓/✗/Bekliyor/İptal takibi. Rakipte "Tutan 6'lı" alanları boş görünüyor.
- **Değer fırsatları** açık kuralla çalışıyor: model %8 ve üstü, AGF'nin en az 1,5 katı (`kilavuz.html`). Kural şeffaf.
- **Bülten sıralaması** model veya at numarasına göre (`bultenSort`).
- **Giriş**: Google, Apple ve e-posta (şifreli). Rakipte telefon + SMS var, ancak sayfada "123456" test kodu açıkça yazılı ve "herhangi bir numara girebilir" deniyor.
- **Hesap yönetimi**: profil, şifre değiştirme, hesap silme, onay kaydı (`TERMS_VERSION`, `readConsent`). Rakipte bu sayfalar görünmedi.
- **Yasal sayfalar**: `gizlilik.html`, `kosullar.html`, `iletisim.html`, `kilavuz.html`. Rakipte gizlilik, koşullar, iade ve iletişim sayfaları okunan sayfalarda bulunamadı.
- **Fiyat şeffaflığı**: `index.html`'de haftalık ~119 TL, aylık ~279 TL, yıllık ~1.899 TL ve 3 gün ücretsiz deneme. Aylık fiyat rakipten ~%63 daha düşük. (Bu rakamlar kaynak koddan okundu; canlı fiyatla ayrıca doğrulanmalı.)
- **Tutarlılık**: rakipte uygulama adı (KENTERAT PRO / KENTERAT AI), isabet yüzdeleri ve iterasyon sayısı sayfalar arasında tutarsız. Bizde bu incelemede benzer bir tutarsızlık görmedim, ama tam tarama yapılmadı.

## Eksiklerimiz (rakipte var, bizde açıkça görünmüyor)
1. **Canlı para akışı / AGF değişim radarı.** Erken ve canlı AGF karşılaştırması yok.
2. **Simülasyon.** Koşu olasılığını Monte Carlo ile gösteren bir bölüm yok; yalnızca model yüzdesi var.
3. **Bildirimler.** Koşu öncesi alarm, SMS veya push bildirimi sitede görünmedi (bu incelemede kontrol edilmedi, doğrulanmalı).
4. **Mobil uygulama vitrini.** Repoda `mobile/` var ama sitede mağaza bağlantısı yok. Mağazada yayın durumu bu raporda doğrulanmadı.
5. **Kompozit skor.** Tek bir birleşik skor yerine model %, AGF ve oran ayrı gösteriliyor; kullanıcı için tek bakışta karar vermeyi zorlaştırabilir.
6. **Gamification / topluluk.** Şans çarkı, rozet, sıralama tablosu gibi bir unsur yok.
7. **Canlı yayın bilgisi.** Rakipte Ankara, İzmir, Diyarbakır için koşu sayısı ve pist (kum/çim) bilgisi ana sayfada; bizde bu bilgi açıkça görünmüyor.
8. **Gizli güç / komiser raporu.** Rakipte iddia edilen bir özellik; bizde yok. Bu özelliğin doğruluğu tartışmalı olduğu için eklenmesi önerilmez.

## Rakibin zayıf noktaları (bizim avantajımız)
- Veri iddialarının kanıtı yok: sonuç alanları "-", "resmi TJK sonuçlarına göre doğrulanmış" ifadesine karşılık gösterilen sayı yok.
- İsabet yüzdeleri sayfalar arasında tutarsız (%80, %81,4, %88,5, %91,2).
- Test kodu ("123456") ve "herhangi bir numara" ifadesi güvenlik açığı izlenimi veriyor.
- Yasal bilgi eksik (gizlilik, koşullar, iade, iletişim). Bu bahis ilgisi taşıyan bir sitede ciddi risk.
- Bahis yönlendirici dil ("mutlak banko garantileyin", "kazanma şansınızı katlayın") ile tek satırlık "bahis oynatma sitesi değildir" uyarısı çelişiyor.
- Mobil uygulama düğmeleri mağaza yerine VIP sayfasına gidiyor.

## Dikkat: marka adı çakışması
Bizim sayfanın başlığı da **"KENTER"**, rakipte **"KENTERAT / KenterAt"**. İsimler çok yakın ve aynı alanda (at yarışı tahmin) faaliyet gösteriyorlar. Kullanıcı karışıklığı ve marka riski var. Bu konu hukuki değerlendirme gerektirir; burada yalnızca işaret ediyorum.

## Öneri öncelik sırası
1. Yasal sayfaların (gizlilik, koşullar, iade, iletişim) ve bahis dışı uyarının tamamlanması, zaten var olanların güncellenmesi.
2. Marka adı çakışmasının değerlendirilmesi.
3. Canlı AGF değişim göstergesi (en yüksek değerli eksik).
4. Bildirimler (koşu öncesi alarm).
5. Basit bir simülasyon bölümü: yalnızca model yüzdesinden türetilen olasılık aralığı, ayrı bir "iddia" değil.

## Doğrulanamayanlar
- Rakibin dinamik verileri (bülten tablosu, canlı AGF, skorlar).
- Rakibin mobil uygulamasının mağazada olup olmadığı.
- Bizim sitede bildirim ve canlı AGF'nin olup olmadığının tam taraması (yalnızca `app.js` fonksiyon listesi ve anahtar kelime aramasıyla kontrol edildi).
