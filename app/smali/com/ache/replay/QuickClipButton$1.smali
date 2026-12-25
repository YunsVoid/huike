.class Lcom/ache/replay/QuickClipButton$1;
.super Ljava/lang/Object;
.source "QuickClipButton.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/QuickClipButton;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private final slop:I

.field final synthetic this$0:Lcom/ache/replay/QuickClipButton;


# direct methods
.method constructor <init>(Lcom/ache/replay/QuickClipButton;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/ache/replay/QuickClipButton$1;->this$0:Lcom/ache/replay/QuickClipButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iget-object p1, p0, Lcom/ache/replay/QuickClipButton$1;->this$0:Lcom/ache/replay/QuickClipButton;

    invoke-static {p1}, Lcom/ache/replay/QuickClipButton;->access$000(Lcom/ache/replay/QuickClipButton;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/ache/replay/QuickClipButton$1;->slop:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 76
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 93
    return v1

    .line 90
    :pswitch_0
    iget-object p1, p0, Lcom/ache/replay/QuickClipButton$1;->this$0:Lcom/ache/replay/QuickClipButton;

    invoke-virtual {p1}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 91
    return v0

    .line 83
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/ache/replay/QuickClipButton$1;->downX:F

    sub-float/2addr p1, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/ache/replay/QuickClipButton$1;->downY:F

    sub-float/2addr p2, v2

    .line 84
    mul-float/2addr p1, p1

    mul-float/2addr p2, p2

    add-float/2addr p1, p2

    iget p2, p0, Lcom/ache/replay/QuickClipButton$1;->slop:I

    iget v2, p0, Lcom/ache/replay/QuickClipButton$1;->slop:I

    mul-int/2addr p2, v2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_0

    return v1

    .line 85
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/QuickClipButton$1;->this$0:Lcom/ache/replay/QuickClipButton;

    invoke-virtual {p1}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 86
    return v0

    .line 78
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/QuickClipButton$1;->downX:F

    .line 79
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/QuickClipButton$1;->downY:F

    .line 80
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
