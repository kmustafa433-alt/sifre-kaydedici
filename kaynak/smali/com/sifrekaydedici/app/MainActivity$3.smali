.class Lcom/sifrekaydedici/app/MainActivity$3;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity;->prompt(Ljavax/crypto/Cipher;Ljava/lang/String;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/sifrekaydedici/app/MainActivity;

.field final synthetic val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
  .registers 3
  .prologue
  .line 165
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$3;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$3;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    invoke-direct { p0 }, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V
    return-void
.end method

.method public onAuthenticationError(ILjava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 177
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$3;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    const/16 v0, 10
    if-eq p1, v0, :L0
    const/4 v0, 5
    if-ne p1, v0, :L2
  :L0
    const-string v0, "cancel"
  :L1
    invoke-interface { v1, v0 }, Lcom/sifrekaydedici/app/MainActivity$BioDone;->fail(Ljava/lang/String;)V
  .line 178
    return-void
  :L2
  .line 177
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L1
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 169
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$3;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    invoke-virtual { p1 }, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;->getCryptoObject()Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;->getCipher()Ljavax/crypto/Cipher;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/sifrekaydedici/app/MainActivity$BioDone;->ok(Ljavax/crypto/Cipher;)V
  :L1
  .line 173
    return-void
  :L2
  .line 170
    move-exception v0
  .line 171
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$3;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v0 }, Lcom/sifrekaydedici/app/MainActivity$BioDone;->fail(Ljava/lang/String;)V
    goto :L1
.end method
