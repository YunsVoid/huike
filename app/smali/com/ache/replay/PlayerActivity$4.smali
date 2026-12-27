.class Lcom/ache/replay/PlayerActivity$4;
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

    .line 282
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 293
    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1, p2}, Lcom/ache/replay/PlayerActivity;->requestPreview(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1, p2}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 284
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ache/replay/PlayerActivity;->drag:Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v1, v1, Lcom/ache/replay/PlayerActivity;->running:Z

    iput-boolean v1, v0, Lcom/ache/replay/PlayerActivity;->resumeAfterDrag:Z

    .line 286
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0}, Lcom/ache/replay/PlayerActivity;->resetPreviewRequests()V

    .line 287
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v2, v2, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/PlayerActivity$Info;

    .line 288
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, v2, Lcom/ache/replay/PlayerActivity;->warmPreview:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->warmPreview:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    if-nez v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    iget-object v0, v0, Lcom/ache/replay/PlayerActivity$Info;->cover:Landroid/graphics/Bitmap;

    :goto_0
    invoke-virtual {v1, v0}, Lcom/ache/replay/PlayerActivity;->displayPreview(Landroid/graphics/Bitmap;)V

    .line 289
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 290
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 291
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerActivity;->requestPreview(I)V

    .line 292
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 294
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->cancellingSeek:Z

    invoke-virtual {p1, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    return-void
.end method
