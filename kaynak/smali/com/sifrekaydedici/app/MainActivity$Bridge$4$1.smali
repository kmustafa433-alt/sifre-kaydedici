.class Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$4;

.field final synthetic val$cm:Landroid/content/ClipboardManager;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge$4;Landroid/content/ClipboardManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 368
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$4;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->val$cm:Landroid/content/ClipboardManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L5
  .registers 5
  .prologue
    const/16 v3, 28
  :L0
  .line 371
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->val$cm:Landroid/content/ClipboardManager;
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;
    move-result-object v0
  .line 372
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/content/ClipData;->getItemCount()I
    move-result v1
    if-eqz v1, :L1
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->this$2:Lcom/sifrekaydedici/app/MainActivity$Bridge$4;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge$4;->val$text:Ljava/lang/String;
    const/4 v2, 0
  .line 373
    invoke-virtual { v0, v2 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 374
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v3, :L3
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->val$cm:Landroid/content/ClipboardManager;
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->clearPrimaryClip()V
  :L2
  .line 380
    return-void
  :L3
  .line 375
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->val$cm:Landroid/content/ClipboardManager;
    const-string v1, ""
    const-string v2, ""
    invoke-static { v1, v2 }, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
  :L4
    goto :L2
  :L5
  .line 377
    move-exception v0
  .line 378
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v3, :L2
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$4$1;->val$cm:Landroid/content/ClipboardManager;
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->clearPrimaryClip()V
    goto :L2
.end method
