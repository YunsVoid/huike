.class Lcom/ache/replay/Hos4$10;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->animateTextColor(Landroid/widget/TextView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final ev:Landroid/animation/ArgbEvaluator;

.field final synthetic val$currentTextColor:I

.field final synthetic val$i:I

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1332
    iput-object p1, p0, Lcom/ache/replay/Hos4$10;->val$textView:Landroid/widget/TextView;

    iput p2, p0, Lcom/ache/replay/Hos4$10;->val$currentTextColor:I

    iput p3, p0, Lcom/ache/replay/Hos4$10;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1333
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/Hos4$10;->ev:Landroid/animation/ArgbEvaluator;

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1337
    iget-object v0, p0, Lcom/ache/replay/Hos4$10;->val$textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/Hos4$10;->ev:Landroid/animation/ArgbEvaluator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget v2, p0, Lcom/ache/replay/Hos4$10;->val$currentTextColor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/ache/replay/Hos4$10;->val$i:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1338
    return-void
.end method
