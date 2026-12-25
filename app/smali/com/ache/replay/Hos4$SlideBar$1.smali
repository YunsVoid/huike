.class Lcom/ache/replay/Hos4$SlideBar$1;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4$SlideBar;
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

    .line 1660
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$1;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1663
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$1;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0}, Lcom/ache/replay/Hos4$SlideBar;->access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1664
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$1;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0}, Lcom/ache/replay/Hos4$SlideBar;->access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_MOVE:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1665
    return-void
.end method
