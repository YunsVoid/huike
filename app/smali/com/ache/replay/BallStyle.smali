.class public Lcom/ache/replay/BallStyle;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.field view:Landroid/view/View;
.field prefs:Landroid/content/SharedPreferences;
.field image:Landroid/graphics/drawable/Drawable;
.field path:Landroid/graphics/Path;
.field active:Z

.method public constructor <init>(Landroid/view/View;)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    new-instance v0, Landroid/graphics/Path;
    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/ache/replay/BallStyle;->path:Landroid/graphics/Path;
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, Lcom/ache/replay/BallStyle;->prefs:Landroid/content/SharedPreferences;
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    invoke-direct {p0}, Lcom/ache/replay/BallStyle;->load()V
    invoke-virtual {p0}, Lcom/ache/replay/BallStyle;->resize()V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/ache/replay/BallStyle;->touch(Z)V
    return-void
.end method

.method private load()V
    .locals 7
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/ache/replay/BallStyle;->image:Landroid/graphics/drawable/Drawable;
    :try_start
    iget-object v1, p0, Lcom/ache/replay/BallStyle;->prefs:Landroid/content/SharedPreferences;
    const-string v2, "ball_icon"
    const-string v3, ""
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :done
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    iget-object v2, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
    new-instance v4, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v5, 0x1
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    const/4 v6, 0x0
    invoke-static {v0, v6, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    const/4 v0, 0x0
    iget v5, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I
    move-result v5
    const/4 v6, 0x1
    :sample
    const/16 v2, 0x100
    if-le v5, v2, :decode
    div-int/lit8 v5, v5, 0x2
    mul-int/lit8 v6, v6, 0x2
    goto :sample
    :decode
    iput v6, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 v2, 0x0
    iput-boolean v2, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
    const/4 v2, 0x0
    invoke-static {v0, v2, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    const/4 v0, 0x0
    if-eqz v1, :done
    iget-object v2, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;
    invoke-direct {v3, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    const/4 v2, 0x1
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V
    iput-object v3, p0, Lcom/ache/replay/BallStyle;->image:Landroid/graphics/drawable/Drawable;
    :try_end
    .catchall {:try_start .. :try_end} :failed
    :done
    return-void
    :failed
    move-exception v1
    if-eqz v0, :done
    :close_start
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :close_end
    .catchall {:close_start .. :close_end} :ignored
    return-void
    :ignored
    move-exception v1
    return-void
.end method

.method public touch(Z)V
    .locals 4
    iput-boolean p1, p0, Lcom/ache/replay/BallStyle;->active:Z
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
    const/4 v1, 0x1
    invoke-direct {p0, v1}, Lcom/ache/replay/BallStyle;->alpha(Z)V
    if-nez p1, :done
    const-wide/16 v2, 0xbb8
    invoke-virtual {v0, p0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :done
    return-void
.end method

.method private alpha(Z)V
    .locals 5
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->prefs:Landroid/content/SharedPreferences;
    const-string v1, "ball_active"
    const/16 v2, 0x5a
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    if-nez p1, :apply
    const-string v1, "ball_idle"
    const/16 v3, 0x23
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I
    move-result v2
    :apply
    int-to-float v2, v2
    const/high16 v3, 0x42c80000
    div-float/2addr v2, v3
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    const-wide/16 v3, 0xfa
    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public run()V
    .locals 1
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/ache/replay/BallStyle;->alpha(Z)V
    return-void
.end method

.method public close()V
    .locals 1
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->prefs:Landroid/content/SharedPreferences;
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2
    const-string v0, "ball_icon"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :alpha
    invoke-direct {p0}, Lcom/ache/replay/BallStyle;->load()V
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :alpha
    const-string v0, "ball_size_dp"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :opacity
    invoke-virtual {p0}, Lcom/ache/replay/BallStyle;->resize()V
    :opacity
    const-string v0, "ball_"
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done
    iget-boolean v0, p0, Lcom/ache/replay/BallStyle;->active:Z
    invoke-direct {p0, v0}, Lcom/ache/replay/BallStyle;->alpha(Z)V
    :done
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)Z
    .locals 10
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->image:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :none
    iget-object v1, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v3
    int-to-float v2, v2
    int-to-float v3, v3
    const/high16 v4, 0x40000000
    div-float/2addr v2, v4
    div-float/2addr v3, v4
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F
    move-result v4
    const/high16 v5, 0x3f800000
    mul-float/2addr v4, v5
    iget-object v1, p0, Lcom/ache/replay/BallStyle;->path:Landroid/graphics/Path;
    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v6
    int-to-float v5, v5
    int-to-float v6, v6
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F
    move-result v7
    div-float/2addr v4, v7
    mul-float/2addr v5, v4
    mul-float/2addr v6, v4
    sub-float v7, v2, v5
    sub-float v8, v3, v6
    add-float/2addr v2, v5
    add-float/2addr v3, v6
    float-to-int v7, v7
    float-to-int v8, v8
    float-to-int v2, v2
    float-to-int v3, v3
    invoke-virtual {v0, v7, v8, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    const/4 v0, 0x1
    return v0
    :none
    const/4 v0, 0x0
    return v0
.end method

.method public resize()V
    .locals 6
    iget-object v0, p0, Lcom/ache/replay/BallStyle;->view:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "ball_size_dp"
    const/16 v3, 0x34
    invoke-static {v1, v2, v3}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    int-to-float v2, v2
    invoke-static {v1, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    if-eqz v3, :done
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
    instance-of v4, v3, Landroid/view/WindowManager$LayoutParams;
    if-eqz v4, :preview
    :try_start
    const-string v4, "window"
    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/WindowManager;
    invoke-interface {v1, v0, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end
    .catchall {:try_start .. :try_end} :failed
    return-void
    :preview
    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :done
    return-void
    :failed
    move-exception v0
    return-void
.end method
