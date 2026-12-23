.class Lcom/sifrekaydedici/app/MainActivity$Bridge$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->pickFile()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;)V
  .registers 2
  .prologue
  .line 400
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$5;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 403
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 404
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
  .line 405
    const-string v1, "*/*"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
  .line 406
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$5;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const/16 v2, 41
    invoke-virtual { v1, v0, v2 }, Lcom/sifrekaydedici/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
  :L1
  .line 410
    return-void
  :L2
  .line 407
    move-exception v0
  .line 408
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$5;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v2, "pickFile"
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
