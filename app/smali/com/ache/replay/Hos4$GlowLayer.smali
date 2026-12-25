.class Lcom/ache/replay/Hos4$GlowLayer;
.super Landroid/graphics/drawable/Drawable;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GlowLayer"
.end annotation


# instance fields
.field private alpha:I

.field private final p:Landroid/graphics/Paint;

.field private final rgb:I


# direct methods
.method constructor <init>(I)V
    .locals 2

    .line 2124
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2121
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/Hos4$GlowLayer;->p:Landroid/graphics/Paint;

    .line 2122
    const/16 v0, 0x66

    iput v0, p0, Lcom/ache/replay/Hos4$GlowLayer;->alpha:I

    .line 2125
    const v0, 0xffffff

    and-int/2addr p1, v0

    iput p1, p0, Lcom/ache/replay/Hos4$GlowLayer;->rgb:I

    .line 2126
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 2130
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowLayer;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 2131
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 2134
    :cond_0
    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e0f5c29    # 0.14f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 2135
    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 2136
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v0, v3

    .line 2137
    iget-object v10, p0, Lcom/ache/replay/Hos4$GlowLayer;->p:Landroid/graphics/Paint;

    .line 2138
    iget v3, p0, Lcom/ache/replay/Hos4$GlowLayer;->alpha:I

    .line 2139
    iget v4, p0, Lcom/ache/replay/Hos4$GlowLayer;->rgb:I

    .line 2140
    new-instance v11, Landroid/graphics/RadialGradient;

    shl-int/lit8 v5, v3, 0x18

    or-int/2addr v5, v4

    mul-int/lit8 v3, v3, 0x2d

    div-int/lit8 v3, v3, 0x64

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v3, v4

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    const/4 v3, 0x3

    new-array v8, v3, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v11

    move v4, v1

    move v5, v2

    move v6, v0

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2141
    iget-object v3, p0, Lcom/ache/replay/Hos4$GlowLayer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2142
    iget-object p1, p0, Lcom/ache/replay/Hos4$GlowLayer;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2143
    return-void

    .line 2132
    :cond_1
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 2157
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 2147
    iput p1, p0, Lcom/ache/replay/Hos4$GlowLayer;->alpha:I

    .line 2148
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowLayer;->invalidateSelf()V

    .line 2149
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 2153
    return-void
.end method
