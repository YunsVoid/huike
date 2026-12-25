.class Lcom/ache/replay/Hos4$SlideBar$3;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$SlideBar;-><init>(Landroid/content/Context;II)V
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

    .line 1702
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1705
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 1748
    return v2

    .line 1742
    :pswitch_0
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p2, v2}, Lcom/ache/replay/Hos4$SlideBar;->access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z

    .line 1743
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2, p1, v2}, Lcom/ache/replay/Hos4$SlideBar;->disallow(Landroid/view/View;Z)V

    .line 1744
    invoke-static {p1, v2}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1745
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p1}, Lcom/ache/replay/Hos4$SlideBar;->relaxThumb()V

    .line 1746
    return v1

    .line 1731
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1200(Lcom/ache/replay/Hos4$SlideBar;)F

    move-result v3

    sub-float/2addr v0, v3

    .line 1732
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v4}, Lcom/ache/replay/Hos4$SlideBar;->access$1300(Lcom/ache/replay/Hos4$SlideBar;)F

    move-result v4

    sub-float/2addr v3, v4

    .line 1733
    iget-object v4, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v4}, Lcom/ache/replay/Hos4$SlideBar;->access$1400(Lcom/ache/replay/Hos4$SlideBar;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget-object v5, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v5}, Lcom/ache/replay/Hos4$SlideBar;->access$1500(Lcom/ache/replay/Hos4$SlideBar;)I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    .line 1734
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z

    .line 1735
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {v0, p1, v1}, Lcom/ache/replay/Hos4$SlideBar;->disallow(Landroid/view/View;Z)V

    .line 1737
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p1}, Lcom/ache/replay/Hos4$SlideBar;->access$1400(Lcom/ache/replay/Hos4$SlideBar;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1738
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1, p2, v2}, Lcom/ache/replay/Hos4$SlideBar;->setFromX(FZ)V

    .line 1740
    :cond_1
    return v1

    .line 1713
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1200(Lcom/ache/replay/Hos4$SlideBar;)F

    move-result v3

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1500(Lcom/ache/replay/Hos4$SlideBar;)I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1300(Lcom/ache/replay/Hos4$SlideBar;)F

    move-result v3

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1500(Lcom/ache/replay/Hos4$SlideBar;)I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    .line 1714
    :goto_0
    iget-object v3, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1400(Lcom/ache/replay/Hos4$SlideBar;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1715
    if-eqz v0, :cond_3

    .line 1716
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {v0, p2, v1}, Lcom/ache/replay/Hos4$SlideBar;->setFromX(FZ)V

    goto :goto_1

    .line 1718
    :cond_3
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p2, v2}, Lcom/ache/replay/Hos4$SlideBar;->access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z

    .line 1719
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2, p1, v2}, Lcom/ache/replay/Hos4$SlideBar;->disallow(Landroid/view/View;Z)V

    .line 1720
    invoke-static {p1, v2}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1721
    return v1

    .line 1724
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p2, v2}, Lcom/ache/replay/Hos4$SlideBar;->access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z

    .line 1725
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2, p1, v2}, Lcom/ache/replay/Hos4$SlideBar;->disallow(Landroid/view/View;Z)V

    .line 1726
    invoke-static {p1, v2}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1727
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p1}, Lcom/ache/replay/Hos4$SlideBar;->relaxThumb()V

    .line 1728
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p1, v1}, Lcom/ache/replay/Hos4$SlideBar;->fire(Z)V

    .line 1729
    return v1

    .line 1707
    :pswitch_3
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4$SlideBar;->access$1202(Lcom/ache/replay/Hos4$SlideBar;F)F

    .line 1708
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {v0, p2}, Lcom/ache/replay/Hos4$SlideBar;->access$1302(Lcom/ache/replay/Hos4$SlideBar;F)F

    .line 1709
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar$3;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p2, v2}, Lcom/ache/replay/Hos4$SlideBar;->access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z

    .line 1710
    invoke-static {p1, v1}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1711
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
