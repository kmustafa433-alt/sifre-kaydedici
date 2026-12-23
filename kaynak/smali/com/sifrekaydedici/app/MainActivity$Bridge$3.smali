.class Lcom/sifrekaydedici/app/MainActivity$Bridge$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->bioUnlock()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;)V
  .registers 2
  .prologue
  .line 321
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L8
  .catch Landroid/security/keystore/KeyPermanentlyInvalidatedException; { :L5 .. :L6 } :L9
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L8
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L8
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L8
  .registers 9
  :L0
  .prologue
  .line 324
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/sifrekaydedici/app/MainActivity;->getKey(Z)Ljavax/crypto/SecretKey;
    move-result-object v0
  .line 325
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
    const-string v2, "bio_ct"
    const/4 v3, 0
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
    const-string v3, "bio_iv"
    const/4 v4, 0
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 326
    if-eqz v0, :L1
    if-eqz v1, :L1
    if-nez v2, :L3
  :L1
  .line 327
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v0 }, Lcom/sifrekaydedici/app/MainActivity;->clearBio()V
  .line 328
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioUnlock"
    const-string v2, "err:invalid"
    invoke-virtual { v0, v1, v2 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 351
    return-void
  :L3
  .line 331
    const/4 v3, 2
    invoke-static { v1, v3 }, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v1
  .line 332
    const-string v3, "AES/GCM/NoPadding"
    invoke-static { v3 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
  :L4
    move-result-object v3
  .line 334
    const/4 v4, 2
  :L5
    new-instance v5, Ljavax/crypto/spec/GCMParameterSpec;
    const/16 v6, 128
    const/4 v7, 2
    invoke-static { v2, v7 }, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    invoke-direct { v5, v6, v2 }, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V
    invoke-virtual { v3, v4, v0, v5 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
  :L6
  .line 340
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v2, "Kasay\u0131 a\u00e7mak i\u00e7in parmak izini okut"
    new-instance v4, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;
    invoke-direct { v4, p0, v1 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$3;[B)V
    invoke-virtual { v0, v3, v2, v4 }, Lcom/sifrekaydedici/app/MainActivity;->prompt(Ljavax/crypto/Cipher;Ljava/lang/String;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
  :L7
    goto :L2
  :L8
  .line 348
    move-exception v0
  .line 349
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v2, "bioUnlock"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "err:"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L9
  .line 335
    move-exception v0
  :L10
  .line 336
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v0 }, Lcom/sifrekaydedici/app/MainActivity;->clearBio()V
  .line 337
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioUnlock"
    const-string v2, "err:invalid"
    invoke-virtual { v0, v1, v2 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  :L11
    goto :L2
.end method
