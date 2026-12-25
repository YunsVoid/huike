.class Lcom/ache/replay/GameWatchService$1;
.super Ljava/lang/Object;
.source "GameWatchService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/GameWatchService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameWatchService;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameWatchService;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 41
    nop

    .line 43
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-virtual {v1}, Lcom/ache/replay/GameWatchService;->selfCheck()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 44
    if-nez v1, :cond_0

    .line 46
    :try_start_1
    iget-object v2, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v2}, Lcom/ache/replay/GameTag;->currentGame(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    goto :goto_0

    .line 47
    :catchall_0
    move-exception v2

    .line 52
    :cond_0
    :goto_0
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_1

    .line 50
    :catchall_1
    move-exception v1

    .line 51
    move-object v1, v0

    .line 53
    :goto_1
    nop

    .line 54
    nop

    .line 55
    iget-object v2, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v2}, Lcom/ache/replay/GameWatchService;->access$000(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 56
    iget-object v2, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v2}, Lcom/ache/replay/GameWatchService;->access$000(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/ache/replay/GameWatchService$1$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/ache/replay/GameWatchService$1$1;-><init>(Lcom/ache/replay/GameWatchService$1;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 63
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v0}, Lcom/ache/replay/GameWatchService;->access$100(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 64
    iget-object v0, p0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v0}, Lcom/ache/replay/GameWatchService;->access$100(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    :cond_2
    return-void
.end method
