.class Lcom/ache/replay/ReplayService$16;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1892
    iput-object p1, p0, Lcom/ache/replay/ReplayService$16;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$16;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1895
    iget-object v0, p0, Lcom/ache/replay/ReplayService$16;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v0}, Lcom/ache/replay/ReplayService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/ReplayService$16;->val$str:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1896
    return-void
.end method
