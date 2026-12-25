.class public Lcom/ache/replay/LiquidGlassDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "LiquidGlassDrawable.java"


# instance fields
.field private softGlass:Lcom/ache/replay/GlassDrawable;

.field private lastH:F

.field private lastW:F

.field private mAlive:Z

.field private mAnim:Landroid/animation/ValueAnimator;

.field private mPhase:F

.field private mPress:F

.field private mSweep:Landroid/animation/ValueAnimator;

.field private mSweepW:F

.field private mTouchBuiltX:F

.field private mTouchBuiltY:F

.field private mTouchX:F

.field private mTouchY:F

.field private final pDispCool:Landroid/graphics/Paint;

.field private final pDispWarm:Landroid/graphics/Paint;

.field private final pFill:Landroid/graphics/Paint;

.field private final pGlow:Landroid/graphics/Paint;

.field private final pInner:Landroid/graphics/Paint;

.field private final pLens:Landroid/graphics/Paint;

.field private final pPressGlow:Landroid/graphics/Paint;

.field private final pReflect:Landroid/graphics/Paint;

.field private final pRim:Landroid/graphics/Paint;

.field private final pShadow:Landroid/graphics/Paint;

.field private final pSheen:Landroid/graphics/Paint;

.field private final pSpec:Landroid/graphics/Paint;

.field private final pTouch:Landroid/graphics/Paint;

.field private final radiusPx:F

.field private final rect:Landroid/graphics/RectF;

.field private final rimBottom:I

.field private final rimTop:I

.field private final shadowPx:F

.field private final shadowRect:Landroid/graphics/RectF;

.field private final strokePx:F

.field private final tint:I


