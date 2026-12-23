.class public Lcom/sifrekaydedici/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/sifrekaydedici/app/MainActivity$Bridge;,
    Lcom/sifrekaydedici/app/MainActivity$BioDone;
  }
.end annotation

.field final static ALLOWED:[Ljava/lang/String;

.field final static KEY_ALIAS:Ljava/lang/String; = "sk_bio_key"

.field final static NATIVE_VERSION:I = 5

.field final static REQ_PICK:I = 41

.field bioCancel:Landroid/os/CancellationSignal;

.field clipClear:Ljava/lang/Runnable;

.field prefs:Landroid/content/SharedPreferences;

.field ui:Landroid/os/Handler;

.field web:Landroid/webkit/WebView;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 53
    const/4 v0, 2
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "https://raw.githubusercontent.com/kmustafa433-alt/sifre-kaydedici/"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "https://cdn.jsdelivr.net/gh/kmustafa433-alt/sifre-kaydedici"
    aput-object v2, v0, v1
    sput-object v0, Lcom/sifrekaydedici/app/MainActivity;->ALLOWED:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 49
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method static readAll(Ljava/io/InputStream;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 5
  .prologue
  .line 226
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 227
    const/16 v1, 8192
    new-array v1, v1, [B
  :L0
  .line 229
    invoke-virtual { p0, v1 }, Ljava/io/InputStream;->read([B)I
    move-result v2
    if-lez v2, :L1
    const/4 v3, 0
    invoke-virtual { v0, v1, v3, v2 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L0
  :L1
  .line 230
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  .line 231
    new-instance v1, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v0
    const-string v2, "UTF-8"
    invoke-direct { v1, v0, v2 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    return-object v1
.end method

.method bioSupported()Z
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    if-ge v0, v3, :L1
  :L0
  .line 120
    return v2
  :L1
  .line 116
    const-string v0, "biometric"
    invoke-virtual { p0, v0 }, Lcom/sifrekaydedici/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/biometrics/BiometricManager;
  .line 117
    if-eqz v0, :L0
  .line 118
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 30
    if-lt v3, v4, :L4
  .line 119
    const/16 v3, 15
    invoke-virtual { v0, v3 }, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate(I)I
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L2
    move v2, v0
    goto :L0
  :L3
    move v0, v2
    goto :L2
  :L4
  .line 120
    invoke-virtual { v0 }, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate()I
    move-result v0
    if-nez v0, :L6
  :L5
    move v2, v1
    goto :L0
  :L6
    move v1, v2
    goto :L5
.end method

.method cb(Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 105
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "window.__nativeCb&&__nativeCb("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p1 }, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ","
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p2 }, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 106
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v2, Lcom/sifrekaydedici/app/MainActivity$1;
    invoke-direct { v2, p0, v0 }, Lcom/sifrekaydedici/app/MainActivity$1;-><init>(Lcom/sifrekaydedici/app/MainActivity;Ljava/lang/String;)V
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 111
    return-void
.end method

.method clearBio()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 145
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "bio_ct"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "bio_iv"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L0
  .line 147
    const-string v0, "AndroidKeyStore"
    invoke-static { v0 }, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;
    move-result-object v0
  .line 148
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V
  .line 149
    const-string v1, "sk_bio_key"
    invoke-virtual { v0, v1 }, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    const-string v1, "sk_bio_key"
    invoke-virtual { v0, v1 }, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
  :L1
  .line 151
    return-void
  :L2
  .line 150
    move-exception v0
    goto :L1
.end method

.method getKey(Z)Ljavax/crypto/SecretKey;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 7
  .prologue
    const/4 v0, 0
    const/4 v4, 0
    const/4 v3, 1
  .line 124
    const-string v1, "AndroidKeyStore"
    invoke-static { v1 }, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;
    move-result-object v1
  .line 125
    invoke-virtual { v1, v0 }, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V
  .line 126
    const-string v2, "sk_bio_key"
    invoke-virtual { v1, v2 }, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
  .line 127
    if-nez p1, :L1
    const-string v2, "sk_bio_key"
    invoke-virtual { v1, v2, v0 }, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;
    move-result-object v0
    check-cast v0, Ljavax/crypto/SecretKey;
  :L0
  .line 141
    return-object v0
  :L1
  .line 128
    const-string v0, "sk_bio_key"
    invoke-virtual { v1, v0 }, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
  :L2
  .line 130
    new-instance v0, Landroid/security/keystore/KeyGenParameterSpec$Builder;
    const-string v1, "sk_bio_key"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V
    new-array v1, v3, [Ljava/lang/String;
    const-string v2, "GCM"
    aput-object v2, v1, v4
  .line 132
    invoke-virtual { v0, v1 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
    new-array v1, v3, [Ljava/lang/String;
    const-string v2, "NoPadding"
    aput-object v2, v1, v4
  .line 133
    invoke-virtual { v0, v1 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
    const/16 v1, 256
  .line 134
    invoke-virtual { v0, v1 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
  .line 135
    invoke-virtual { v0, v3 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUserAuthenticationRequired(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
  .line 136
    invoke-virtual { v0, v3 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setInvalidatedByBiometricEnrollment(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
  .line 137
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 30
    if-lt v1, v2, :L3
  .line 138
    const/4 v1, 2
    invoke-virtual { v0, v4, v1 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUserAuthenticationParameters(II)Landroid/security/keystore/KeyGenParameterSpec$Builder;
  :L3
  .line 139
    const-string v1, "AES"
    const-string v2, "AndroidKeyStore"
    invoke-static { v1, v2 }, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;
    move-result-object v1
  .line 140
    invoke-virtual { v0 }, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V
  .line 141
    invoke-virtual { v1 }, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;
    move-result-object v0
    goto :L0
  :L4
  .line 129
    if-nez p1, :L2
    goto :L0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L4
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L4
  .registers 8
  .prologue
  .line 236
    invoke-super { p0, p1, p2, p3 }, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
  .line 237
    const/16 v0, 41
    if-eq p1, v0, :L1
  :L0
  .line 250
    return-void
  :L1
  .line 238
    const/4 v0, -1
    if-ne p2, v0, :L2
    if-eqz p3, :L2
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :L3
  :L2
  .line 239
    const-string v0, "pickFile"
    const-string v1, "err:cancel"
    invoke-virtual { p0, v0, v1 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
    goto :L0
  :L3
  .line 243
    invoke-virtual { p0 }, Lcom/sifrekaydedici/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 244
    invoke-static { v0 }, Lcom/sifrekaydedici/app/MainActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object v0
  .line 245
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    const v2, 20000000
    if-le v1, v2, :L5
    new-instance v0, Ljava/lang/Exception;
    const-string v1, "Dosya \u00e7ok b\u00fcy\u00fck"
    invoke-direct { v0, v1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
  .line 247
    move-exception v0
  .line 248
    const-string v1, "pickFile"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "err:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v1, v0 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
    goto :L0
  :L5
  .line 246
    const-string v1, "pickFile"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "ok:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v1, v0 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  :L6
    goto :L0
.end method

.method public onBackPressed()V
  .registers 2
  .prologue
  .line 88
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { v0 }, Landroid/webkit/WebView;->canGoBack()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { v0 }, Landroid/webkit/WebView;->goBack()V
  :L0
  .line 90
    return-void
  :L1
  .line 89
    invoke-super { p0 }, Landroid/app/Activity;->onBackPressed()V
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 6
  .prologue
    const/16 v3, 8192
    const/4 v2, 1
  .line 66
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 67
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
  .line 68
    const-string v0, "sk"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/sifrekaydedici/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
  .line 69
    invoke-virtual { p0 }, Lcom/sifrekaydedici/app/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
  .line 70
    invoke-virtual { v0, v3, v3 }, Landroid/view/Window;->setFlags(II)V
  .line 71
    const v1, -15789803
  .line 72
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 73
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 74
    new-instance v0, Landroid/webkit/WebView;
    invoke-direct { v0, p0 }, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
  .line 75
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->setBackgroundColor(I)V
  .line 76
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { v0 }, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v0
  .line 77
    invoke-virtual { v0, v2 }, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
  .line 78
    invoke-virtual { v0, v2 }, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
  .line 79
    invoke-virtual { v0, v2 }, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V
  .line 80
    const/16 v1, 100
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setTextZoom(I)V
  .line 81
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;
    invoke-direct { v1, p0 }, Lcom/sifrekaydedici/app/MainActivity$Bridge;-><init>(Lcom/sifrekaydedici/app/MainActivity;)V
    const-string v2, "Native"
    invoke-virtual { v0, v1, v2 }, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
  .line 82
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    const-string v1, "file:///android_asset/index.html"
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
  .line 83
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { p0, v0 }, Lcom/sifrekaydedici/app/MainActivity;->setContentView(Landroid/view/View;)V
  .line 84
    return-void
.end method

.method protected onStart()V
  .registers 4
  .prologue
  .line 100
    invoke-super { p0 }, Landroid/app/Activity;->onStart()V
  .line 101
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    const-string v1, "window.onAppShow&&onAppShow()"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
  :L0
  .line 102
    return-void
.end method

.method protected onStop()V
  .registers 4
  .prologue
  .line 94
    invoke-super { p0 }, Landroid/app/Activity;->onStop()V
  .line 95
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    const-string v1, "window.onAppHide&&onAppHide()"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
  :L0
  .line 96
    return-void
.end method

.method prompt(Ljavax/crypto/Cipher;Ljava/lang/String;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
  .registers 9
  .prologue
  .line 154
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;
    invoke-direct { v0, p0 }, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "\u015eifre Kaydedici"
  .line 155
    invoke-virtual { v0, v1 }, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;
    move-result-object v0
  .line 156
    invoke-virtual { v0, p2 }, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;
    move-result-object v0
    const-string v1, "Ana \u015fifreyi kullan"
  .line 157
    invoke-virtual { p0 }, Lcom/sifrekaydedici/app/MainActivity;->getMainExecutor()Ljava/util/concurrent/Executor;
    move-result-object v2
    new-instance v3, Lcom/sifrekaydedici/app/MainActivity$2;
    invoke-direct { v3, p0, p3 }, Lcom/sifrekaydedici/app/MainActivity$2;-><init>(Lcom/sifrekaydedici/app/MainActivity;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
    invoke-virtual { v0, v1, v2, v3 }, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;
    move-result-object v0
  .line 162
    invoke-virtual { v0 }, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;
    move-result-object v0
  .line 163
    new-instance v1, Landroid/os/CancellationSignal;
    invoke-direct { v1 }, Landroid/os/CancellationSignal;-><init>()V
    iput-object v1, p0, Lcom/sifrekaydedici/app/MainActivity;->bioCancel:Landroid/os/CancellationSignal;
  .line 164
    new-instance v1, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;
    invoke-direct { v1, p1 }, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;-><init>(Ljavax/crypto/Cipher;)V
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity;->bioCancel:Landroid/os/CancellationSignal;
    invoke-virtual { p0 }, Lcom/sifrekaydedici/app/MainActivity;->getMainExecutor()Ljava/util/concurrent/Executor;
    move-result-object v3
    new-instance v4, Lcom/sifrekaydedici/app/MainActivity$3;
    invoke-direct { v4, p0, p3 }, Lcom/sifrekaydedici/app/MainActivity$3;-><init>(Lcom/sifrekaydedici/app/MainActivity;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
  .line 180
    return-void
.end method

.method writeDownload(Ljava/lang/String;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 13
  .prologue
    const/4 v5, 0
    const/4 v7, 1
    const/4 v6, 0
  .line 189
    const-string v0, "UTF-8"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v8
  .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L6
  .line 191
    invoke-virtual { p0 }, Lcom/sifrekaydedici/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
  .line 192
    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
  .line 193
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "/SifreKaydedici/"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
  .line 195
    new-array v2, v7, [Ljava/lang/String;
    const-string v3, "_id"
    aput-object v3, v2, v6
    const-string v3, "_display_name=? AND relative_path=?"
    const/4 v4, 2
    new-array v4, v4, [Ljava/lang/String;
    aput-object p1, v4, v6
    aput-object v9, v4, v7
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
  .line 198
    if-eqz v2, :L8
  .line 199
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v3
    if-eqz v3, :L0
    invoke-interface { v2, v6 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v3
    invoke-static { v1, v3 }, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v5
  :L0
  .line 200
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
    move-object v2, v5
  :L1
  .line 202
    if-nez v2, :L7
  .line 203
    new-instance v2, Landroid/content/ContentValues;
    invoke-direct { v2 }, Landroid/content/ContentValues;-><init>()V
  .line 204
    const-string v3, "_display_name"
    invoke-virtual { v2, v3, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 205
    const-string v3, "mime_type"
    const-string v4, "text/plain"
    invoke-virtual { v2, v3, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 206
    const-string v3, "relative_path"
    invoke-virtual { v2, v3, v9 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 207
    invoke-virtual { v0, v1, v2 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v1
  :L2
  .line 209
    if-nez v1, :L4
    move v0, v6
  :L3
  .line 221
    return v0
  :L4
  .line 210
    const-string v2, "wt"
    invoke-virtual { v0, v1, v2 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v0
  .line 211
    if-nez v0, :L5
    move v0, v6
    goto :L3
  :L5
  .line 212
    invoke-virtual { v0, v8 }, Ljava/io/OutputStream;->write([B)V
  .line 213
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
    move v0, v7
  .line 214
    goto :L3
  :L6
  .line 216
    new-instance v0, Ljava/io/File;
    invoke-virtual { p0, v5 }, Lcom/sifrekaydedici/app/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
    const-string v2, "SifreKaydedici"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 217
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
  .line 218
    new-instance v1, Ljava/io/FileOutputStream;
    new-instance v2, Ljava/io/File;
    invoke-direct { v2, v0, p1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-direct { v1, v2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  .line 219
    invoke-virtual { v1, v8 }, Ljava/io/FileOutputStream;->write([B)V
  .line 220
    invoke-virtual { v1 }, Ljava/io/FileOutputStream;->close()V
    move v0, v7
  .line 221
    goto :L3
  :L7
    move-object v1, v2
    goto :L2
  :L8
    move-object v2, v5
    goto :L1
.end method
