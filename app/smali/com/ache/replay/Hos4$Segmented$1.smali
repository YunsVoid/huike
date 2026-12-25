.class Lcom/ache/replay/Hos4$Segmented$1;
.super Landroid/widget/FrameLayout;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$Segmented;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented;Landroid/content/Context;)V
    .locals 0

    .line 1355
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$1;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1358
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$1;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$400(Lcom/ache/replay/Hos4$Segmented;)[Lcom/ache/replay/Hos4$DragPick;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$1;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$400(Lcom/ache/replay/Hos4$Segmented;)[Lcom/ache/replay/Hos4$DragPick;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/ache/replay/Hos4$DragPick;->onIntercept(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1363
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$1;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$400(Lcom/ache/replay/Hos4$Segmented;)[Lcom/ache/replay/Hos4$DragPick;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$1;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$400(Lcom/ache/replay/Hos4$Segmented;)[Lcom/ache/replay/Hos4$DragPick;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/ache/replay/Hos4$DragPick;->onTouch(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
