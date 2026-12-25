.class final Lcom/ache/replay/GlassUi$Panel;
.super Landroid/graphics/drawable/Drawable;
.source "GlassUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/GlassUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Panel"
.end annotation


# instance fields
.field alpha:I

.field clear:Z

.field color:I

.field final density:F

.field edge:I

.field final frame:Landroid/graphics/RectF;

.field frosting:Landroid/graphics/BitmapShader;

.field final last:Landroid/graphics/Matrix;

.field final local:Landroid/graphics/Matrix;

.field opacity:I

.field final original:Landroid/graphics/drawable/Drawable;

.field final paint:Landroid/graphics/Paint;

.field radius:F

.field rim:Landroid/graphics/Shader;

.field final settingsGroup:Z

.field final transform:Landroid/graphics/Matrix;

.field version:I

.field final view:Landroid/view/View;

.field final wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Landroid/graphics/drawable/Drawable;FZ)V
    .locals 2

    .line 243
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 234
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    .line 235
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    .line 236
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->last:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->transform:Landroid/graphics/Matrix;

    .line 241
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->version:I

    const/16 v0, 0x55

    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->opacity:I

    const/16 v0, 0xff

    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->alpha:I

    .line 244
    iput-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    .line 245
    iput-object p2, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    .line 246
    iput-object p3, p0, Lcom/ache/replay/GlassUi$Panel;->original:Landroid/graphics/drawable/Drawable;

    .line 247
    iput p4, p0, Lcom/ache/replay/GlassUi$Panel;->density:F

    .line 248
    iput-boolean p5, p0, Lcom/ache/replay/GlassUi$Panel;->settingsGroup:Z

    .line 249
    return-void
.end method

