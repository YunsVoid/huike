.class public Lcom/ache/replay/Hos4$GlowView;
.super Landroid/view/View;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GlowView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/Hos4$GlowView$Blob;
    }
.end annotation


# static fields
.field private static final MAX_SMALL:I = 0xff


# instance fields
.field private lastVH:F

.field private lastVTheme:I

.field private lastVW:F

.field private mAlphaScale:F

.field private mAnimating:Z

.field private final mBig:[Lcom/ache/replay/Hos4$GlowView$Blob;

.field private mDot:Landroid/graphics/Bitmap;

.field private mGrain:Landroid/graphics/Bitmap;

.field private mPaletteKey:I

.field private final mRand:Ljava/util/Random;

.field private final mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

.field private final mTick:Ljava/lang/Runnable;

.field private final p:Landroid/graphics/Paint;

.field private final pBase:Landroid/graphics/Paint;

.field private final pFieldA:Landroid/graphics/Paint;

.field private final pFieldB:Landroid/graphics/Paint;

.field private final pGrain:Landroid/graphics/Paint;

.field private final pVignette:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 27

    .line 253
    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 113
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lcom/ache/replay/Hos4$GlowView;->mAlphaScale:F

    .line 114
    const/high16 v2, -0x80000000

    iput v2, v1, Lcom/ache/replay/Hos4$GlowView;->mPaletteKey:I

    .line 116
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->pBase:Landroid/graphics/Paint;

    .line 117
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->pFieldA:Landroid/graphics/Paint;

    .line 118
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->pFieldB:Landroid/graphics/Paint;

    .line 119
    new-instance v3, Landroid/graphics/Paint;

    const/4 v5, 0x2

    invoke-direct {v3, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->pGrain:Landroid/graphics/Paint;

    .line 120
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->pVignette:Landroid/graphics/Paint;

    .line 122
    const/high16 v3, -0x40800000    # -1.0f

    iput v3, v1, Lcom/ache/replay/Hos4$GlowView;->lastVW:F

    .line 123
    iput v3, v1, Lcom/ache/replay/Hos4$GlowView;->lastVH:F

    .line 124
    iput v2, v1, Lcom/ache/replay/Hos4$GlowView;->lastVTheme:I

    .line 254
    nop

    .line 255
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v1, Lcom/ache/replay/Hos4$GlowView;->p:Landroid/graphics/Paint;

    .line 256
    iput-boolean v4, v1, Lcom/ache/replay/Hos4$GlowView;->mAnimating:Z

    .line 257
    new-instance v2, Lcom/ache/replay/Hos4$GlowView$Blob;

    const/4 v6, 0x0

    const v7, 0x3f733333    # 0.95f

    const v8, 0x3f59999a    # 0.85f

    const v9, 0x3f4ccccd    # 0.8f

    const v10, 0xff9a4d

    const/16 v11, 0xd8

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    new-instance v3, Lcom/ache/replay/Hos4$GlowView$Blob;

    const v13, 0x3ff33333    # 1.9f

    const v14, 0x3f1eb852    # 0.62f

    const v15, -0x40f33333    # -0.55f

    const v16, 0x3f147ae1    # 0.58f

    const v17, 0xffc46b

    const/16 v18, 0x8a

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    new-instance v12, Lcom/ache/replay/Hos4$GlowView$Blob;

    const v6, 0x4059999a    # 3.4f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f333333    # 0.7f

    const v9, 0x3f3851ec    # 0.72f

    const v10, 0x5a3e7a

    const/16 v11, 0xc0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    new-instance v5, Lcom/ache/replay/Hos4$GlowView$Blob;

    const v14, 0x4099999a    # 4.8f

    const v15, 0x3f0ccccd    # 0.55f

    const v16, -0x408ccccd    # -0.95f

    const v17, 0x3ee147ae    # 0.44f

    const v18, 0x4e6ba8

    const/16 v19, 0x70

    move-object v13, v5

    invoke-direct/range {v13 .. v19}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    new-instance v6, Lcom/ache/replay/Hos4$GlowView$Blob;

    const v21, 0x40bccccd    # 5.9f

    const v22, 0x3f47ae14    # 0.78f

    const v23, 0x3f1eb852    # 0.62f

    const v24, 0x3f051eb8    # 0.52f

    const v25, 0x8a4a2a    # 1.2699904E-38f

    const/16 v26, 0x90

    move-object/from16 v20, v6

    invoke-direct/range {v20 .. v26}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    filled-new-array {v2, v3, v12, v5, v6}, [Lcom/ache/replay/Hos4$GlowView$Blob;

    move-result-object v2

    iput-object v2, v1, Lcom/ache/replay/Hos4$GlowView;->mBig:[Lcom/ache/replay/Hos4$GlowView$Blob;

    .line 258
    const/16 v2, 0xff

    new-array v3, v2, [Lcom/ache/replay/Hos4$GlowView$Blob;

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

    .line 259
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    .line 260
    new-instance v3, Lcom/ache/replay/Hos4$GlowView$1;

    invoke-direct {v3, v1}, Lcom/ache/replay/Hos4$GlowView$1;-><init>(Lcom/ache/replay/Hos4$GlowView;)V

    iput-object v3, v1, Lcom/ache/replay/Hos4$GlowView;->mTick:Ljava/lang/Runnable;

    .line 286
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "animator_duration_scale"

    invoke-static {v5, v6, v0}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    const/4 v5, 0x0

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_0

    .line 287
    move v4, v3

    .line 289
    :cond_0
    iput-boolean v4, v1, Lcom/ache/replay/Hos4$GlowView;->mAnimating:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    goto :goto_0

    .line 290
    :catchall_0
    move-exception v0

    .line 292
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/Hos4$GlowView;->buildDot()V

    .line 293
    nop

    :goto_1
    if-ge v3, v2, :cond_1

    .line 294
    iget-object v0, v1, Lcom/ache/replay/Hos4$GlowView;->mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

    int-to-long v4, v3

    const-wide/16 v6, 0x28

    mul-long/2addr v4, v6

    invoke-direct {v1, v4, v5}, Lcom/ache/replay/Hos4$GlowView;->randomBlob(J)Lcom/ache/replay/Hos4$GlowView$Blob;

    move-result-object v4

    aput-object v4, v0, v3

    .line 293
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 296
    :cond_1
    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/Hos4$GlowView;)[Lcom/ache/replay/Hos4$GlowView$Blob;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/ache/replay/Hos4$GlowView;->mBig:[Lcom/ache/replay/Hos4$GlowView$Blob;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ache/replay/Hos4$GlowView;)[Lcom/ache/replay/Hos4$GlowView$Blob;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/ache/replay/Hos4$GlowView;->mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/Hos4$GlowView;)Z
    .locals 0

    .line 103
    iget-boolean p0, p0, Lcom/ache/replay/Hos4$GlowView;->mAnimating:Z

    return p0
.end method

.method private applyPalette()V
    .locals 6

    .line 202
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ache/replay/Settings;->getBgTheme(Landroid/content/Context;)I

    move-result v0

    .line 203
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/ache/replay/Settings;->getBgHue(Landroid/content/Context;)I

    move-result v1

    .line 204
    mul-int/lit16 v2, v0, 0x3e8

    const/4 v3, 0x0

    const/4 v4, 0x5

    if-ne v0, v4, :cond_0

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    add-int/2addr v2, v5

    .line 205
    iget v5, p0, Lcom/ache/replay/Hos4$GlowView;->mPaletteKey:I

    if-ne v2, v5, :cond_1

    .line 206
    return-void

    .line 208
    :cond_1
    iput v2, p0, Lcom/ache/replay/Hos4$GlowView;->mPaletteKey:I

    .line 209
    if-ne v0, v4, :cond_2

    int-to-float v1, v1

    goto :goto_1

    :cond_2
    sget-object v1, Lcom/ache/replay/Settings;->BG_HUE:[F

    aget v1, v1, v0

    .line 210
    :goto_1
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gez v2, :cond_3

    .line 211
    return-void

    .line 213
    :cond_3
    iget-object v2, p0, Lcom/ache/replay/Hos4$GlowView;->mBig:[Lcom/ache/replay/Hos4$GlowView$Blob;

    sget-object v4, Lcom/ache/replay/Settings;->BG_SPREAD:[F

    aget v4, v4, v0

    sget-object v5, Lcom/ache/replay/Settings;->BG_SAT:[F

    aget v5, v5, v0

    invoke-static {v2, v1, v4, v5}, Lcom/ache/replay/Hos4$GlowView;->recolour([Lcom/ache/replay/Hos4$GlowView$Blob;FFF)V

    .line 214
    iget-object v2, p0, Lcom/ache/replay/Hos4$GlowView;->mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

    sget-object v4, Lcom/ache/replay/Settings;->BG_SPREAD:[F

    aget v4, v4, v0

    sget-object v5, Lcom/ache/replay/Settings;->BG_SAT:[F

    aget v5, v5, v0

    invoke-static {v2, v1, v4, v5}, Lcom/ache/replay/Hos4$GlowView;->recolour([Lcom/ache/replay/Hos4$GlowView$Blob;FFF)V

    .line 216
    :try_start_0
    const-string v2, "ReplayBg"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e3b\u9898="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/ache/replay/Settings;->BG_THEME_NAMES:[Ljava/lang/String;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u76ee\u6807\u8272\u76f8="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u57fa\u8272="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Lcom/ache/replay/Settings;->BG_BASE:[I

    aget v0, v4, v0

    .line 217
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5927\u5149\u65910="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/Hos4$GlowView;->mBig:[Lcom/ache/replay/Hos4$GlowView$Blob;

    aget-object v1, v1, v3

    iget v1, v1, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    .line 218
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5c0f\u5149\u65910="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/Hos4$GlowView;->mSmall:[Lcom/ache/replay/Hos4$GlowView$Blob;

    aget-object v1, v1, v3

    iget v1, v1, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    .line 219
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    goto :goto_2

    .line 220
    :catchall_0
    move-exception v0

    .line 222
    :goto_2
    return-void
.end method

.method private blob(Landroid/graphics/Canvas;FFFII)V
    .locals 9

    .line 459
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    shl-int/lit8 v1, p6, 0x18

    or-int/2addr v1, p5

    mul-int/lit8 p6, p6, 0x2d

    div-int/lit8 p6, p6, 0x64

    shl-int/lit8 p6, p6, 0x18

    or-int/2addr p6, p5

    filled-new-array {v1, p6, p5}, [I

    move-result-object v5

    const/4 p5, 0x3

    new-array v6, p5, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 460
    iget-object p5, p0, Lcom/ache/replay/Hos4$GlowView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 461
    iget-object p1, p0, Lcom/ache/replay/Hos4$GlowView;->p:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 462
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildDot()V
    .locals 12

    .line 300
    const/16 v0, 0x1000

    new-array v0, v0, [I

    .line 301
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x40

    if-ge v2, v3, :cond_2

    .line 302
    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    .line 303
    int-to-float v5, v4

    const/high16 v6, 0x42000000    # 32.0f

    sub-float/2addr v5, v6

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v5, v7

    float-to-double v8, v5

    int-to-float v5, v2

    sub-float/2addr v5, v6

    add-float/2addr v5, v7

    float-to-double v10, v5

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v5, v7

    div-float/2addr v5, v6

    .line 304
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v7, v5, v6

    if-ltz v7, :cond_0

    .line 305
    move v5, v1

    goto :goto_2

    .line 307
    :cond_0
    sub-float/2addr v6, v5

    .line 308
    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v5, v6

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 310
    :goto_2
    mul-int/lit8 v6, v2, 0x40

    add-int/2addr v6, v4

    shl-int/lit8 v5, v5, 0x18

    const v7, 0xffffff

    or-int/2addr v5, v7

    aput v5, v0, v6

    .line 302
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 301
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 313
    :cond_2
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v3, v3, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->mDot:Landroid/graphics/Bitmap;

    .line 314
    return-void
.end method

.method private buildGrain()V
    .locals 6

    .line 133
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->mGrain:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 134
    return-void

    .line 136
    :cond_0
    nop

    .line 137
    const/16 v0, 0x4000

    new-array v1, v0, [I

    .line 138
    new-instance v2, Ljava/util/Random;

    const-wide/32 v3, 0x1352840

    invoke-direct {v2, v3, v4}, Ljava/util/Random;-><init>(J)V

    .line 139
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 140
    const/16 v4, 0x14

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    shl-int/lit8 v4, v4, 0x18

    const v5, 0xffffff

    or-int/2addr v4, v5

    aput v4, v1, v3

    .line 139
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 142
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x80

    invoke-static {v1, v2, v2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->mGrain:Landroid/graphics/Bitmap;

    .line 143
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pGrain:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/BitmapShader;

    iget-object v2, p0, Lcom/ache/replay/Hos4$GlowView;->mGrain:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 145
    return-void
.end method

.method private static darken(IF)I
    .locals 3

    .line 148
    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    shr-int/lit8 v1, p0, 0x10

    const/16 v2, 0xff

    and-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    .line 149
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shr-int/lit8 v1, p0, 0x8

    and-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    .line 150
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/2addr p0, v2

    int-to-float p0, p0

    mul-float/2addr p0, p1

    float-to-int p0, p0

    .line 151
    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    or-int/2addr p0, v0

    .line 148
    return p0
.end method

.method private drawOrbit(Landroid/graphics/Canvas;Lcom/ache/replay/Hos4$GlowView$Blob;FFFFJ)V
    .locals 2

    .line 443
    invoke-virtual {p2, p7, p8}, Lcom/ache/replay/Hos4$GlowView$Blob;->currentAlpha(J)I

    move-result p7

    .line 444
    const/4 p8, 0x2

    if-gt p7, p8, :cond_0

    .line 445
    return-void

    .line 447
    :cond_0
    iget-wide v0, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p8, v0

    mul-float/2addr p8, p5

    iget v0, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->orbit:F

    mul-float/2addr p8, v0

    add-float/2addr p3, p8

    .line 448
    iget-wide v0, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->angle:D

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p8, v0

    mul-float/2addr p8, p5

    iget p5, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->orbit:F

    mul-float/2addr p8, p5

    add-float/2addr p4, p8

    .line 449
    iget p5, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->size:F

    mul-float/2addr p6, p5

    const p5, 0x3f0ccccd    # 0.55f

    mul-float/2addr p6, p5

    .line 450
    const/high16 p5, 0x3f800000    # 1.0f

    cmpg-float p5, p6, p5

    if-gez p5, :cond_1

    .line 451
    return-void

    .line 453
    :cond_1
    iget-object p5, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->paint:Landroid/graphics/Paint;

    int-to-float p7, p7

    iget p8, p0, Lcom/ache/replay/Hos4$GlowView;->mAlphaScale:F

    mul-float/2addr p7, p8

    float-to-int p7, p7

    const/16 p8, 0xff

    invoke-static {p8, p7}, Ljava/lang/Math;->min(II)I

    move-result p7

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 454
    iget-object p5, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->rect:Landroid/graphics/RectF;

    sub-float p7, p3, p6

    sub-float p8, p4, p6

    add-float/2addr p3, p6

    add-float/2addr p4, p6

    invoke-virtual {p5, p7, p8, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 455
    iget-object p3, p0, Lcom/ache/replay/Hos4$GlowView;->mDot:Landroid/graphics/Bitmap;

    const/4 p4, 0x0

    move-object p5, p4

    check-cast p5, Landroid/graphics/Rect;

    iget-object p5, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->rect:Landroid/graphics/RectF;

    iget-object p2, p2, Lcom/ache/replay/Hos4$GlowView$Blob;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 456
    return-void
.end method

.method private static lighten(IF)I
    .locals 4

    .line 189
    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    shr-int/lit8 v1, p0, 0x10

    const/16 v2, 0xff

    and-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p1

    const/high16 v3, 0x40c00000    # 6.0f

    add-float/2addr v1, v3

    float-to-int v1, v1

    .line 190
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shr-int/lit8 v1, p0, 0x8

    and-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p1

    add-float/2addr v1, v3

    float-to-int v1, v1

    .line 191
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/2addr p0, v2

    int-to-float p0, p0

    mul-float/2addr p0, p1

    const/high16 p1, 0x41000000    # 8.0f

    add-float/2addr p0, p1

    float-to-int p0, p0

    .line 192
    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    or-int/2addr p0, v0

    .line 189
    return p0
.end method

.method private prepareBackdrop(FFI)V
    .locals 11

    .line 156
    iget v0, p0, Lcom/ache/replay/Hos4$GlowView;->lastVW:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ache/replay/Hos4$GlowView;->lastVH:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ache/replay/Hos4$GlowView;->lastVTheme:I

    if-ne p3, v0, :cond_0

    .line 157
    return-void

    .line 159
    :cond_0
    iput p1, p0, Lcom/ache/replay/Hos4$GlowView;->lastVW:F

    .line 160
    iput p2, p0, Lcom/ache/replay/Hos4$GlowView;->lastVH:F

    .line 161
    iput p3, p0, Lcom/ache/replay/Hos4$GlowView;->lastVTheme:I

    .line 162
    invoke-direct {p0}, Lcom/ache/replay/Hos4$GlowView;->buildGrain()V

    .line 163
    sget-object v0, Lcom/ache/replay/Settings;->BG_BASE:[I

    aget v0, v0, p3

    .line 165
    const v1, 0x3ff9999a    # 1.95f

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4$GlowView;->lighten(IF)I

    move-result v7

    .line 166
    const v1, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4$GlowView;->darken(IF)I

    move-result v8

    .line 167
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pBase:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v1

    move v6, p2

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 170
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pVignette:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, p1, v1

    const v1, 0x3ee147ae    # 0.44f

    mul-float v3, p2, v1

    .line 171
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v4, v1

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v9, 0x0

    filled-new-array {v9, v9, v1}, [I

    move-result-object v5

    const/4 v10, 0x3

    new-array v6, v10, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 170
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 176
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pFieldA:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v1, 0x3f2e147b    # 0.68f

    mul-float v2, p1, v1

    const v1, 0x3cf5c28f    # 0.03f

    mul-float v3, p2, v1

    .line 177
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v1

    sget-object v1, Lcom/ache/replay/Settings;->BG_FIELD_A:[I

    aget v1, v1, p3

    sget-object v5, Lcom/ache/replay/Settings;->BG_FIELD_A:[I

    aget v5, v5, p3

    ushr-int/lit8 v5, v5, 0x1

    const/high16 v6, 0x7f000000

    and-int/2addr v5, v6

    sget-object v6, Lcom/ache/replay/Settings;->BG_FIELD_A:[I

    aget v6, v6, p3

    const v7, 0xffffff

    and-int/2addr v6, v7

    or-int/2addr v5, v6

    filled-new-array {v1, v5, v9}, [I

    move-result-object v5

    new-array v6, v10, [F

    fill-array-data v6, :array_1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 176
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 182
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pFieldB:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v1, 0x3e23d70a    # 0.16f

    mul-float v2, p1, v1

    const v1, 0x3f70a3d7    # 0.94f

    mul-float v3, p2, v1

    .line 183
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const p2, 0x3f333333    # 0.7f

    mul-float v4, p1, p2

    sget-object p1, Lcom/ache/replay/Settings;->BG_FIELD_B:[I

    aget p1, p1, p3

    filled-new-array {p1, v9}, [I

    move-result-object v5

    const/4 p1, 0x2

    new-array v6, p1, [F

    fill-array-data v6, :array_2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 182
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 186
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private randomBlob(J)Lcom/ache/replay/Hos4$GlowView$Blob;
    .locals 8

    .line 317
    new-instance p1, Lcom/ache/replay/Hos4$GlowView$Blob;

    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v7, 0x40c90e56    # 6.283f

    mul-float v1, p2, v7

    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v0, 0x3f70a3d7    # 0.94f

    mul-float/2addr p2, v0

    const v0, 0x3d75c28f    # 0.06f

    add-float v2, p2, v0

    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p2, v0

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, p2

    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v4, 0x3d99999a    # 0.075f

    mul-float/2addr p2, v4

    const v4, 0x3c9374bc    # 0.018f

    add-float/2addr v4, p2

    const/4 p2, 0x3

    new-array p2, p2, [F

    iget-object v5, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x43b40000    # 360.0f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    aput v5, p2, v6

    iget-object v5, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v6

    const v6, 0x3f0ccccd    # 0.55f

    add-float/2addr v5, v6

    const/4 v6, 0x1

    aput v5, p2, v6

    iget-object v5, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3e8f5c29    # 0.28f

    mul-float/2addr v5, v6

    add-float/2addr v5, v0

    const/4 v0, 0x2

    aput v5, p2, v0

    invoke-static {p2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v5

    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    const/16 v0, 0x5a

    invoke-virtual {p2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p2

    add-int/lit8 v6, p2, 0x26

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/Hos4$GlowView$Blob;-><init>(FFFFII)V

    .line 318
    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    const/16 v0, 0x4e20

    invoke-virtual {p2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p2

    add-int/lit16 p2, p2, 0x1388

    int-to-long v0, p2

    iput-wide v0, p1, Lcom/ache/replay/Hos4$GlowView$Blob;->periodMs:J

    .line 319
    iget-object p2, p0, Lcom/ache/replay/Hos4$GlowView;->mRand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    mul-float/2addr p2, v7

    iput p2, p1, Lcom/ache/replay/Hos4$GlowView$Blob;->phase0:F

    .line 320
    return-object p1
.end method

.method private static recolour([Lcom/ache/replay/Hos4$GlowView$Blob;FFF)V
    .locals 7

    .line 225
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 226
    nop

    .line 227
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 228
    aget-object v3, p0, v2

    .line 229
    if-nez v3, :cond_0

    .line 230
    goto :goto_3

    .line 232
    :cond_0
    iget v4, v3, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    invoke-static {v4, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 237
    rem-int/lit8 v4, v2, 0x7

    int-to-float v4, v4

    const/4 v5, 0x6

    int-to-float v5, v5

    div-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    mul-float/2addr v4, p2

    const/high16 v5, 0x430c0000    # 140.0f

    mul-float/2addr v4, v5

    .line 238
    add-float/2addr v4, p1

    .line 239
    :goto_1
    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    const/high16 v6, 0x43b40000    # 360.0f

    if-gez v5, :cond_1

    .line 240
    add-float/2addr v4, v6

    goto :goto_1

    .line 242
    :cond_1
    :goto_2
    cmpl-float v5, v4, v6

    if-ltz v5, :cond_2

    .line 243
    sub-float/2addr v4, v6

    goto :goto_2

    .line 245
    :cond_2
    aput v4, v0, v1

    .line 246
    const/4 v4, 0x1

    aget v5, v0, v4

    mul-float/2addr v5, p3

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    aput v5, v0, v4

    .line 247
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v4

    const v5, 0xffffff

    and-int/2addr v4, v5

    iput v4, v3, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    .line 248
    iget-object v4, v3, Lcom/ache/replay/Hos4$GlowView$Blob;->paint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/PorterDuffColorFilter;

    iget v3, v3, Lcom/ache/replay/Hos4$GlowView$Blob;->rgb:I

    const/high16 v6, -0x1000000

    or-int/2addr v3, v6

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v3, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 227
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 250
    :cond_3
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 372
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 373
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$GlowView;->mAnimating:Z

    if-eqz v0, :cond_0

    .line 374
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->mTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lcom/ache/replay/Hos4$GlowView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 376
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 380
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 381
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->mTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ache/replay/Hos4$GlowView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 382
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 386
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    .line 387
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 388
    const/4 v0, 0x0

    cmpg-float v1, v4, v0

    if-lez v1, :cond_1

    cmpg-float v0, v5, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 391
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ache/replay/Settings;->getBgTheme(Landroid/content/Context;)I

    move-result v0

    .line 392
    invoke-direct {p0}, Lcom/ache/replay/Hos4$GlowView;->applyPalette()V

    .line 393
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$GlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/ache/replay/Settings;->bgIntensityScale(Landroid/content/Context;)F

    move-result v1

    iput v1, p0, Lcom/ache/replay/Hos4$GlowView;->mAlphaScale:F

    .line 394
    invoke-direct {p0, v4, v5, v0}, Lcom/ache/replay/Hos4$GlowView;->prepareBackdrop(FFI)V

    .line 401
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pBase:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 402
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView;->pBase:Landroid/graphics/Paint;

    const v1, -0xeceae8

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 403
    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v6, p0, Lcom/ache/replay/Hos4$GlowView;->pBase:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 404
    return-void

    .line 389
    :cond_1
    :goto_0
    return-void
.end method
