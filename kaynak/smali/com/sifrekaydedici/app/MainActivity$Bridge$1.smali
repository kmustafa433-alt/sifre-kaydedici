.class Lcom/sifrekaydedici/app/MainActivity$Bridge$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity$Bridge;->setBars(Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;

.field final synthetic val$hex:Ljava/lang/String;

.field final synthetic val$light:Z

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity$Bridge;Ljava/lang/String;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 259
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->val$hex:Ljava/lang/String;
    iput-boolean p3, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->val$light:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 5
  :L0
  .prologue
  .line 262
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->val$hex:Ljava/lang/String;
    invoke-static { v0 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
  .line 263
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v1, v1, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    invoke-virtual { v1 }, Lcom/sifrekaydedici/app/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v1
  .line 264
    invoke-virtual { v1, v0 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 265
    invoke-virtual { v1, v0 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 266
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v2, :L1
    iget-object v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->this$1:Lcom/sifrekaydedici/app/MainActivity$Bridge;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity$Bridge;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v2, v2, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual { v2, v0 }, Landroid/webkit/WebView;->setBackgroundColor(I)V
  :L1
  .line 267
    const/4 v0, 0
  .line 268
    iget-boolean v2, p0, Lcom/sifrekaydedici/app/MainActivity$Bridge$1;->val$light:Z
    if-eqz v2, :L2
  .line 269
    const/16 v0, 8192
  .line 270
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 26
    if-lt v2, v3, :L2
    const/16 v0, 8208
  :L2
  .line 272
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
  :L3
  .line 274
    return-void
  :L4
  .line 273
    move-exception v0
    goto :L3
.end method
