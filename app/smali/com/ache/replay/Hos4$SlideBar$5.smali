.class Lcom/ache/replay/Hos4$SlideBar$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$SlideBar;->setFromX(FZ)V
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

    .line 1874
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$5;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 1877
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$5;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0}, Lcom/ache/replay/Hos4$SlideBar;->access$1600(Lcom/ache/replay/Hos4$SlideBar;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_0

    .line 1878
    return-void

    .line 1880
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$5;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p1}, Lcom/ache/replay/Hos4$SlideBar;->thumbWobbleInPlace()V

    .line 1881
    return-void
.end method
