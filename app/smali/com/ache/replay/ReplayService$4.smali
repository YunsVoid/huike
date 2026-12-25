.class Lcom/ache/replay/ReplayService$4;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ReplayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->startCapture(ILandroid/content/Intent;)V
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

    .line 355
    iput-object p1, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 8

    .line 362
    const-string v0, "x"

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    .line 363
    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x100000

    div-long/2addr v2, v4

    .line 364
    invoke-virtual {v1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v6

    div-long/2addr v6, v4

    .line 365
    iget-object v1, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u26a0 \u6295\u5c4f\u4f1a\u8bdd\u88ab\u7cfb\u7edf\u505c\u6b62\uff08onStop\uff09\u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    .line 366
    invoke-static {v5}, Lcom/ache/replay/ReplayService;->access$1300(Lcom/ache/replay/ReplayService;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v5}, Lcom/ache/replay/ReplayService;->access$1400(Lcom/ache/replay/ReplayService;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " @"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    .line 367
    invoke-static {v5}, Lcom/ache/replay/ReplayService;->access$1500(Lcom/ache/replay/ReplayService;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "fps \u00b7 \u5806\u5360\u7528 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 365
    invoke-static {v1, v2}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    goto :goto_0

    .line 369
    :catchall_0
    move-exception v1

    .line 371
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/ache/replay/ReplayService;->access$002(Lcom/ache/replay/ReplayService;Z)Z

    .line 372
    iget-object v1, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1}, Lcom/ache/replay/ReplayService;->access$100(Lcom/ache/replay/ReplayService;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 373
    return-void

    .line 379
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    const-string v3, "系统已停止录屏"

    const/4 v4, 0x0

    const/16 v5, -0x6595

    const-wide/16 v6, 0x7d0

    .line 379
    invoke-static/range {v2 .. v7}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 385
    goto :goto_1

    .line 384
    :catchall_1
    move-exception v0

    .line 388
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$500(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/ReplayService$4$1;

    invoke-direct {v1, p0}, Lcom/ache/replay/ReplayService$4$1;-><init>(Lcom/ache/replay/ReplayService$4;)V

    const-wide/16 v2, 0xdac

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 396
    goto :goto_2

    .line 394
    :catchall_2
    move-exception v0

    .line 395
    iget-object v0, p0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v0}, Lcom/ache/replay/ReplayService;->stopSelf()V

    .line 397
    :goto_2
    return-void
.end method
