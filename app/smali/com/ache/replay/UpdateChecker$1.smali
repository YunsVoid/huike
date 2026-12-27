.class Lcom/ache/replay/UpdateChecker$1;
.super Landroid/text/style/ClickableSpan;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/UpdateChecker;->message(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)Ljava/lang/CharSequence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/UpdateChecker;

.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$1;->this$0:Lcom/ache/replay/UpdateChecker;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 166
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/UpdateChecker$1;->val$a:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://qm.qq.com/q/uchzisa2iI"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    goto :goto_0

    .line 167
    :catch_0
    move-exception p1

    .line 168
    iget-object p1, p0, Lcom/ache/replay/UpdateChecker$1;->val$a:Landroid/app/Activity;

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u4ea4\u6d41\u7fa4\uff0c\u8bf7\u68c0\u67e5 QQ \u6216\u6d4f\u89c8\u5668\u662f\u5426\u53ef\u7528"

    invoke-static {p1, v0}, Lcom/ache/replay/UpdateChecker;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 170
    :goto_0
    return-void
.end method
