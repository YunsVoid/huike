.class Lcom/ache/replay/PlayerActivity$1;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 132
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v1}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ache/replay/PlayerActivity;->progress(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
