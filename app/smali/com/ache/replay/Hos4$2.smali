.class Lcom/ache/replay/Hos4$2;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->m3NavRail(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cls:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 845
    iput-object p1, p0, Lcom/ache/replay/Hos4$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/ache/replay/Hos4$2;->val$cls:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 849
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/Hos4$2;->val$context:Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v1, p0, Lcom/ache/replay/Hos4$2;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/ache/replay/Hos4$2;->val$cls:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 851
    goto :goto_0

    .line 850
    :catchall_0
    move-exception p1

    .line 852
    :goto_0
    return-void
.end method
