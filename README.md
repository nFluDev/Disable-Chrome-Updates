# 🛑 Google Yazılım Güncellemelerini macOS'ta Devre Dışı Bırakın

Bu basit shell script'i, **macOS'ta Google Yazılım Güncellemesi'ni kalıcı olarak devre dışı bırakır**. Script, `GoogleSoftwareUpdate` klasörlerinin içeriğini siler ve izinlerini kilitler, böylece Google uygulamaları bu güncelleme servisini yeniden kuramaz veya güncelleyemez.

-----

## 🔧 Script Ne Yapar?

  * Hem sistem (`/Library`) hem de kullanıcı (`~/Library`) dizinlerindeki `GoogleSoftwareUpdate` klasörlerinin içindeki tüm dosyaları ve klasörleri siler.
  * Bu klasörlerin sahipliğini **`nobody:nogroup`** olarak değiştirir.
  * Hiçbir kullanıcı veya sürecin bu klasörlere erişememesi, okuyamaması veya yazamaması için tüm izinleri (`000`) kaldırır.
  * Aynı kısıtlamaları, her iki dizindeki üst klasör olan `Google` klasörlerine de uygular.

Bu işlem, Chrome, Google Drive gibi Google uygulamalarının arka planda otomatik güncelleyiciyi çalıştırmasını etkili bir şekilde engeller.

-----

## ▶️ Nasıl Çalıştırılır (macOS)

Ekstra dosya indirmeye veya klonlamaya gerek yok. Sadece **Terminal**'i açın ve aşağıdaki komutlardan birini çalıştırın:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/nFluDev/Disable-Chrome-Updates/main/ChromeDoNotUpdateAnymore.sh)"
```

Veya

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/nFluDev/Disable-Chrome-Updates/main/ChromeDoNotUpdateAnymore.sh)"
```

-----

## ⚠️ Önemli Notlar

  * Script, sistem genelindeki değişiklikler için `sudo` yetkisi gerektirir. Sizden parolanız istenecek.
  * Eğer Google güncellemelerini tekrar etkinleştirmek isterseniz, klasör sahipliğini ve izinlerini elle geri yüklemeniz gerekir (örneğin: `sudo chown root:wheel /Library/Google && sudo chmod 755 /Library/Google`).
  * Script'i çalıştırmadan önce içeriğini gözden geçirmeniz tavsiye edilir.
  * **macOS Catalina ve üzeri sürümlerde test edilmiştir.**

-----

## ✅ Örnek Çıktı

Script başarıyla tamamlandığında, aşağıdaki gibi bir çıktı görmelisiniz:

```
🔹 Cleaning /Library/Google/GoogleSoftwareUpdate...
🔹 Cleaning ~/Library/Google/GoogleSoftwareUpdate...
🔹 Changing ownership and permissions...
✅ Google Software Update has been disabled.
```