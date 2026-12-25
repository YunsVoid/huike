.class final Lcom/ache/replay/GlassUi$Wallpaper;
.super Ljava/lang/Object;
.source "GlassUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/GlassUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Wallpaper"
.end annotation


# instance fields
.field blurred:Landroid/graphics/Bitmap;

.field drawable:Landroid/graphics/drawable/Drawable;

.field filter:Landroid/graphics/ColorFilter;

.field generation:I

.field height:I

.field final imageMatrix:Landroid/graphics/Matrix;

.field final view:Landroid/widget/ImageView;

.field width:I


# direct methods
.method constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->imageMatrix:Landroid/graphics/Matrix;

    .line 153
    iput-object p1, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method update()V
    .locals 12

    .line 156
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v1

    .line 158
    iget-object v2, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getHeight()I

    move-result v3

    .line 159
    if-eqz v0, :cond_5

    if-lez v2, :cond_5

    if-gtz v3, :cond_0

    goto/16 :goto_1

    .line 160
    :cond_0
    iget-object v4, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v4

    .line 161
    iget-object v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->drawable:Landroid/graphics/drawable/Drawable;

    if-ne v0, v5, :cond_1

    iget-object v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->filter:Landroid/graphics/ColorFilter;

    if-ne v1, v5, :cond_1

    iget v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->width:I

    if-ne v2, v5, :cond_1

    iget v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->height:I

    if-ne v3, v5, :cond_1

    iget-object v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->imageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4}, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-void

    .line 162
    :cond_1
    iput v2, p0, Lcom/ache/replay/GlassUi$Wallpaper;->width:I

    .line 163
    iput v3, p0, Lcom/ache/replay/GlassUi$Wallpaper;->height:I

    .line 164
    iput-object v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->drawable:Landroid/graphics/drawable/Drawable;

    .line 165
    iput-object v1, p0, Lcom/ache/replay/GlassUi$Wallpaper;->filter:Landroid/graphics/ColorFilter;

    .line 166
    iget-object v5, p0, Lcom/ache/replay/GlassUi$Wallpaper;->imageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 168
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit16 v5, v5, 0x13f

    div-int/lit16 v5, v5, 0x140

    const/4 v6, 0x6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 169
    div-int v6, v2, v5

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    div-int v8, v3, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 170
    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v8, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 171
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 172
    const v11, -0xdbdfcf

    invoke-virtual {v10, v11}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 173
    int-to-float v6, v6

    int-to-float v2, v2

    div-float/2addr v6, v2

    int-to-float v2, v8

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v10, v6, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 174
    instance-of v2, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_4

    move-object v2, v0

    check-cast v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 175
    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 176
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    sget-object v6, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v3, v6, :cond_2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 177
    :cond_2
    if-eqz v2, :cond_3

    .line 178
    new-instance v3, Landroid/graphics/Paint;

    const/4 v6, 0x2

    invoke-direct {v3, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 179
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 180
    invoke-virtual {v10, v4}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 181
    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v10, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 183
    :cond_3
    goto :goto_0

    .line 184
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->draw(Landroid/graphics/Canvas;)V

    .line 186
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v0, v1

    int-to-float v1, v5

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v9, v0}, Lcom/ache/replay/GlassUi;->access$000(Landroid/graphics/Bitmap;I)V

    .line 187
    iput-object v9, p0, Lcom/ache/replay/GlassUi$Wallpaper;->blurred:Landroid/graphics/Bitmap;

    .line 188
    iget v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->generation:I

    add-int/2addr v0, v7

    iput v0, p0, Lcom/ache/replay/GlassUi$Wallpaper;->generation:I

    .line 189
    return-void

    .line 159
    :cond_5
    :goto_1
    return-void
.end method
