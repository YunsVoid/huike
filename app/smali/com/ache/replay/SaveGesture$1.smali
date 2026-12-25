.class Lcom/ache/replay/SaveGesture$1;
.super Ljava/lang/Object;
.source "SaveGesture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/SaveGesture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SaveGesture;


# direct methods
.method constructor <init>(Lcom/ache/replay/SaveGesture;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/ache/replay/SaveGesture$1;->this$0:Lcom/ache/replay/SaveGesture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/ache/replay/SaveGesture$1;->this$0:Lcom/ache/replay/SaveGesture;

    invoke-static {v0}, Lcom/ache/replay/SaveGesture;->access$000(Lcom/ache/replay/SaveGesture;)Lcom/ache/replay/WindowBoundary;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/SaveGesture$1;->this$0:Lcom/ache/replay/SaveGesture;

    invoke-static {v0}, Lcom/ache/replay/SaveGesture;->access$000(Lcom/ache/replay/SaveGesture;)Lcom/ache/replay/WindowBoundary;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/SaveGesture$1;->this$0:Lcom/ache/replay/SaveGesture;

    invoke-static {v0}, Lcom/ache/replay/SaveGesture;->access$100(Lcom/ache/replay/SaveGesture;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
