.class Lcom/ache/replay/PlayerActivity$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PlayerActivity.java"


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

    .line 265
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 268
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->toggle()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/ache/replay/PlayerActivity;->downX:F

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, v0, Lcom/ache/replay/PlayerActivity;->downY:F

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 4

    .line 270
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 271
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget p1, p1, Lcom/ache/replay/PlayerActivity;->downX:F

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3fd47ae147ae147bL    # 0.32

    cmpl-double p1, v0, v2

    if-lez p1, :cond_1

    const-wide v2, 0x3fe5c28f5c28f5c3L    # 0.68

    cmpg-double p1, v0, v2

    if-gez p1, :cond_1

    return-void

    .line 272
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->running:Z

    iput-boolean v0, p1, Lcom/ache/replay/PlayerActivity;->wasRunning:Z

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ache/replay/PlayerActivity;->holding:Z

    iput-boolean v1, p1, Lcom/ache/replay/PlayerActivity;->running:Z

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/ache/replay/PlayerActivity;->armed:Z

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget p1, p1, Lcom/ache/replay/PlayerActivity;->position:I

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v1, v1, Lcom/ache/replay/PlayerActivity;->duration:I

    if-lt p1, v1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1, v0}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    :cond_2
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->apply()V

    .line 273
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->holding:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->hintHold()V

    .line 274
    :cond_3
    return-void

    .line 270
    :cond_4
    :goto_0
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 267
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->dead:Z

    const/4 v0, 0x1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$3;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->show()V

    :cond_2
    :goto_0
    return v0
.end method
