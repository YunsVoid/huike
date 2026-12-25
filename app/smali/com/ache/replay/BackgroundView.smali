.class public Lcom/ache/replay/BackgroundView;
.super Landroid/widget/ImageView;

.field public cropX:F
.field public cropY:F
.field public zoom:F
.field public editable:Z
.field private lastX:F
.field private lastY:F
.field private overflowX:F
.field private overflowY:F

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const/high16 v0, 0x3f000000
    iput v0, p0, Lcom/ache/replay/BackgroundView;->cropX:F
    iput v0, p0, Lcom/ache/replay/BackgroundView;->cropY:F
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/ache/replay/BackgroundView;->zoom:F
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    invoke-static {p1}, Lcom/ache/replay/Settings;->getBgImageUri(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :fallback
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :fallback
    :try_start
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :fallback
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "bg_crop_uri"
    const-string v3, ""
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done
    const/high16 v3, 0x3f000000
    const-string v2, "bg_crop_x"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result v4
    iput v4, p0, Lcom/ache/replay/BackgroundView;->cropX:F
    const-string v2, "bg_crop_y"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result v4
    iput v4, p0, Lcom/ache/replay/BackgroundView;->cropY:F
    const/high16 v3, 0x3f800000
    const-string v2, "bg_crop_zoom"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result v4
    iput v4, p0, Lcom/ache/replay/BackgroundView;->zoom:F
    goto :done
    :failed
    move-exception v1
    :fallback
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "bg"
    const-string v3, "drawable"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V
    :done
    return-void
.end method

.method public updateCrop()V
    .locals 10
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
    if-lez v1, :done
    if-lez v2, :done
    int-to-float v1, v1
    int-to-float v2, v2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v4
    if-lez v3, :done
    if-lez v4, :done
    int-to-float v3, v3
    int-to-float v4, v4
    div-float v5, v3, v1
    div-float v6, v4, v2
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F
    move-result v5
    iget v6, p0, Lcom/ache/replay/BackgroundView;->zoom:F
    const/high16 v7, 0x3f800000
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F
    move-result v6
    mul-float/2addr v5, v6
    mul-float/2addr v1, v5
    mul-float/2addr v2, v5
    sub-float/2addr v1, v3
    sub-float/2addr v2, v4
    iput v1, p0, Lcom/ache/replay/BackgroundView;->overflowX:F
    iput v2, p0, Lcom/ache/replay/BackgroundView;->overflowY:F
    iget v3, p0, Lcom/ache/replay/BackgroundView;->cropX:F
    iget v4, p0, Lcom/ache/replay/BackgroundView;->cropY:F
    mul-float/2addr v1, v3
    mul-float/2addr v2, v4
    neg-float v1, v1
    neg-float v2, v2
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V
    invoke-virtual {v0, v5, v5}, Landroid/graphics/Matrix;->setScale(FF)V
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
    :done
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->onSizeChanged(IIII)V
    invoke-virtual {p0}, Lcom/ache/replay/BackgroundView;->updateCrop()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    iget-boolean v0, p0, Lcom/ache/replay/BackgroundView;->editable:Z
    if-nez v0, :edit
    const/4 v0, 0x0
    return v0
    :edit
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    const/4 v3, 0x2
    if-ne v2, v3, :remember
    const/4 v6, 0x0
    const/high16 v7, 0x3f800000
    iget v2, p0, Lcom/ache/replay/BackgroundView;->overflowX:F
    cmpl-float v3, v2, v6
    if-lez v3, :vertical
    iget v3, p0, Lcom/ache/replay/BackgroundView;->lastX:F
    sub-float v3, v0, v3
    div-float/2addr v3, v2
    iget v4, p0, Lcom/ache/replay/BackgroundView;->cropX:F
    sub-float/2addr v4, v3
    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F
    move-result v4
    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F
    move-result v4
    iput v4, p0, Lcom/ache/replay/BackgroundView;->cropX:F
    :vertical
    iget v2, p0, Lcom/ache/replay/BackgroundView;->overflowY:F
    cmpl-float v3, v2, v6
    if-lez v3, :update
    iget v3, p0, Lcom/ache/replay/BackgroundView;->lastY:F
    sub-float v3, v1, v3
    div-float/2addr v3, v2
    iget v4, p0, Lcom/ache/replay/BackgroundView;->cropY:F
    sub-float/2addr v4, v3
    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F
    move-result v4
    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F
    move-result v4
    iput v4, p0, Lcom/ache/replay/BackgroundView;->cropY:F
    :update
    invoke-virtual {p0}, Lcom/ache/replay/BackgroundView;->updateCrop()V
    :remember
    iput v0, p0, Lcom/ache/replay/BackgroundView;->lastX:F
    iput v1, p0, Lcom/ache/replay/BackgroundView;->lastY:F
    const/4 v0, 0x1
    return v0
.end method
