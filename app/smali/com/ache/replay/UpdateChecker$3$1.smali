.class Lcom/ache/replay/UpdateChecker$3$1;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/UpdateChecker$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/UpdateChecker$3;


# direct methods
.method constructor <init>(Lcom/ache/replay/UpdateChecker$3;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$3$1;->this$0:Lcom/ache/replay/UpdateChecker$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 187
    :try_start_0
    move v0, p2
    iget-object p1, p0, Lcom/ache/replay/UpdateChecker$3$1;->this$0:Lcom/ache/replay/UpdateChecker$3;

    iget-object p1, p1, Lcom/ache/replay/UpdateChecker$3;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$3$1;->this$0:Lcom/ache/replay/UpdateChecker$3;

    iget-object v1, v1, Lcom/ache/replay/UpdateChecker$3;->val$strOptString2:Ljava/lang/String;
    const/4 p2, -0x3
    if-ne v0, p2, :download_url
    const-string v1, "http://pan.n8w.cn/down/huilu"
    :download_url
    new-instance p2, Landroid/content/Intent;
    const-string v0, "android.intent.action.VIEW"

    .line 188
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 187
    invoke-static {p1, p2}, Lcom/ache/replay/BrowserDownload;->open(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_0

    .line 189
    :catchall_0
    move-exception p1

    .line 191
    :goto_0
    return-void
.end method
