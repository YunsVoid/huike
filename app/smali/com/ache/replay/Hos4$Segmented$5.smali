.class Lcom/ache/replay/Hos4$Segmented$5;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented;->wobbleInPlace(FI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$Segmented;

.field final synthetic val$f:F

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1514
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$5;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$5;->val$i:I

    iput p3, p0, Lcom/ache/replay/Hos4$Segmented$5;->val$f:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 1517
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$5;->val$i:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr p1, v1

    mul-float/2addr v0, p1

    float-to-int p1, v0

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1518
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$5;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0, p1}, Lcom/ache/replay/Hos4$Segmented;->setIndicatorWidth(I)V

    .line 1519
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$5;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$5;->val$f:F

    iget v2, p0, Lcom/ache/replay/Hos4$Segmented$5;->val$i:I

    sub-int/2addr v2, p1

    int-to-float p1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    add-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    .line 1520
    return-void
.end method