.method private updateRim()V
    .locals 9

    .line 299
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_1

    .line 300
    :cond_0
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    .line 301
    iget-boolean v1, p0, Lcom/ache/replay/GlassUi$Panel;->clear:Z

    if-eqz v1, :cond_1

    const v1, -0x45001201

    goto :goto_0

    :cond_1
    const v1, -0x6b001406

    :goto_0
    iget v6, p0, Lcom/ache/replay/GlassUi$Panel;->edge:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x41000000    # 8.0f

    or-int/2addr v6, v7

    const v7, 0x29ffffff

    filled-new-array {v1, v7, v6}, [I

    move-result-object v6

    const/4 v1, 0x3

    new-array v7, v1, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->rim:Landroid/graphics/Shader;

    .line 303
    return-void

    .line 299
    :cond_2
    :goto_1
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eeb851f    # 0.46f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 306
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 307
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    const v1, -0xdbdfcf

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 308
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frosting:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 309
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/ache/replay/GlassUi$Panel;->alpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 310
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v1, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    iget-object v3, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 312
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 313
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->color:I

    if-nez v2, :cond_0

    invoke-static {}, Lcom/ache/replay/GlassUi;->access$100()I

    move-result v2

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->color:I

    :goto_0
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 314
    const/16 v0, 0x64

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->opacity:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v2, 0x46

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 315
    iget-boolean v2, p0, Lcom/ache/replay/GlassUi$Panel;->settingsGroup:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/ache/replay/GlassUi$Panel;->clear:Z

    if-eqz v2, :cond_1

    const v2, 0x3ef0a3d7    # 0.47f

    goto :goto_1

    :cond_1
    const v2, 0x3f266666    # 0.65f

    goto :goto_1

    :cond_2
    iget-boolean v2, p0, Lcom/ache/replay/GlassUi$Panel;->clear:Z

    if-eqz v2, :cond_3

    const v2, 0x3e9eb852    # 0.31f

    goto :goto_1

    :cond_3
    const v2, 0x3f07ae14    # 0.53f

    .line 316
    :goto_1
    const/high16 v3, 0x42c80000    # 100.0f

    cmpl-float v3, v0, v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-nez v3, :cond_4

    move v2, v4

    goto :goto_2

    :cond_4
    const/high16 v3, 0x42aa0000    # 85.0f

    sub-float/2addr v0, v3

    const v3, 0x3be56042    # 0.007f

    mul-float/2addr v0, v3

    add-float/2addr v2, v0

    .line 317
    :goto_2
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/ache/replay/GlassUi$Panel;->alpha:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 318
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    iget v3, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    iget-object v5, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 320
    const v0, 0x3f4ccccd    # 0.8f

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->density:F

    mul-float/2addr v2, v0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 321
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 322
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 323
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/ache/replay/GlassUi$Panel;->rim:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 324
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/ache/replay/GlassUi$Panel;->alpha:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 325
    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 326
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float v4, v2, v0

    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float v5, v2, v0

    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float v6, v2, v0

    iget-object v2, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float v7, v2, v0

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    sub-float/2addr v2, v0

    .line 327
    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget v2, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    sub-float/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget-object v10, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    .line 326
    move-object v3, p1

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 328
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 329
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 334
    const/4 v0, -0x3

    return v0
.end method

.method public getOutline(Landroid/graphics/Outline;)V
    .locals 2

    .line 331
    invoke-virtual {p0}, Lcom/ache/replay/GlassUi$Panel;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 3

    .line 289
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->original:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 290
    new-instance v0, Landroid/graphics/Outline;

    invoke-direct {v0}, Landroid/graphics/Outline;-><init>()V

    .line 291
    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->original:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    .line 292
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/Outline;->getRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Outline;->getRadius()F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41600000    # 14.0f

    iget v1, p0, Lcom/ache/replay/GlassUi$Panel;->density:F

    mul-float/2addr v0, v1

    :goto_0
    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    .line 293
    iget v0, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->radius:F

    .line 294
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frame:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 295
    invoke-direct {p0}, Lcom/ache/replay/GlassUi$Panel;->updateRim()V

    .line 296
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 332
    iput p1, p0, Lcom/ache/replay/GlassUi$Panel;->alpha:I

    invoke-virtual {p0}, Lcom/ache/replay/GlassUi$Panel;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/ache/replay/GlassUi$Panel;->invalidateSelf()V

    return-void
.end method

.method update(Landroid/view/ViewGroup;ZI)V
    .locals 7

    .line 252
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-ne v0, p0, :cond_7

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 253
    :cond_0
    nop

    .line 254
    iget v0, p0, Lcom/ache/replay/GlassUi$Panel;->version:I

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget v1, v1, Lcom/ache/replay/GlassUi$Wallpaper;->generation:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object v0, v0, Lcom/ache/replay/GlassUi$Wallpaper;->blurred:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 255
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object v1, v1, Lcom/ache/replay/GlassUi$Wallpaper;->blurred:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->frosting:Landroid/graphics/BitmapShader;

    .line 256
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget v0, v0, Lcom/ache/replay/GlassUi$Wallpaper;->generation:I

    iput v0, p0, Lcom/ache/replay/GlassUi$Panel;->version:I

    .line 257
    move v0, v2

    goto :goto_0

    .line 259
    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->frosting:Landroid/graphics/BitmapShader;

    if-eqz v1, :cond_4

    .line 260
    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 261
    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->view:Landroid/view/View;

    .line 262
    :goto_1
    if-eq v1, p1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_2

    .line 263
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 264
    iget-object v4, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 265
    iget-object v4, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getScrollX()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {v3}, Landroid/view/View;->getScrollY()I

    move-result v6

    sub-int/2addr v1, v6

    int-to-float v1, v1

    invoke-virtual {v4, v5, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 266
    nop

    .line 267
    move-object v1, v3

    goto :goto_1

    .line 268
    :cond_2
    if-nez v0, :cond_3

    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->last:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_3
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->transform:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 269
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->last:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 270
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object p1, p1, Lcom/ache/replay/GlassUi$Wallpaper;->blurred:Landroid/graphics/Bitmap;

    .line 271
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget v1, v1, Lcom/ache/replay/GlassUi$Wallpaper;->width:I

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    iget-object v3, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget v3, v3, Lcom/ache/replay/GlassUi$Wallpaper;->height:I

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v3, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 272
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object v0, v0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLeft()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/ache/replay/GlassUi$Panel;->wallpaper:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object v1, v1, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 273
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->transform:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 274
    iget-object p1, p0, Lcom/ache/replay/GlassUi$Panel;->frosting:Landroid/graphics/BitmapShader;

    iget-object v0, p0, Lcom/ache/replay/GlassUi$Panel;->local:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 275
    goto :goto_2

    .line 278
    :cond_4
    move v2, v0

    :goto_2
    if-nez v2, :cond_5

    iget-boolean p1, p0, Lcom/ache/replay/GlassUi$Panel;->clear:Z

    if-ne p1, p2, :cond_5

    iget p1, p0, Lcom/ache/replay/GlassUi$Panel;->opacity:I

    if-ne p1, p3, :cond_5

    iget p1, p0, Lcom/ache/replay/GlassUi$Panel;->color:I

    invoke-static {}, Lcom/ache/replay/GlassUi;->access$100()I

    move-result v0

    if-ne p1, v0, :cond_5

    iget p1, p0, Lcom/ache/replay/GlassUi$Panel;->edge:I

    invoke-static {}, Lcom/ache/replay/GlassUi;->access$200()I

    move-result v0

    if-eq p1, v0, :cond_6

    .line 279
    :cond_5
    iput-boolean p2, p0, Lcom/ache/replay/GlassUi$Panel;->clear:Z

    .line 280
    iput p3, p0, Lcom/ache/replay/GlassUi$Panel;->opacity:I

    .line 281
    invoke-static {}, Lcom/ache/replay/GlassUi;->access$100()I

    move-result p1

    iput p1, p0, Lcom/ache/replay/GlassUi$Panel;->color:I

    .line 282
    invoke-static {}, Lcom/ache/replay/GlassUi;->access$200()I

    move-result p1

    iput p1, p0, Lcom/ache/replay/GlassUi$Panel;->edge:I

    .line 283
    invoke-direct {p0}, Lcom/ache/replay/GlassUi$Panel;->updateRim()V

    .line 284
    invoke-virtual {p0}, Lcom/ache/replay/GlassUi$Panel;->invalidateSelf()V

    .line 286
    :cond_6
    return-void

    .line 252
    :cond_7
    :goto_3
    return-void
.end method
