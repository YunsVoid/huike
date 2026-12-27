.class Lcom/ache/replay/LogDialogs$1;
.super Landroid/widget/FrameLayout;
.source "LogDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/LogDialogs;->show(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/LogDialogs;

.field final synthetic val$cap:I


# direct methods
.method constructor <init>(Lcom/ache/replay/LogDialogs;Landroid/content/Context;I)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/ache/replay/LogDialogs$1;->this$0:Lcom/ache/replay/LogDialogs;

    iput p3, p0, Lcom/ache/replay/LogDialogs$1;->val$cap:I

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 67
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-nez v0, :cond_0

    iget p2, p0, Lcom/ache/replay/LogDialogs$1;->val$cap:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/ache/replay/LogDialogs$1;->val$cap:I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 68
    :goto_0
    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 69
    return-void
.end method
