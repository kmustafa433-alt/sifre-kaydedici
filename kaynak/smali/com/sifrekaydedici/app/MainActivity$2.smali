.class Lcom/sifrekaydedici/app/MainActivity$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/sifrekaydedici/app/MainActivity;->prompt(Ljavax/crypto/Cipher;Ljava/lang/String;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/sifrekaydedici/app/MainActivity;

.field final synthetic val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;

.method constructor <init>(Lcom/sifrekaydedici/app/MainActivity;Lcom/sifrekaydedici/app/MainActivity$BioDone;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 157
    iput-object p1, p0, Lcom/sifrekaydedici/app/MainActivity$2;->this$0:Lcom/sifrekaydedici/app/MainActivity;
    iput-object p2, p0, Lcom/sifrekaydedici/app/MainActivity$2;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 5
  .prologue
  .line 159
    iget-object v0, p0, Lcom/sifrekaydedici/app/MainActivity$2;->val$done:Lcom/sifrekaydedici/app/MainActivity$BioDone;
    const-string v1, "cancel"
    invoke-interface { v0, v1 }, Lcom/sifrekaydedici/app/MainActivity$BioDone;->fail(Ljava/lang/String;)V
  .line 160
    return-void
.end method
