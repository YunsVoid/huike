.class public final Lcom/ache/replay/PressHighlight;
.super Landroid/graphics/drawable/Drawable;
.source "PressHighlight.java"


# instance fields
.field private final fallbackRadius:F

.field private opacity:I

.field private final outline:Landroid/graphics/Outline;

.field private final paint:Landroid/graphics/Paint;

.field private pressed:Z

.field private final rect:Landroid/graphics/Rect;

.field private final shape:Landroid/graphics/RectF;

.field private final view:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/view/View;F)V
    .locals 2

    .line 24
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/PressHighlight;->paint:Landroid/graphics/Paint;

    .line 18
    new-instance v0, Landroid/graphics/Outline;

    invoke-direct {v0}, Landroid/graphics/Outline;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PressHighlight;->outline:Landroid/graphics/Outline;

    .line 19
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PressHighlight;->rect:Landroid/graphics/Rect;

    .line 20
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    .line 22
    const/16 v0, 0xff

    iput v0, p0, Lcom/ache/replay/PressHighlight;->opacity:I

    .line 25
    iput-object p1, p0, Lcom/ache/replay/PressHighlight;->view:Landroid/view/View;

    .line 26
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/ache/replay/PressHighlight;->fallbackRadius:F

    .line 27
    iget-object p1, p0, Lcom/ache/replay/PressHighlight;->paint:Landroid/graphics/Paint;

    const p2, -0x50801

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    return-void
.end method

.method public static install(Landroid/view/View;F)V
    .locals 1

    .line 31
    new-instance v0, Lcom/ache/replay/PressHighlight;

    invoke-direct {v0, p0, p1}, Lcom/ache/replay/PressHighlight;-><init>(Landroid/view/View;F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 32
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 53
    iget-boolean v0, p0, Lcom/ache/replay/PressHighlight;->pressed:Z

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/ache/replay/PressHighlight;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 55
    iget v0, p0, Lcom/ache/replay/PressHighlight;->fallbackRadius:F

    .line 56
    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 57
    if-eqz v1, :cond_1

    .line 58
    iget-object v2, p0, Lcom/ache/replay/PressHighlight;->outline:Landroid/graphics/Outline;

    invoke-virtual {v2}, Landroid/graphics/Outline;->setEmpty()V

    .line 59
    iget-object v2, p0, Lcom/ache/replay/PressHighlight;->outline:Landroid/graphics/Outline;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    .line 60
    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->outline:Landroid/graphics/Outline;

    iget-object v2, p0, Lcom/ache/replay/PressHighlight;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Outline;->getRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 61
    iget-object v0, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 62
    iget-object v0, p0, Lcom/ache/replay/PressHighlight;->outline:Landroid/graphics/Outline;

    invoke-virtual {v0}, Landroid/graphics/Outline;->getRadius()F

    move-result v0

    .line 65
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 66
    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/ache/replay/PressHighlight;->opacity:I

    mul-int/lit8 v2, v2, 0x22

    div-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 67
    iget-object v1, p0, Lcom/ache/replay/PressHighlight;->shape:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/ache/replay/PressHighlight;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 68
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 81
    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 35
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 8

    .line 39
    nop

    .line 40
    nop

    .line 41
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v2, v0, :cond_2

    aget v6, p1, v2

    .line 42
    const v7, 0x101009e

    if-ne v6, v7, :cond_0

    move v3, v5

    .line 43
    :cond_0
    const v7, 0x10100a7

    if-ne v6, v7, :cond_1

    move v4, v5

    .line 41
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_2
    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    move p1, v5

    goto :goto_1

    :cond_3
    move p1, v1

    .line 46
    :goto_1
    iget-boolean v0, p0, Lcom/ache/replay/PressHighlight;->pressed:Z

    if-ne v0, p1, :cond_4

    return v1

    .line 47
    :cond_4
    iput-boolean p1, p0, Lcom/ache/replay/PressHighlight;->pressed:Z

    .line 48
    invoke-virtual {p0}, Lcom/ache/replay/PressHighlight;->invalidateSelf()V

    .line 49
    return v5
.end method

.method public setAlpha(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/ache/replay/PressHighlight;->opacity:I

    .line 72
    invoke-virtual {p0}, Lcom/ache/replay/PressHighlight;->invalidateSelf()V

    .line 73
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/ache/replay/PressHighlight;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 77
    invoke-virtual {p0}, Lcom/ache/replay/PressHighlight;->invalidateSelf()V

    .line 78
    return-void
.end method
