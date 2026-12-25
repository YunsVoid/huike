.class Lcom/ache/replay/Hos4$Segmented$4;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented;->clearSelection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$Segmented;

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1478
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$4;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$4;->val$width:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 1481
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$4;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$4;->val$width:I

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ache/replay/Hos4$Segmented;->setIndicatorWidth(I)V

    .line 1482
    return-void
.end method
