.class Lcom/sifrekaydedici/app/MainActivity$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity;->cb(Ljava/lang/String;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/sifrekaydedici/app/MainActivity;

.field final synthetic val$code:Ljava/lang/String;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 106
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$1;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$1;->val$code:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 108
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$1;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$1;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iget-object v0, v0, Lcom/sifrekaydedici/app/MainActivity;->web:Landroid/webkit/WebView;
    iget-object v1, p0, Lcom/sifrekaydedici/app/MainActivity$1;->val$code:Ljava/lang/String;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
  :L0
  .line 109
    return-void
.end method
