# Şifre Kaydedici

Kişisel Android şifre kasası. Şifreler telefonda AES-256-GCM ile şifrelenir; bu depoda **hiçbir şifre yoktur**, sadece uygulama kodu bulunur.

- `index.html` + `version.json`: uygulama içi güncellemenin indirdiği dosyalar
- `apk/`: kurulum dosyası
- `kaynak/`: APK kaynağı (apktool projesi). `kaynak/java/` Android kodu (Java); derlenip `kaynak/smali/` içine baksmali ile konur.
- `araclar/yayinla.sh`: yeni güncelleme yayınlama

Yeni güncelleme: `kaynak/assets/index.html` düzenle → `araclar/yayinla.sh "1.2" "notlar"` → commit + push.
APK derleme: `java -jar apktool.jar b kaynak -o u.apk && java -jar uber-apk-signer.jar -a u.apk` (aynı debug imzası ile).
Not: Uygulamanın güvenlik politikası yalnızca raw.githubusercontent.com'a bağlantıya izin verir.

Java derleme: `javac -source 8 -target 8 -bootclasspath android.jar (API 30)` → `d2j-jar2dex` → `d2j-baksmali` → `kaynak/smali/`.
Android köprüsü (`window.Native`): parmak izi, güvenli pano, dosya yedeği, httpGet (yalnızca bu depo).
