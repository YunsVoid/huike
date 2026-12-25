.class Lcom/ache/replay/Hos4$Segmented$6$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cancelled:Z

.field final synthetic this$1:Lcom/ache/replay/Hos4$Segmented$6;

.field final synthetic val$left:F

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented$6;FI)V
    .locals 0

    .line 1621
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->val$left:F

    iput p3, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->val$width:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 1626
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->cancelled:Z

    .line 1627
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 1631
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->cancelled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$900(Lcom/ache/replay/Hos4$Segmented;)I

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget v1, v1, Lcom/ache/replay/Hos4$Segmented$6;->val$i:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$1000(Lcom/ache/replay/Hos4$Segmented;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 1632
    iget-object p1, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object p1, p1, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->val$left:F

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$2;->val$width:I

    invoke-virtual {p1, v0, v1}, Lcom/ache/replay/Hos4$Segmented;->wobbleInPlace(FI)V

    .line 1634
    :cond_0
    return-void
.end method
