.class final Lcom/ache/replay/SpeechBubbleDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SpeechBubbleDrawable.java"


# instance fields
.field private anchor:I

.field private final body:Landroid/graphics/RectF;

.field private final density:F

.field private final outline:Landroid/graphics/Path;

.field private final paint:Landroid/graphics/Paint;

.field private side:I

.field private final triangle:Landroid/graphics/Path;


# direct methods
.method constructor <init>(F)V
    .locals 2

    .line 21
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 14
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    .line 15
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    .line 16
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    .line 17
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->anchor:I

    .line 21
    iput p1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 31
    invoke-virtual {p0}, Lcom/ache/replay/SpeechBubbleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 32
    const/high16 v1, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v2, v1

    .line 33
    iget v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    .line 34
    :goto_1
    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    add-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    iget v7, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    add-float/2addr v6, v7

    iget v7, v0, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    iget v8, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    sub-float/2addr v7, v8

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    iget v9, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    sub-float/2addr v8, v9

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 35
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v2

    iput v5, v4, Landroid/graphics/RectF;->bottom:F

    .line 36
    :cond_2
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v4, v3, :cond_3

    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v5, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v2

    iput v5, v4, Landroid/graphics/RectF;->top:F

    .line 37
    :cond_3
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4

    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v6, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v2

    iput v6, v4, Landroid/graphics/RectF;->right:F

    .line 38
    :cond_4
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    const/4 v6, 0x3

    if-ne v4, v6, :cond_5

    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v2

    iput v6, v4, Landroid/graphics/RectF;->left:F

    .line 40
    :cond_5
    const/high16 v4, 0x40400000    # 3.0f

    iget v6, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v6, v4

    .line 41
    iget-object v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    if-eqz v1, :cond_6

    iget v4, v4, Landroid/graphics/RectF;->left:F

    goto :goto_2

    :cond_6
    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 42
    :goto_2
    iget-object v7, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    if-eqz v1, :cond_7

    iget v7, v7, Landroid/graphics/RectF;->right:F

    goto :goto_3

    :cond_7
    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    .line 43
    :goto_3
    iget v8, p0, Lcom/ache/replay/SpeechBubbleDrawable;->anchor:I

    const/high16 v9, 0x40000000    # 2.0f

    if-gez v8, :cond_8

    add-float v0, v4, v7

    div-float/2addr v0, v9

    goto :goto_5

    :cond_8
    if-eqz v1, :cond_9

    iget v0, v0, Landroid/graphics/Rect;->left:I

    goto :goto_4

    :cond_9
    iget v0, v0, Landroid/graphics/Rect;->top:I

    :goto_4
    iget v8, p0, Lcom/ache/replay/SpeechBubbleDrawable;->anchor:I

    add-int/2addr v0, v8

    int-to-float v0, v0

    .line 44
    :goto_5
    const/high16 v8, 0x41100000    # 9.0f

    iget v10, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v10, v8

    sub-float v8, v7, v4

    div-float/2addr v8, v9

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 45
    add-float/2addr v4, v8

    sub-float/2addr v7, v8

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 46
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-nez v4, :cond_a

    iget-object v3, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    goto :goto_6

    :cond_a
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v4, v3, :cond_b

    .line 47
    iget-object v3, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    goto :goto_6

    :cond_b
    iget v3, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v3, v5, :cond_c

    iget-object v3, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    goto :goto_6

    :cond_c
    iget-object v3, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    .line 48
    :goto_6
    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-eqz v4, :cond_e

    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v4, v5, :cond_d

    goto :goto_7

    :cond_d
    const/high16 v4, -0x40800000    # -1.0f

    goto :goto_8

    :cond_e
    :goto_7
    const/high16 v4, 0x3f800000    # 1.0f

    .line 49
    :goto_8
    iget-object v5, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 50
    if-eqz v1, :cond_f

    .line 51
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    sub-float v5, v0, v6

    iget v7, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v7, v4

    sub-float v7, v3, v7

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 52
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 53
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    add-float/2addr v0, v6

    iget v2, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_9

    .line 55
    :cond_f
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    iget v5, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v5, v4

    sub-float v5, v3, v5

    sub-float v7, v0, v6

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 56
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 57
    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    iget v2, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    add-float/2addr v0, v6

    invoke-virtual {v1, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 59
    :goto_9
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 60
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 61
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->body:Landroid/graphics/RectF;

    iget v2, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v2, v3

    iget v4, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    mul-float/2addr v4, v3

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 62
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->triangle:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 63
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    const/16 v1, -0x804

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 66
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->density:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 68
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 69
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    const v1, -0x7eac8a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    iget-object v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->outline:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 71
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 75
    const/4 v0, -0x3

    return v0
.end method

.method pointTo(II)V
    .locals 1

    .line 24
    iget v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/ache/replay/SpeechBubbleDrawable;->anchor:I

    if-ne v0, p2, :cond_0

    return-void

    .line 25
    :cond_0
    iput p1, p0, Lcom/ache/replay/SpeechBubbleDrawable;->side:I

    .line 26
    iput p2, p0, Lcom/ache/replay/SpeechBubbleDrawable;->anchor:I

    .line 27
    invoke-virtual {p0}, Lcom/ache/replay/SpeechBubbleDrawable;->invalidateSelf()V

    .line 28
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 73
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 74
    return-void
.end method
