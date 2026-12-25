.class Lcom/ache/replay/LiquidGlassDrawable$2;
.super Ljava/lang/Object;
.source "LiquidGlassDrawable.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/LiquidGlassDrawable;->animatePress(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/LiquidGlassDrawable;


# direct methods
.method constructor <init>(Lcom/ache/replay/LiquidGlassDrawable;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable$2;->this$0:Lcom/ache/replay/LiquidGlassDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable$2;->this$0:Lcom/ache/replay/LiquidGlassDrawable;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/ache/replay/LiquidGlassDrawable;->access$202(Lcom/ache/replay/LiquidGlassDrawable;F)F

    .line 225
    iget-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable$2;->this$0:Lcom/ache/replay/LiquidGlassDrawable;

    invoke-virtual {p1}, Lcom/ache/replay/LiquidGlassDrawable;->invalidateSelf()V

    .line 226
    return-void
.end method
