.class public Lcom/ache/replay/Hos4$RingDot;
.super Landroid/view/View;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RingDot"
.end annotation


# instance fields
.field private final dot:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/Paint;

.field private final sizePx:I

.field private final strokePx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 4

    .line 2186
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2187
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 2188
    iput-object v0, p0, Lcom/ache/replay/Hos4$RingDot;->ring:Landroid/graphics/Paint;

    .line 2189
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 2190
    iput-object v2, p0, Lcom/ache/replay/Hos4$RingDot;->dot:Landroid/graphics/Paint;

    .line 2191
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2192
    const v1, 0x400ccccd    # 2.2f

    invoke-static {p1, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2193
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2194
    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2195
    invoke-static {p1, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p0, Lcom/ache/replay/Hos4$RingDot;->strokePx:I

    .line 2196
    const/high16 p2, 0x42200000    # 40.0f

    invoke-static {p1, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/Hos4$RingDot;->sizePx:I

    .line 2197
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 2182
    if-eqz p2, :cond_0

    const p2, -0x694a07

    goto :goto_0

    :cond_0
    const p2, 0x4dffffff    # 5.3687088E8f

    :goto_0
    sget v0, Lcom/ache/replay/Hos4;->ACCENT:I

    invoke-direct {p0, p1, p2, v0}, Lcom/ache/replay/Hos4$RingDot;-><init>(Landroid/content/Context;II)V

    .line 2183
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 2201
    iget v0, p0, Lcom/ache/replay/Hos4$RingDot;->sizePx:I

    .line 2202
    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/ache/replay/Hos4$RingDot;->strokePx:I

    int-to-float v2, v2

    sub-float v2, v0, v2

    .line 2203
    iget-object v3, p0, Lcom/ache/replay/Hos4$RingDot;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2204
    iget v0, p0, Lcom/ache/replay/Hos4$RingDot;->sizePx:I

    .line 2205
    int-to-float v0, v0

    div-float/2addr v0, v1

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v1

    iget-object v1, p0, Lcom/ache/replay/Hos4$RingDot;->dot:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2206
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 2210
    iget p1, p0, Lcom/ache/replay/Hos4$RingDot;->sizePx:I

    .line 2211
    invoke-virtual {p0, p1, p1}, Lcom/ache/replay/Hos4$RingDot;->setMeasuredDimension(II)V

    .line 2212
    return-void
.end method
