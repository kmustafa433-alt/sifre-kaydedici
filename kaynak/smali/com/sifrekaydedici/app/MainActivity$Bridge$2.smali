.class Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->bioEnroll(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.field final synthetic val$pw:Ljava/lang/String;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 291
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->val$pw:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 294
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/sifrekaydedici/app/MainActivity;->getKey(Z)Ljavax/crypto/SecretKey;
    move-result-object v0
  .line 295
    const-string v1, "AES/GCM/NoPadding"
    invoke-static { v1 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v1
  .line 296
    const/4 v2, 1
    invoke-virtual { v1, v2, v0 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 297
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v2, "Parmak iziyle a\u00e7may\u0131 etkinle\u015ftir"
    new-instance v3, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;
    invoke-direct { v3, p0 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$2;)V
    invoke-virtual { v0, v1, v2, v3 }, Lcom/sifrekaydedici/app/MainActivity;->prompt(Ljavax/crypto/Cipher;Ljava/lang/String;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
  :L1
  .line 315
    return-void
  :L2
  .line 311
    move-exception v0
  .line 312
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v1 }, Lcom/sifrekaydedici/app/MainActivity;->clearBio()V
  .line 313
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v2, "bioEnroll"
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
    goto :L1
.end method
