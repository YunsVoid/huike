.class Lcom/ache/replay/mascot/XilianAnimator$1;
.super Ljava/lang/Object;
.source "XilianAnimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/mascot/XilianAnimator;

.field final synthetic val$after:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/ache/replay/mascot/XilianAnimator;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    iput-object p2, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->val$after:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v0}, Lcom/ache/replay/mascot/XilianAnimator;->access$000(Lcom/ache/replay/mascot/XilianAnimator;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ache/replay/mascot/LazyAnimation;->getNumberOfFrames()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->val$after:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->val$after:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 89
    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$000(Lcom/ache/replay/mascot/XilianAnimator;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v2}, Lcom/ache/replay/mascot/XilianAnimator;->access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ache/replay/mascot/LazyAnimation;->getNumberOfFrames()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$002(Lcom/ache/replay/mascot/XilianAnimator;I)I

    .line 92
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v0}, Lcom/ache/replay/mascot/XilianAnimator;->access$200(Lcom/ache/replay/mascot/XilianAnimator;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v2}, Lcom/ache/replay/mascot/XilianAnimator;->access$000(Lcom/ache/replay/mascot/XilianAnimator;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/ache/replay/mascot/LazyAnimation;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 93
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v0}, Lcom/ache/replay/mascot/XilianAnimator;->access$300(Lcom/ache/replay/mascot/XilianAnimator;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v2}, Lcom/ache/replay/mascot/XilianAnimator;->access$000(Lcom/ache/replay/mascot/XilianAnimator;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/ache/replay/mascot/LazyAnimation;->getDuration(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 94
    return-void
.end method

.method start()V
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v0}, Lcom/ache/replay/mascot/XilianAnimator;->access$300(Lcom/ache/replay/mascot/XilianAnimator;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator$1;->this$0:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-static {v1}, Lcom/ache/replay/mascot/XilianAnimator;->access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/ache/replay/mascot/LazyAnimation;->getDuration(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
