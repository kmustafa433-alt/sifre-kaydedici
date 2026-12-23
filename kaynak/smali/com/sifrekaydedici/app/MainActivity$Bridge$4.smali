.class Lcom/sifrekaydedici/app/MainActivity$Bridge$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->copySecret(Ljava/lang/String;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.field final synthetic val$clearSec:I

.field final synthetic val$text:Ljava/lang/String;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 357
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$text:Ljava/lang/String;
    iput p3, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$clearSec:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 359
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    const-string v1, "clipboard"
    invoke-virtual { v0, v1 }, Lcom/sifrekaydedici/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ClipboardManager;
  .line 360
    if-nez v0, :L1
  :L0
  .line 384
    return-void
  :L1
  .line 361
    const-string v1, "\u015eifre Kaydedici"
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$text:Ljava/lang/String;
    invoke-static { v1, v2 }, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v1
  .line 362
    new-instance v2, Landroid/os/PersistableBundle;
    invoke-direct { v2 }, Landroid/os/PersistableBundle;-><init>()V
  .line 363
    const-string v3, "android.content.extra.IS_SENSITIVE"
    const/4 v4, 1
    invoke-virtual { v2, v3, v4 }, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V
  .line 364
    invoke-virtual { v1 }, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V
  .line 365
    invoke-virtual { v0, v1 }, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
  .line 366
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity;->clipClear:Ljava/lang/Runnable;
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity;->clipClear:Ljava/lang/Runnable;
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  :L2
  .line 367
    iget v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$clearSec:I
    if-lez v1, :L0
  .line 368
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    new-instance v2, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;
    invoke-direct { v2, p0, v0 }, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;-><init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$4;Landroid/content/ClipboardManager;)V
    iput-object v2, v1, Lcom/sifrekaydedici/app/MainActivity;->clipClear:Ljava/lang/Runnable;
  .line 382
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->ui:Landroid/os/Handler;
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity;->clipClear:Ljava/lang/Runnable;
    iget v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$clearSec:I
    int-to-long v2, v2
    const-wide/16 v4, 1000
    mul-long/2addr v2, v4
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
