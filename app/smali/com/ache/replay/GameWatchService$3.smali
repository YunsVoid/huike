.class Lcom/ache/replay/GameWatchService$3;
.super Ljava/lang/Object;
.source "GameWatchService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameWatchService;->showBall(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private moved:Z

.field final synthetic this$0:Lcom/ache/replay/GameWatchService;

.field final synthetic val$iArr:[I

.field final synthetic val$iDp:I

.field private x0:F

.field private y0:F


# direct methods
.method constructor <init>(Lcom/ache/replay/GameWatchService;[II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    iput-object p2, p0, Lcom/ache/replay/GameWatchService$3;->val$iArr:[I

    iput p3, p0, Lcom/ache/replay/GameWatchService$3;->val$iDp:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 254
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    .line 289
    return v1

    .line 285
    :pswitch_0
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 286
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ache/replay/FloatBallView;->setBallScale(F)V

    .line 287
    return v2

    .line 273
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/ache/replay/GameWatchService$3;->x0:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x41400000    # 12.0f

    cmpl-float p1, p1, v0

    if-gtz p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Lcom/ache/replay/GameWatchService$3;->y0:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 274
    :cond_0
    iput-boolean v2, p0, Lcom/ache/replay/GameWatchService$3;->moved:Z

    .line 275
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 277
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/GameWatchService$3;->val$iArr:[I

    aget v0, v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v3, p0, Lcom/ache/replay/GameWatchService$3;->x0:F

    sub-float/2addr v1, v3

    float-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 278
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/GameWatchService$3;->val$iArr:[I

    aget v0, v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/ache/replay/GameWatchService$3;->y0:F

    sub-float/2addr p2, v1

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 280
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$400(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p2}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p2

    iget-object v0, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v0}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    goto :goto_0

    .line 281
    :catch_0
    move-exception p1

    .line 283
    :goto_0
    return v2

    .line 264
    :pswitch_2
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 265
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ache/replay/FloatBallView;->setBallScale(F)V

    .line 266
    iget-boolean p1, p0, Lcom/ache/replay/GameWatchService$3;->moved:Z

    if-nez p1, :cond_2

    .line 267
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-virtual {p1}, Lcom/ache/replay/GameWatchService;->quickStart()V

    goto :goto_1

    .line 269
    :cond_2
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    iget p2, p0, Lcom/ache/replay/GameWatchService$3;->val$iDp:I

    invoke-virtual {p1, p2}, Lcom/ache/replay/GameWatchService;->snapToEdge(I)V

    .line 271
    :goto_1
    return v2

    .line 256
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/GameWatchService$3;->x0:F

    .line 257
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/GameWatchService$3;->y0:F

    .line 258
    iput-boolean v1, p0, Lcom/ache/replay/GameWatchService$3;->moved:Z

    .line 259
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->val$iArr:[I

    iget-object p2, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p2}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    aput p2, p1, v1

    .line 260
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->val$iArr:[I

    iget-object p2, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p2}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    aput p2, p1, v2

    .line 261
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$3;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object p1

    const p2, 0x3f5c28f6    # 0.86f

    invoke-virtual {p1, p2}, Lcom/ache/replay/FloatBallView;->setBallScale(F)V

    .line 262
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
