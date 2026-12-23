.class Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;
.super Ljava/lang/Object;
.implements Lcom/sifrekaydedici/app/MainActivity$BioDone;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$3;

.field final synthetic val$ctb:[B

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$3;[B)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 340
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$3;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;->val$ctb:[B
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public fail(Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 345
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$3;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioUnlock"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "err:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  .line 346
    return-void
.end method

.method public ok(Ljavax/crypto/Cipher;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 8
  .prologue
  .line 342
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$3;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioUnlock"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "ok:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    new-instance v3, Ljava/lang/String;
    iget-object v4, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$3$1;->val$ctb:[B
    invoke-virtual { p1, v4 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v4
    const-string v5, "UTF-8"
    invoke-direct { v3, v4, v5 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  .line 343
    return-void
.end method