# direct methods
.method public constructor <init>(FIIIFF)V
    .locals 14

    .line 162
    move-object v0, p0

    move/from16 v1, p2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 42
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lcom/ache/replay/LiquidGlassDrawable;->pFill:Landroid/graphics/Paint;

    .line 43
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/ache/replay/LiquidGlassDrawable;->pSheen:Landroid/graphics/Paint;

    .line 44
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/ache/replay/LiquidGlassDrawable;->pReflect:Landroid/graphics/Paint;

    .line 45
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/ache/replay/LiquidGlassDrawable;->pGlow:Landroid/graphics/Paint;

    .line 46
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/ache/replay/LiquidGlassDrawable;->pLens:Landroid/graphics/Paint;

    .line 47
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Lcom/ache/replay/LiquidGlassDrawable;->pRim:Landroid/graphics/Paint;

    .line 48
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, v0, Lcom/ache/replay/LiquidGlassDrawable;->pSpec:Landroid/graphics/Paint;

    .line 49
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v0, Lcom/ache/replay/LiquidGlassDrawable;->pDispWarm:Landroid/graphics/Paint;

    .line 50
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, v0, Lcom/ache/replay/LiquidGlassDrawable;->pDispCool:Landroid/graphics/Paint;

    .line 51
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, v0, Lcom/ache/replay/LiquidGlassDrawable;->pInner:Landroid/graphics/Paint;

    .line 52
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v10, v0, Lcom/ache/replay/LiquidGlassDrawable;->pShadow:Landroid/graphics/Paint;

    .line 53
    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11}, Landroid/graphics/RectF;-><init>()V

    iput-object v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    .line 54
    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11}, Landroid/graphics/RectF;-><init>()V

    iput-object v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->shadowRect:Landroid/graphics/RectF;

    .line 63
    const/high16 v11, -0x40800000    # -1.0f

    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->lastW:F

    .line 64
    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->lastH:F

    .line 66
    const/4 v12, 0x0

    iput v12, v0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    .line 69
    const/4 v13, 0x0

    iput-boolean v13, v0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    .line 70
    iput v12, v0, Lcom/ache/replay/LiquidGlassDrawable;->mPhase:F

    .line 72
    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->mSweepW:F

    .line 74
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v13, v0, Lcom/ache/replay/LiquidGlassDrawable;->pTouch:Landroid/graphics/Paint;

    .line 77
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v13, v0, Lcom/ache/replay/LiquidGlassDrawable;->pPressGlow:Landroid/graphics/Paint;

    .line 78
    const v3, 0x3ea3d70a    # 0.32f

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchX:F

    .line 79
    const v3, 0x3e3851ec    # 0.18f

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchY:F

    .line 80
    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltX:F

    .line 81
    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltY:F

    .line 163
    move v3, p1

    invoke-static {v12, p1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F

    .line 164
    iput v1, v0, Lcom/ache/replay/LiquidGlassDrawable;->tint:I

    .line 165
    move/from16 v3, p3

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->rimTop:I

    .line 166
    move/from16 v3, p4

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->rimBottom:I

    .line 167
    move/from16 v3, p5

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->strokePx:F

    .line 168
    move/from16 v11, p6

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iput v11, v0, Lcom/ache/replay/LiquidGlassDrawable;->shadowPx:F

    .line 169
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 170
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 171
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 172
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 173
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 174
    const v2, 0x4019999a    # 2.4f

    mul-float/2addr v2, v1

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 175
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 176
    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v1

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 177
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 178
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v1

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 179
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 180
    const v2, 0x40266666    # 2.6f

    mul-float/2addr v2, v1

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 181
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 182
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 183
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v1, Lcom/ache/replay/GlassDrawable;
    iget v2, v0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F
    iget v3, v0, Lcom/ache/replay/LiquidGlassDrawable;->tint:I
    invoke-direct {v1, v2, v3}, Lcom/ache/replay/GlassDrawable;-><init>(FI)V
    iput-object v1, v0, Lcom/ache/replay/LiquidGlassDrawable;->softGlass:Lcom/ache/replay/GlassDrawable;
    .line 184
    return-void
.end method

.method static synthetic access$002(Lcom/ache/replay/LiquidGlassDrawable;F)F
    .locals 0

    .line 40
    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPhase:F

    return p1
.end method

.method static synthetic access$102(Lcom/ache/replay/LiquidGlassDrawable;F)F
    .locals 0

    .line 40
    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweepW:F

    return p1
.end method

.method static synthetic access$202(Lcom/ache/replay/LiquidGlassDrawable;F)F
    .locals 0

    .line 40
    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    return p1
.end method

.method private animatePress(Z)V
    .locals 4

    .line 207
    if-eqz p1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 208
    :goto_0
    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 209
    return-void

    .line 211
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAnim:Landroid/animation/ValueAnimator;

    .line 212
    if-eqz v1, :cond_2

    .line 213
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 215
    :cond_2
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v0, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 216
    iput-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAnim:Landroid/animation/ValueAnimator;

    .line 217
    if-eqz p1, :cond_3

    const-wide/16 v1, 0x6e

    goto :goto_1

    :cond_3
    const-wide/16 v1, 0x1a4

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 220
    if-eqz p1, :cond_4

    const-wide/16 v1, 0x0

    goto :goto_2

    :cond_4
    const-wide/16 v1, 0x208

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 221
    new-instance p1, Lcom/ache/replay/LiquidGlassDrawable$2;

    invoke-direct {p1, p0}, Lcom/ache/replay/LiquidGlassDrawable$2;-><init>(Lcom/ache/replay/LiquidGlassDrawable;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 228
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 229
    return-void
.end method

.method private static boost(IF)I
    .locals 2

    .line 393
    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 394
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private buildReflectShader(FF)V
    .locals 10

    .line 383
    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPhase:F

    const v1, 0x3f0ccccd    # 0.55f

    sub-float/2addr v0, v1

    mul-float v2, v0, p1

    .line 384
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    .line 385
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pReflect:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr p1, v1

    add-float v4, v2, p1

    const p1, 0x3f333333    # 0.7f

    mul-float/2addr p2, p1

    add-float v5, v3, p2

    const p1, 0x22ffffff

    const p2, 0x52ffffff

    const v1, 0xffffff

    filled-new-array {v1, p1, p2, p1, v1}, [I

    move-result-object v6

    const/4 p1, 0x5

    new-array v7, p1, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 389
    iget p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPhase:F

    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweepW:F

    .line 390
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f000000    # 0.5f
        0x3f147ae1    # 0.58f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildShaders(FF)V
    .locals 12

    .line 344
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    .line 345
    iget-object v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v10, v1, Landroid/graphics/RectF;->bottom:F

    .line 347
    iget-object v9, p0, Lcom/ache/replay/LiquidGlassDrawable;->pSheen:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const v1, 0x3f051eb8    # 0.52f

    mul-float/2addr v1, p2

    add-float v5, v0, v1

    const v6, 0x24f2f6ff

    const v7, 0xffffff

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    move v3, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 351
    invoke-direct {p0, p1, p2}, Lcom/ache/replay/LiquidGlassDrawable;->buildReflectShader(FF)V

    .line 353
    iget-object v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->pGlow:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p2

    sub-float v4, v10, v2

    const/4 v5, 0x0

    const v7, 0xffedd0

    const v8, 0x10ffe9c8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v11

    move v6, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 356
    iget-object v9, p0, Lcom/ache/replay/LiquidGlassDrawable;->pRim:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    const/4 v4, 0x0

    iget v6, p0, Lcom/ache/replay/LiquidGlassDrawable;->rimTop:I

    iget v7, p0, Lcom/ache/replay/LiquidGlassDrawable;->rimBottom:I

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    move v3, v0

    move v5, v10

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 359
    iget-object v9, p0, Lcom/ache/replay/LiquidGlassDrawable;->pLens:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, p2

    add-float v5, v0, v1

    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->rimTop:I

    .line 360
    const v3, 0x3f59999a    # 0.85f

    invoke-static {v1, v3}, Lcom/ache/replay/LiquidGlassDrawable;->boost(IF)I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    move v3, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 359
    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    iget-object v9, p0, Lcom/ache/replay/LiquidGlassDrawable;->pDispCool:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v6, 0x668cb4ff

    const v7, 0xa8cb4ff

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    move v5, v10

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 364
    iget-object v9, p0, Lcom/ache/replay/LiquidGlassDrawable;->pDispWarm:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v6, 0x70ffd79a

    const v7, 0xaffd79a

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 367
    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    .line 368
    div-float v0, p2, v0

    .line 369
    iget-object v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->pSpec:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/SweepGradient;

    const v3, 0xffffff

    const v4, 0x66ffffff

    filled-new-array {v3, v3, v4, v3, v3}, [I

    move-result-object v3

    const/4 v4, 0x5

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-direct {v2, p1, v0, v3, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 373
    iget-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->pInner:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr p2, v1

    sub-float v4, v10, p2

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x2e000000

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v0

    move v6, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 375
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f23d70a    # 0.64f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildTouchShader()V
    .locals 11

    .line 128
    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastW:F

    .line 129
    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastH:F

    .line 130
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_1

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    iget v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchX:F

    iput v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltX:F

    .line 134
    iget v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchY:F

    iput v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltY:F

    .line 135
    mul-float v5, v2, v0

    .line 136
    mul-float v6, v3, v1

    .line 137
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3f1eb852    # 0.62f

    mul-float v7, v0, v1

    .line 139
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pTouch:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RadialGradient;

    const v2, 0x1effe8c8

    const/4 v3, 0x0

    const v4, 0x66fff2da

    filled-new-array {v4, v2, v3}, [I

    move-result-object v8

    const/4 v2, 0x3

    new-array v9, v2, [F

    fill-array-data v9, :array_0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 142
    return-void

    .line 131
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

.method private drawShadow(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 11

    .line 326
    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->shadowPx:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 327
    return-void

    .line 329
    :cond_0
    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    .line 330
    nop

    .line 331
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    .line 332
    add-int/lit8 v2, v2, 0x1

    int-to-float v4, v2

    int-to-float v3, v3

    div-float/2addr v4, v3

    .line 333
    iget v5, p0, Lcom/ache/replay/LiquidGlassDrawable;->shadowPx:F

    mul-float/2addr v5, v4

    mul-float/2addr v5, v0

    .line 334
    iget-object v6, p0, Lcom/ache/replay/LiquidGlassDrawable;->shadowRect:Landroid/graphics/RectF;

    iget v7, p2, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    sub-float/2addr v7, v5

    iget v8, p2, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    sub-float/2addr v8, v5

    iget v9, p2, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    add-float/2addr v9, v5

    iget v10, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v10

    add-float/2addr v10, v5

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 336
    iget-object v6, p0, Lcom/ache/replay/LiquidGlassDrawable;->pShadow:Landroid/graphics/Paint;

    iget v7, p0, Lcom/ache/replay/LiquidGlassDrawable;->shadowPx:F

    div-float/2addr v7, v3

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 337
    iget-object v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->pShadow:Landroid/graphics/Paint;

    const/high16 v6, 0x41c00000    # 24.0f

    sub-float v4, v1, v4

    mul-float/2addr v4, v6

    iget v6, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    add-float/2addr v6, v1

    mul-float/2addr v4, v6

    float-to-int v4, v4

    shl-int/lit8 v4, v4, 0x18

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    iget-object v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->shadowRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F

    add-float v6, v4, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/ache/replay/LiquidGlassDrawable;->pShadow:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 331
    goto :goto_0

    .line 341
    :cond_1
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->softGlass:Lcom/ache/replay/GlassDrawable;
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
    invoke-virtual {v0, p1}, Lcom/ache/replay/GlassDrawable;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method private legacyDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 235
    invoke-virtual {p0}, Lcom/ache/replay/LiquidGlassDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 236
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    .line 237
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 238
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_4

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    iget v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastW:F

    cmpl-float v3, v1, v3

    if-nez v3, :cond_1

    iget v3, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastH:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_2

    .line 242
    :cond_1
    iput v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastW:F

    .line 243
    iput v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->lastH:F

    .line 244
    invoke-direct {p0, v1, v2}, Lcom/ache/replay/LiquidGlassDrawable;->buildShaders(FF)V

    .line 246
    :cond_2
    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->strokePx:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 247
    iget-object v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    add-float/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v5, v1

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    sub-float/2addr v6, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 250
    invoke-direct {p0, p1, v0}, Lcom/ache/replay/LiquidGlassDrawable;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 253
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F

    iget-object v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->pFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 258
    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 259
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pPressGlow:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pPressGlow:Landroid/graphics/Paint;

    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mPress:F

    const/high16 v2, 0x42280000    # 42.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 261
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F

    iget-object v2, p0, Lcom/ache/replay/LiquidGlassDrawable;->pPressGlow:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    :cond_3
    return-void

    .line 239
    :cond_4
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 409
    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 190
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 1
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->softGlass:Lcom/ache/replay/GlassDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z
    move-result v0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return v0
.end method

.method public getOutline(Landroid/graphics/Outline;)V
    .locals 2
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->radiusPx:F
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V
    return-void
.end method

.method private legacyStateChange([I)Z
    .locals 5

    .line 195
    nop

    .line 196
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p1, v2

    .line 197
    const v4, 0x10100a7

    if-ne v3, v4, :cond_0

    .line 198
    nop

    .line 199
    const/4 v1, 0x1

    goto :goto_1

    .line 196
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 202
    :cond_1
    :goto_1
    invoke-direct {p0, v1}, Lcom/ache/replay/LiquidGlassDrawable;->animatePress(Z)V

    .line 203
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onStateChange([I)Z

    move-result p1

    return p1
.end method

.method public setAlive(Z)V
    .locals 2

    const/4 p1, 0x0

    .line 88
    iget-boolean v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    if-ne v0, p1, :cond_0

    .line 89
    return-void

    .line 91
    :cond_0
    iput-boolean p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    .line 92
    if-nez p1, :cond_2

    .line 93
    iget-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    .line 94
    if-eqz p1, :cond_1

    .line 95
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 96
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    .line 98
    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/LiquidGlassDrawable;->invalidateSelf()V

    .line 99
    return-void

    .line 101
    :cond_2
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 102
    iput-object p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    .line 103
    const-wide/16 v0, 0x2328

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 104
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 105
    new-instance v0, Lcom/ache/replay/LiquidGlassDrawable$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/LiquidGlassDrawable$1;-><init>(Lcom/ache/replay/LiquidGlassDrawable;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 113
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 114
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->softGlass:Lcom/ache/replay/GlassDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 399
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 400
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->softGlass:Lcom/ache/replay/GlassDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 404
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 405
    return-void
.end method

.method public setTouch(FF)V
    .locals 0
    return-void
.end method

.method private legacySetTouch(FF)V
    .locals 2

    .line 118
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchX:F

    .line 119
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchY:F

    .line 120
    iget p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchX:F

    iget p2, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltX:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3ca3d70a    # 0.02f

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_0

    iget p1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchY:F

    iget v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mTouchBuiltY:F

    sub-float/2addr p1, v0

    .line 121
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 122
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/LiquidGlassDrawable;->buildTouchShader()V

    .line 124
    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/LiquidGlassDrawable;->invalidateSelf()V

    .line 125
    return-void
.end method

.method public setVisible(ZZ)Z
    .locals 2

    .line 147
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    .line 149
    if-eqz v0, :cond_1

    .line 150
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 151
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    goto :goto_0

    .line 153
    :cond_0
    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mSweep:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_1

    .line 154
    nop

    .line 155
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ache/replay/LiquidGlassDrawable;->mAlive:Z

    .line 156
    invoke-virtual {p0, v0}, Lcom/ache/replay/LiquidGlassDrawable;->setAlive(Z)V

    goto :goto_1

    .line 153
    :cond_1
    :goto_0
    nop

    .line 158
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1
.end method
