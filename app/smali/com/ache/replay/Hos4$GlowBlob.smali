.class Lcom/ache/replay/Hos4$GlowBlob;
.super Landroid/view/View;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GlowBlob"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final sizePx:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 8

    .line 768
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 769
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 770
    iput-object p1, p0, Lcom/ache/replay/Hos4$GlowBlob;->p:Landroid/graphics/Paint;

    .line 771
    iput p3, p0, Lcom/ache/replay/Hos4$GlowBlob;->sizePx:I

    .line 772
    int-to-float p3, p3

    const/high16 v0, 0x40000000    # 2.0f

    div-float v4, p3, v0

    .line 773
    const p3, 0xffffff

    and-int/2addr p3, p2

    .line 774
    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 v1, 0x33000000

    or-int/2addr v1, p3

    filled-new-array {p2, v1, p3}, [I

    move-result-object v5

    const/4 p2, 0x3

    new-array v6, p2, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v0

    move v2, v4

    move v3, v4

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 775
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 779
    iget v0, p0, Lcom/ache/replay/Hos4$GlowBlob;->sizePx:I

    .line 780
    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/ache/replay/Hos4$GlowBlob;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 781
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 785
    iget p1, p0, Lcom/ache/replay/Hos4$GlowBlob;->sizePx:I

    .line 786
    invoke-virtual {p0, p1, p1}, Lcom/ache/replay/Hos4$GlowBlob;->setMeasuredDimension(II)V

    .line 787
    return-void
.end method
