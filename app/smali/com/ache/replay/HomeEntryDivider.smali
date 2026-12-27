.class final Lcom/ache/replay/HomeEntryDivider;
.super Landroid/graphics/drawable/Drawable;
.source "HomeEntryDivider.java"


# instance fields
.field private final inset:I

.field private final paint:Landroid/graphics/Paint;

.field private final thickness:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/HomeEntryDivider;->paint:Landroid/graphics/Paint;

    .line 18
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p1, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/ache/replay/HomeEntryDivider;->inset:I

    .line 19
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/HomeEntryDivider;->thickness:I

    .line 20
    iget-object p1, p0, Lcom/ache/replay/HomeEntryDivider;->paint:Landroid/graphics/Paint;

    const v0, 0x38eedcea

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 21
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 24
    invoke-virtual {p0}, Lcom/ache/replay/HomeEntryDivider;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 25
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/ache/replay/HomeEntryDivider;->inset:I

    add-int/2addr v1, v2

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lcom/ache/replay/HomeEntryDivider;->inset:I

    sub-int/2addr v1, v2

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/ache/replay/HomeEntryDivider;->thickness:I

    add-int/2addr v0, v1

    int-to-float v6, v0

    iget-object v7, p0, Lcom/ache/replay/HomeEntryDivider;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 27
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 40
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/ache/replay/HomeEntryDivider;->paint:Landroid/graphics/Paint;

    mul-int/lit8 p1, p1, 0x38

    int-to-float p1, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 31
    invoke-virtual {p0}, Lcom/ache/replay/HomeEntryDivider;->invalidateSelf()V

    .line 32
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/ache/replay/HomeEntryDivider;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 36
    invoke-virtual {p0}, Lcom/ache/replay/HomeEntryDivider;->invalidateSelf()V

    .line 37
    return-void
.end method
