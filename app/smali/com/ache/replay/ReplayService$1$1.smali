.class Lcom/ache/replay/ReplayService$1$1;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService$1;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/ReplayService$1;

.field final synthetic val$dmNew:Landroid/util/DisplayMetrics;

.field final synthetic val$iNewH:I

.field final synthetic val$iNewW:I


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService$1;IILandroid/util/DisplayMetrics;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iput p2, p0, Lcom/ache/replay/ReplayService$1$1;->val$iNewW:I

    iput p3, p0, Lcom/ache/replay/ReplayService$1$1;->val$iNewH:I

    iput-object p4, p0, Lcom/ache/replay/ReplayService$1$1;->val$dmNew:Landroid/util/DisplayMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 133
    const-wide/16 v0, 0x50

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 140
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/Settings;->isRotateKeep(Landroid/content/Context;)Z

    move-result v0

    .line 141
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$600(Lcom/ache/replay/ReplayService;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 142
    :goto_0
    iget-object v3, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v3, v3, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v3, v1}, Lcom/ache/replay/ReplayService;->access$702(Lcom/ache/replay/ReplayService;Z)Z

    .line 143
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v1}, Lcom/ache/replay/ReplayService;->releaseVideoPipeline()V

    .line 144
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1}, Lcom/ache/replay/ReplayService;->access$800(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 145
    :try_start_1
    iget-object v3, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v3, v3, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v3}, Lcom/ache/replay/ReplayService;->access$800(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 146
    iget-object v3, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v3, v3, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5}, Lcom/ache/replay/ReplayService;->access$902(Lcom/ache/replay/ReplayService;J)J

    .line 147
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 148
    :try_start_2
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1}, Lcom/ache/replay/ReplayService;->access$1000(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;

    move-result-object v1

    monitor-enter v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 149
    :try_start_3
    iget-object v3, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v3, v3, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v3}, Lcom/ache/replay/ReplayService;->access$1000(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 150
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 154
    :try_start_4
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1}, Lcom/ache/replay/ReplayService;->access$1100(Lcom/ache/replay/ReplayService;)Lcom/ache/replay/FrameSpool;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 155
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v1}, Lcom/ache/replay/ReplayService;->access$1100(Lcom/ache/replay/ReplayService;)Lcom/ache/replay/FrameSpool;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ache/replay/FrameSpool;->clear()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 158
    :cond_1
    goto :goto_1

    .line 157
    :catchall_0
    move-exception v1

    .line 159
    :goto_1
    :try_start_5
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    iget v3, p0, Lcom/ache/replay/ReplayService$1$1;->val$iNewW:I

    invoke-static {v1, v3}, Lcom/ache/replay/ReplayService;->access$302(Lcom/ache/replay/ReplayService;I)I

    .line 160
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    iget v3, p0, Lcom/ache/replay/ReplayService$1$1;->val$iNewH:I

    invoke-static {v1, v3}, Lcom/ache/replay/ReplayService;->access$402(Lcom/ache/replay/ReplayService;I)I

    .line 161
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    iget-object v3, p0, Lcom/ache/replay/ReplayService$1$1;->val$dmNew:Landroid/util/DisplayMetrics;

    invoke-virtual {v1, v3}, Lcom/ache/replay/ReplayService;->setupVideoPipeline(Landroid/util/DisplayMetrics;)V

    .line 162
    iget-object v1, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v1, v1, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    if-eqz v0, :cond_2

    .line 163
    const-string v0, "\u5c4f\u5e55\u5df2\u65cb\u8f6c \u00b7 \u524d\u6bb5\u5df2\u5b58\u597d"

    goto :goto_2

    .line 164
    :cond_2
    const-string v0, "\u5c4f\u5e55\u5df2\u65cb\u8f6c \u00b7 \u5f55\u5236\u7ee7\u7eed"

    .line 162
    :goto_2
    invoke-virtual {v1, v0}, Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V

    .line 165
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0, v2}, Lcom/ache/replay/ReplayService;->access$202(Lcom/ache/replay/ReplayService;Z)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 170
    goto :goto_3

    .line 150
    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 147
    :catchall_2
    move-exception v0

    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 166
    :catchall_3
    move-exception v0

    .line 167
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    const-string v1, "此设备无法在转屏后继续录制。请重新开始回录。"

    invoke-virtual {v0, v1}, Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0, v2}, Lcom/ache/replay/ReplayService;->access$202(Lcom/ache/replay/ReplayService;Z)Z

    .line 169
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1$1;->this$1:Lcom/ache/replay/ReplayService$1;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v0}, Lcom/ache/replay/ReplayService;->stopSelf()V

    .line 171
    :goto_3
    return-void
.end method
