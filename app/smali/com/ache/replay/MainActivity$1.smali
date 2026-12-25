.class Lcom/ache/replay/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/MainActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/ache/replay/MainActivity$1;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 45
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/MainActivity$1;->this$0:Lcom/ache/replay/MainActivity;

    invoke-static {v1}, Lcom/ache/replay/MainActivity;->access$000(Lcom/ache/replay/MainActivity;)Z

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/ache/replay/ReplayService;->lastSaveAt()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ache/replay/MainActivity$1;->this$0:Lcom/ache/replay/MainActivity;

    invoke-static {v2}, Lcom/ache/replay/MainActivity;->access$100(Lcom/ache/replay/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/MainActivity$1;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {v0}, Lcom/ache/replay/MainActivity;->refreshDynamic()V

    .line 48
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/MainActivity$1;->this$0:Lcom/ache/replay/MainActivity;

    invoke-static {v0}, Lcom/ache/replay/MainActivity;->access$200(Lcom/ache/replay/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 49
    return-void
.end method
