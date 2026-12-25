.class public Lcom/ache/replay/Hos4$SlideBar;
.super Ljava/lang/Object;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SlideBar"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/Hos4$SlideBar$OnSlide;
    }
.end annotation


# instance fields
.field private cb:Lcom/ache/replay/Hos4$SlideBar$OnSlide;

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private max:I

.field private min:I

.field private final pad:I

.field private final relax:Ljava/lang/Runnable;

.field private final slop:I

.field private suffix:Ljava/lang/String;

.field private final thumb:Landroid/widget/TextView;

.field private thumbAnim:Landroid/animation/ValueAnimator;

.field private thumbWobble:Landroid/animation/ValueAnimator;

.field private value:I

.field public final view:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 3

    .line 1672
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1659
    const-string v0, ""

    iput-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->suffix:Ljava/lang/String;

    .line 1660
    new-instance v0, Lcom/ache/replay/Hos4$SlideBar$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$SlideBar$1;-><init>(Lcom/ache/replay/Hos4$SlideBar;)V

    iput-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->relax:Ljava/lang/Runnable;

    .line 1673
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    .line 1674
    add-int/lit8 v0, p2, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    .line 1675
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    .line 1676
    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    .line 1677
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar;->pad:I

    .line 1678
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p3

    iput p3, p0, Lcom/ache/replay/Hos4$SlideBar;->slop:I

    .line 1679
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1680
    iput-object p3, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    .line 1681
    const/high16 v0, 0x3f000000    # 0.5f

    sget v1, Lcom/ache/replay/Appearance;->surface:I

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1682
    invoke-virtual {p3, p2, p2, p2, p2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1683
    invoke-virtual {p3, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1684
    invoke-virtual {p3, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1685
    const p2, 0x4479c000    # 999.0f

    invoke-static {p3, p2}, Lcom/ache/replay/Hos4;->ripple(Landroid/view/View;F)V

    .line 1686
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1687
    iput-object p2, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    .line 1688
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1689
    sget v0, Lcom/ache/replay/M3;->onPrimary:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1690
    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1691
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1692
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1693
    sget v0, Lcom/ache/replay/Hos4;->ACCENT:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1694
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42900000    # 72.0f

    invoke-static {p1, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v1, -0x1

    invoke-direct {v0, p1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1695
    invoke-virtual {p3, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1696
    new-instance p1, Lcom/ache/replay/Hos4$SlideBar$2;

    invoke-direct {p1, p0}, Lcom/ache/replay/Hos4$SlideBar$2;-><init>(Lcom/ache/replay/Hos4$SlideBar;)V

    invoke-virtual {p3, p1}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1702
    new-instance p1, Lcom/ache/replay/Hos4$SlideBar$3;

    invoke-direct {p1, p0}, Lcom/ache/replay/Hos4$SlideBar$3;-><init>(Lcom/ache/replay/Hos4$SlideBar;)V

    invoke-virtual {p3, p1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1752
    return-void
.end method

.method static synthetic access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;
    .locals 0

    .line 1645
    iget-object p0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/ache/replay/Hos4$SlideBar;)F
    .locals 0

    .line 1645
    iget p0, p0, Lcom/ache/replay/Hos4$SlideBar;->downX:F

    return p0
.end method

.method static synthetic access$1202(Lcom/ache/replay/Hos4$SlideBar;F)F
    .locals 0

    .line 1645
    iput p1, p0, Lcom/ache/replay/Hos4$SlideBar;->downX:F

    return p1
.end method

.method static synthetic access$1300(Lcom/ache/replay/Hos4$SlideBar;)F
    .locals 0

    .line 1645
    iget p0, p0, Lcom/ache/replay/Hos4$SlideBar;->downY:F

    return p0
.end method

.method static synthetic access$1302(Lcom/ache/replay/Hos4$SlideBar;F)F
    .locals 0

    .line 1645
    iput p1, p0, Lcom/ache/replay/Hos4$SlideBar;->downY:F

    return p1
.end method

.method static synthetic access$1400(Lcom/ache/replay/Hos4$SlideBar;)Z
    .locals 0

    .line 1645
    iget-boolean p0, p0, Lcom/ache/replay/Hos4$SlideBar;->dragging:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/ache/replay/Hos4$SlideBar;Z)Z
    .locals 0

    .line 1645
    iput-boolean p1, p0, Lcom/ache/replay/Hos4$SlideBar;->dragging:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/ache/replay/Hos4$SlideBar;)I
    .locals 0

    .line 1645
    iget p0, p0, Lcom/ache/replay/Hos4$SlideBar;->slop:I

    return p0
.end method

.method static synthetic access$1600(Lcom/ache/replay/Hos4$SlideBar;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 1645
    iget-object p0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private cancelThumbAnim()V
    .locals 2

    .line 1951
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    .line 1952
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1953
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1954
    iput-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    .line 1956
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbWobble:Landroid/animation/ValueAnimator;

    .line 1957
    if-eqz v0, :cond_1

    .line 1958
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1959
    iput-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbWobble:Landroid/animation/ValueAnimator;

    .line 1961
    :cond_1
    return-void
.end method

.method private relaxLater()V
    .locals 4

    .line 1946
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->relax:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1947
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->relax:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1948
    return-void
.end method

.method private thumbWidth(I)I
    .locals 2

    .line 1895
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42900000    # 72.0f

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v1, p1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private thumbX()F
    .locals 6

    .line 1899
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 1900
    const/4 v1, 0x0

    if-gtz v0, :cond_0

    .line 1901
    return v1

    .line 1903
    :cond_0
    iget-object v2, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    .line 1904
    invoke-direct {p0, v0}, Lcom/ache/replay/Hos4$SlideBar;->thumbWidth(I)I

    move-result v2

    .line 1905
    iget v3, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    .line 1906
    iget v4, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    .line 1909
    iget-object v5, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v5

    int-to-float v5, v5

    if-le v3, v4, :cond_1

    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    sub-int/2addr v1, v4

    int-to-float v1, v1

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v1, v3

    :cond_1
    sub-int/2addr v0, v2

    int-to-float v0, v0

    mul-float/2addr v1, v0

    add-float/2addr v5, v1

    return v5
.end method


# virtual methods
.method public disallow(Landroid/view/View;Z)V
    .locals 1

    .line 1756
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1757
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1759
    :cond_0
    return-void
.end method

.method public fire(Z)V
    .locals 2

    .line 1818
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->cb:Lcom/ache/replay/Hos4$SlideBar$OnSlide;

    .line 1819
    if-eqz v0, :cond_0

    .line 1820
    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    invoke-interface {v0, v1, p1}, Lcom/ache/replay/Hos4$SlideBar$OnSlide;->onSlide(IZ)V

    .line 1822
    :cond_0
    return-void
.end method

.method public isAnimating()Z
    .locals 1

    .line 1812
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    .line 1813
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDragging()Z
    .locals 1

    .line 1782
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$SlideBar;->dragging:Z

    return v0
.end method

.method public layoutThumb(Z)V
    .locals 3

    .line 1965
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 1966
    if-gtz v0, :cond_0

    .line 1967
    return-void

    .line 1969
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/ache/replay/Hos4$SlideBar;->thumbWidth(I)I

    move-result v0

    .line 1970
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 1971
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-eq v2, v0, :cond_1

    .line 1972
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1973
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1975
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->suffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1976
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1977
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1979
    :cond_2
    if-eqz p1, :cond_4

    .line 1980
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    .line 1981
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_4

    .line 1982
    :cond_3
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->thumbX()F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setX(F)V

    .line 1985
    :cond_4
    return-void
.end method

.method public max()I
    .locals 1

    .line 1778
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    return v0
.end method

.method public relaxThumb()V
    .locals 2

    .line 1941
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->relax:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1942
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->relax:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1943
    return-void
.end method

.method public setFromX(FZ)V
    .locals 8

    .line 1826
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 1827
    if-gtz v0, :cond_0

    .line 1828
    return-void

    .line 1830
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1831
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/ache/replay/Hos4$SlideBar;->thumbWidth(I)I

    move-result v1

    .line 1832
    :goto_0
    iget-object v2, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float v2, p1, v2

    int-to-float v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1833
    iget v2, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    .line 1834
    iget v3, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v2, v0

    .line 1835
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    if-ne v2, v0, :cond_2

    .line 1836
    return-void

    .line 1838
    :cond_2
    iput v2, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    .line 1839
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1840
    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->thumbX()F

    move-result v7

    .line 1841
    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->cancelThumbAnim()V

    .line 1842
    if-eqz p2, :cond_3

    .line 1843
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getX()F

    move-result v4

    .line 1844
    sub-float p2, v7, v4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1845
    const/4 p2, 0x2

    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 1846
    const-wide/16 v1, 0x230

    invoke-virtual {p2, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1847
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1848
    new-instance v1, Lcom/ache/replay/Hos4$SlideBar$4;

    move-object v2, v1

    move-object v3, p0

    move v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/ache/replay/Hos4$SlideBar$4;-><init>(Lcom/ache/replay/Hos4$SlideBar;FFFF)V

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1874
    new-instance p1, Lcom/ache/replay/Hos4$SlideBar$5;

    invoke-direct {p1, p0}, Lcom/ache/replay/Hos4$SlideBar$5;-><init>(Lcom/ache/replay/Hos4$SlideBar;)V

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1883
    iput-object p2, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbAnim:Landroid/animation/ValueAnimator;

    .line 1884
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    .line 1885
    goto :goto_1

    .line 1886
    :cond_3
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getX()F

    move-result p1

    .line 1887
    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    invoke-virtual {p2, v7}, Landroid/widget/TextView;->setX(F)V

    .line 1888
    sub-float/2addr v7, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object p2, p0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {p2, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$SlideBar;->stretchThumb(F)V

    .line 1889
    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->relaxLater()V

    .line 1891
    :goto_1
    invoke-virtual {p0, v0}, Lcom/ache/replay/Hos4$SlideBar;->fire(Z)V

    .line 1892
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setOnSlide(Lcom/ache/replay/Hos4$SlideBar$OnSlide;)V
    .locals 0

    .line 1762
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar;->cb:Lcom/ache/replay/Hos4$SlideBar$OnSlide;

    .line 1763
    return-void
.end method

.method public setRange(II)V
    .locals 1

    .line 1797
    add-int/lit8 v0, p1, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1798
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    if-ne v0, p2, :cond_0

    .line 1799
    return-void

    .line 1801
    :cond_0
    iput p1, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    .line 1802
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    .line 1803
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1804
    iget p2, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    if-eq p1, p2, :cond_1

    .line 1805
    iput p1, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    .line 1806
    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->cancelThumbAnim()V

    .line 1808
    :cond_1
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1809
    return-void
.end method

.method public setSuffix(Ljava/lang/String;)V
    .locals 0

    .line 1766
    if-nez p1, :cond_0

    .line 1767
    const-string p1, ""

    .line 1769
    :cond_0
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar;->suffix:Ljava/lang/String;

    .line 1770
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1771
    return-void
.end method

.method public setValue(I)V
    .locals 2

    .line 1786
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->min:I

    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar;->max:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1787
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    if-eq p1, v0, :cond_0

    .line 1788
    iput p1, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    .line 1789
    invoke-direct {p0}, Lcom/ache/replay/Hos4$SlideBar;->cancelThumbAnim()V

    .line 1790
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1791
    return-void

    .line 1793
    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1794
    return-void
.end method

.method public stretchThumb(F)V
    .locals 3

    .line 1914
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    const v1, 0x3e75c28f    # 0.24f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1915
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumb:Landroid/widget/TextView;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p1, v1

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    sub-float/2addr v2, p1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1916
    return-void
.end method

.method public thumbWobbleInPlace()V
    .locals 3

    .line 1920
    iget-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbWobble:Landroid/animation/ValueAnimator;

    .line 1921
    if-eqz v0, :cond_0

    .line 1922
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1924
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1925
    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1926
    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_POP:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1927
    new-instance v1, Lcom/ache/replay/Hos4$SlideBar$6;

    invoke-direct {v1, p0}, Lcom/ache/replay/Hos4$SlideBar$6;-><init>(Lcom/ache/replay/Hos4$SlideBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1935
    iput-object v0, p0, Lcom/ache/replay/Hos4$SlideBar;->thumbWobble:Landroid/animation/ValueAnimator;

    .line 1936
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1937
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public value()I
    .locals 1

    .line 1774
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar;->value:I

    return v0
.end method
