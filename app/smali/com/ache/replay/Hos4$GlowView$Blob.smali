.class Lcom/ache/replay/Hos4$GlowView$Blob;
.super Ljava/lang/Object;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4$GlowView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Blob"
.end annotation


# instance fields
.field angle:D

.field maxAlpha:I

.field orbit:F

.field paint:Landroid/graphics/Paint;

.field periodMs:J

.field phase0:F

.field final rect:Landroid/graphics/RectF;

.field rgb:I

.field size:F

.field speed:F


# direct methods
.method constructor <init>(FFFFII)V
    .locals 2

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->rect:Landroid/graphics/RectF;

    .line 336
    float-to-double v0, p1

    iput-wide v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    .line 337
    iput p2, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->orbit:F

    .line 338
    iput p3, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->speed:F

    .line 339
    iput p4, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->size:F

    .line 340
    const p1, 0xffffff

    and-int/2addr p1, p5

    iput p1, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    .line 341
    iput p6, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->maxAlpha:I

    .line 342
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    .line 343
    iput-object p1, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->paint:Landroid/graphics/Paint;

    .line 344
    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    iget p3, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    const/high16 p4, -0x1000000

    or-int/2addr p3, p4

    sget-object p4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, p4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 345
    return-void
.end method


# virtual methods
.method advance(F)V
    .locals 6

    .line 348
    iget-wide v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    float-to-double v2, p1

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    iget p1, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->speed:F

    float-to-double v4, p1

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 349
    iput-wide v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    .line 350
    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    cmpl-double p1, v0, v2

    if-gez p1, :cond_0

    const-wide v4, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    cmpg-double p1, v0, v4

    if-gtz p1, :cond_1

    .line 351
    :cond_0
    rem-double/2addr v0, v2

    iput-wide v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    .line 353
    :cond_1
    return-void
.end method

.method currentAlpha(J)I
    .locals 4

    .line 356
    iget-wide v0, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->periodMs:J

    .line 357
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 358
    iget p1, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->maxAlpha:I

    return p1

    .line 363
    :cond_0
    rem-long/2addr p1, v0

    long-to-double p1, p1

    long-to-double v0, v0

    div-double/2addr p1, v0

    .line 364
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p1, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, v0

    iget v2, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->phase0:F

    float-to-double v2, v2

    add-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    .line 365
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr p1, v2

    div-double/2addr p1, v0

    double-to-float p1, p1

    .line 366
    iget p2, p0, Lcom/ache/replay/Hos4$GlowView$Blob;->maxAlpha:I

    int-to-float p2, p2

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3e800000    # 0.25f

    add-float/2addr p1, v0

    mul-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method
