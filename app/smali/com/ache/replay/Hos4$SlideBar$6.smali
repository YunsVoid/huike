.class Lcom/ache/replay/Hos4$SlideBar$6;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$SlideBar;->thumbWobbleInPlace()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$SlideBar;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$SlideBar;)V
    .locals 0

    .line 1927
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$6;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 1930
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1931
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$6;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0}, Lcom/ache/replay/Hos4$SlideBar;->access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1932
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$6;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0}, Lcom/ache/replay/Hos4$SlideBar;->access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3e051eb8    # 0.13f

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1933
    return-void
.end method
