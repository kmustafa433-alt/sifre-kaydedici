.class Lcom/sifrekaydedici/app/MainActivity$Bridge$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->httpGet(Ljava/lang/String;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 422
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->val$url:Ljava/lang/String;
    iput-object p3, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->val$id:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L1
  .registers 6
  :L0
  .prologue
  .line 425
    new-instance v0, Ljava/net/URL;
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->val$url:Ljava/lang/String;
    invoke-direct { v0, v1 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
  .line 426
    const/16 v1, 15000
    invoke-virtual { v0, v1 }, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
  .line 427
    const/16 v1, 30000
    invoke-virtual { v0, v1 }, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
  .line 428
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
  .line 429
    invoke-virtual { v0 }, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v1
  .line 430
    const/16 v2, 200
    if-eq v1, v2, :L3
    new-instance v0, Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "HTTP "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 432
    move-exception v0
  .line 433
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->val$id:Ljava/lang/String;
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
  :L2
  .line 435
    return-void
  :L3
  .line 431
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;->val$id:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "ok:"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v0
    invoke-static { v0 }, Lcom/sifrekaydedici/app/MainActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  :L4
    goto :L2
.end method
