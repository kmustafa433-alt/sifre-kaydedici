.class public Lcom/sifrekaydedici/app/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/sifrekaydedici/app/MainActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "Bridge"
.end annotation

.field final synthetic this$0:Lcom/sifrekaydedici/app/MainActivity;

.method public constructor <init>(Lcom/sifrekaydedici/app/MainActivity;)V
  .registers 2
  .prologue
  .line 253
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bioAvailable()Z
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 2
  :L0
  .prologue
  .line 280
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v0 }, Lcom/sifrekaydedici/app/MainActivity;->bioSupported()Z
  :L1
    move-result v0
  :L2
    return v0
  :L3
    move-exception v0
    const/4 v0, 0
    goto :L2
.end method

.method public bioClear()V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 2
  .prologue
  .line 287
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v0 }, Lcom/sifrekaydedici/app/MainActivity;->clearBio()V
    return-void
.end method

.method public bioEnroll(Ljava/lang/String;)V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 4
  .prologue
  .line 291
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;
    invoke-direct { v1, p0, p1 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$2;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 317
    return-void
.end method

.method public bioEnrolled()Z
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 3
  .prologue
  .line 284
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->prefs:Landroid/content/SharedPreferences;
    const-string v1, "bio_ct"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public bioUnlock()V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 3
  .prologue
  .line 321
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;
    invoke-direct { v1, p0 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$3;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 353
    return-void
.end method

.method public copySecret(Ljava/lang/String;I)V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 5
  .prologue
  .line 357
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;
    invoke-direct { v1, p0, p1, p2 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;I)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 386
    return-void
.end method

.method public httpGet(Ljava/lang/String;Ljava/lang/String;)V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 8
  .prologue
    const/4 v2, 0
  .line 416
  .line 417
    sget-object v3, Lcom/sifrekaydedici/app/MainActivity;->ALLOWED:[Ljava/lang/String;
    array-length v4, v3
    move v1, v2
    move v0, v2
  :L0
    if-ge v1, v4, :L2
    aget-object v2, v3, v1
    invoke-virtual { p1, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
    const/4 v0, 1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 418
    if-nez v0, :L4
  .line 419
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "err:forbidden"
    invoke-virtual { v0, p2, v1 }, Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 437
    return-void
  :L4
  .line 422
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;
    invoke-direct { v1, p0, p1, p2 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$6;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 436
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
    goto :L3
.end method

.method public pickFile()V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 3
  .prologue
  .line 400
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$5;
    invoke-direct { v1, p0 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$5;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 412
    return-void
.end method

.method public saveFile(Ljava/lang/String;Ljava/lang/String;)Z
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 391
    const-string v0, "[^A-Za-z0-9._-]"
    const-string v1, "_"
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 392
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v1, v0, p2 }, Lcom/sifrekaydedici/app/MainActivity;->writeDownload(Ljava/lang/String;Ljava/lang/String;)Z
  :L1
    move-result v0
  :L2
  .line 394
    return v0
  :L3
  .line 393
    move-exception v0
  .line 394
    const/4 v0, 0
    goto :L2
.end method

.method public setBars(Ljava/lang/String;Z)V
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 5
  .prologue
  .line 259
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    new-instance v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;
    invoke-direct { v1, p0, p1, p2 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;Z)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 276
    return-void
.end method

.method public version()I
  .annotation runtime Landroid/webkit/JavascriptInterface;
  .end annotation
  .registers 2
  .prologue
  .line 255
    const/4 v0, 5
    return v0
.end method
