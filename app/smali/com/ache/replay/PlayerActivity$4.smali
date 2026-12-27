.class Lcom/ache/replay/PlayerActivity$4;
.super Landroid/widget/LinearLayout;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/PlayerActivity;->clips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 217
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity$4;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity$4;->y:F

    .line 218
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/ache/replay/PlayerActivity$4;->x:F

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v3, 0x2a

    invoke-virtual {v2, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/ache/replay/PlayerActivity$4;->x:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/ache/replay/PlayerActivity$4;->y:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    return v1

    .line 219
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
