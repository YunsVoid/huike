.class Lcom/ache/replay/PlayerActivity$5;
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
.field canSwipe:Z

.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;

.field final synthetic val$cap:I

.field final synthetic val$landscape:Z

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;IZ)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$5;->this$0:Lcom/ache/replay/PlayerActivity;

    iput p3, p0, Lcom/ache/replay/PlayerActivity$5;->val$cap:I

    iput-boolean p4, p0, Lcom/ache/replay/PlayerActivity$5;->val$landscape:Z

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 427
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity$5;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity$5;->y:F

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity$5;->val$landscape:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$5;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ache/replay/PlayerActivity$5;->y:F

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$5;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, v2, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getTop()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity$5;->canSwipe:Z

    .line 430
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/ache/replay/PlayerActivity$5;->x:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/ache/replay/PlayerActivity$5;->y:F

    sub-float/2addr v2, v3

    .line 431
    iget-boolean v3, p0, Lcom/ache/replay/PlayerActivity$5;->val$landscape:Z

    if-eqz v3, :cond_3

    move v3, v0

    goto :goto_2

    :cond_3
    move v3, v2

    :goto_2
    iget-boolean v4, p0, Lcom/ache/replay/PlayerActivity$5;->val$landscape:Z

    if-eqz v4, :cond_4

    move v0, v2

    .line 432
    :cond_4
    iget-boolean v2, p0, Lcom/ache/replay/PlayerActivity$5;->canSwipe:Z

    if-eqz v2, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-ne v2, v1, :cond_5

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$5;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v4, 0x2a

    invoke-virtual {v2, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v3, v2

    if-lez v2, :cond_5

    .line 433
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v2

    cmpl-float v0, v3, v0

    if-lez v0, :cond_5

    .line 434
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    .line 435
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$5;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    return v1

    .line 437
    :cond_5
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 424
    iget v0, p0, Lcom/ache/replay/PlayerActivity$5;->val$cap:I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 425
    return-void
.end method
