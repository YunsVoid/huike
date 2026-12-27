.class Lcom/ache/replay/PlayerActivity$3;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/PlayerActivity;->setupGestures()V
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

    .line 159
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 161
    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1, p2}, Lcom/ache/replay/PlayerActivity;->requestPreview(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1, p2}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ache/replay/PlayerActivity;->drag:Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v1}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v1

    iput v1, v0, Lcom/ache/replay/PlayerActivity;->dragStart:I

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerActivity;->requestPreview(I)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 162
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    return-void
.end method
