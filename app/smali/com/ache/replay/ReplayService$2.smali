.class Lcom/ache/replay/ReplayService$2;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/ReplayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 245
    iget-object v0, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$000(Lcom/ache/replay/ReplayService;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 247
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/GameTag;->detect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 248
    if-eqz v0, :cond_0

    .line 249
    iget-object v1, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1, v0}, Lcom/ache/replay/ReplayService;->access$1202(Lcom/ache/replay/ReplayService;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    :cond_0
    goto :goto_0

    .line 251
    :catchall_0
    move-exception v0

    .line 253
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$500(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$000(Lcom/ache/replay/ReplayService;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 254
    iget-object v0, p0, Lcom/ache/replay/ReplayService$2;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$500(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 257
    :cond_1
    return-void
.end method
