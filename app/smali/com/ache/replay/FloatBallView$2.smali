.class Lcom/ache/replay/FloatBallView$2;
.super Landroid/widget/ImageView;
.source "FloatBallView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/FloatBallView;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/FloatBallView;


# direct methods
.method constructor <init>(Lcom/ache/replay/FloatBallView;Landroid/content/Context;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/ache/replay/FloatBallView$2;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$2;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0, p1}, Lcom/ache/replay/FloatBallView;->access$1202(Lcom/ache/replay/FloatBallView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    iget-object p1, p0, Lcom/ache/replay/FloatBallView$2;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1}, Lcom/ache/replay/FloatBallView;->invalidate()V

    return-void
.end method
