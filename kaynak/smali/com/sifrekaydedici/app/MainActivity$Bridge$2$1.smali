.class Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;
.super Ljava/lang/Object;
.implements Lcom/sifrekaydedici/app/MainActivity$BioDone;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$2;)V
  .registers 2
  .prologue
  .line 297
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public fail(Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 307
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v0 }, Lcom/sifrekaydedici/app/MainActivity;->clearBio()V
  .line 308
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioEnroll"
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
  .line 309
    return-void
.end method

.method public ok(Ljavax/crypto/Cipher;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 6
  .prologue
    const/4 v3, 2
  .line 299
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->val$pw:Ljava/lang/String;
    const-string v1, "UTF-8"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v0
  .line 300
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-interface { v1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "bio_ct"
  .line 301
    invoke-static { v0, v3 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "bio_iv"
  .line 302
    invoke-virtual { p1 }, Ljavax/crypto/Cipher;->getIV()[B
    move-result-object v2
    invoke-static { v2, v3 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
  .line 303
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 304
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "bioEnroll"
    const-string v2, "ok"
    invoke-virtual { v0, v1, v2 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  .line 305
    return-void
.end method
