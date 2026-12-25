.class final Lcom/ache/replay/MountainBgView;
.super Landroid/view/View;
.source "MountainBgView.java"


# static fields
.field private static final HUE_COLORS:[I

.field private static final PROFILE:[[F

.field private static final SNOW_BOT:F = 0.851f

.field private static final SNOW_TOP:F = 0.8f


# instance fields
.field private final coreSpr:Landroid/graphics/Bitmap;

.field private count:I

.field private final density:F

.field private down:Z

.field private flash:F

.field private final pDot:Landroid/graphics/Paint;

.field private final pFill:Landroid/graphics/Paint;

.field private final pHalo:Landroid/graphics/Paint;

.field private final pStroke:Landroid/graphics/Paint;

.field private pa:[F

.field private pdep:[F

.field private phue:[F

.field private pph:[F

.field private pr:[F

.field private psp:[F

.field private px:[F

.field private py:[F

.field private ridgeGrad:Landroid/graphics/LinearGradient;

.field private final ridgePath:Landroid/graphics/Path;

.field private final rnd:Ljava/util/Random;

.field private final sprites:[Landroid/graphics/Bitmap;

.field private t:F

.field private tx:F

.field private ty:F


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 37
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v4, v0, [F

    fill-array-data v4, :array_3

    new-array v5, v0, [F

    fill-array-data v5, :array_4

    new-array v6, v0, [F

    fill-array-data v6, :array_5

    new-array v7, v0, [F

    fill-array-data v7, :array_6

    new-array v8, v0, [F

    fill-array-data v8, :array_7

    new-array v9, v0, [F

    fill-array-data v9, :array_8

    new-array v10, v0, [F

    fill-array-data v10, :array_9

    new-array v11, v0, [F

    fill-array-data v11, :array_a

    new-array v12, v0, [F

    fill-array-data v12, :array_b

    new-array v13, v0, [F

    fill-array-data v13, :array_c

    new-array v14, v0, [F

    fill-array-data v14, :array_d

    new-array v15, v0, [F

    fill-array-data v15, :array_e

    filled-new-array/range {v1 .. v15}, [[F

    move-result-object v0

    sput-object v0, Lcom/ache/replay/MountainBgView;->PROFILE:[[F

    .line 49
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_f

    sput-object v0, Lcom/ache/replay/MountainBgView;->HUE_COLORS:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f87ae14    # 1.06f
    .end array-data

    :array_1
    .array-data 4
        0x3db851ec    # 0.09f
        0x3f84bc6a    # 1.037f
    .end array-data

    :array_2
    .array-data 4
        0x3e428f5c    # 0.19f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x3e947ae1    # 0.29f
        0x3f716873    # 0.943f
    .end array-data

    :array_4
    .array-data 4
        0x3ebd70a4    # 0.37f
        0x3f63126f    # 0.887f
    .end array-data

    :array_5
    .array-data 4
        0x3edc28f6    # 0.43f
        0x3f56c8b4    # 0.839f
    .end array-data

    :array_6
    .array-data 4
        0x3ef0a3d7    # 0.47f
        0x3f4f9db2    # 0.811f
    .end array-data

    :array_7
    .array-data 4
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_8
    .array-data 4
        0x3f0a3d71    # 0.54f
        0x3f52b021    # 0.823f
    .end array-data

    :array_9
    .array-data 4
        0x3f170a3d    # 0.59f
        0x3f5d70a4    # 0.865f
    .end array-data

    :array_a
    .array-data 4
        0x3f28f5c3    # 0.66f
        0x3f6d0e56    # 0.926f
    .end array-data

    :array_b
    .array-data 4
        0x3f400000    # 0.75f
        0x3f7b645a    # 0.982f
    .end array-data

    :array_c
    .array-data 4
        0x3f59999a    # 0.85f
        0x3f82b021    # 1.021f
    .end array-data

    :array_d
    .array-data 4
        0x3f6e147b    # 0.93f
        0x3f85a1cb    # 1.044f
    .end array-data

    :array_e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f87ae14    # 1.06f
    .end array-data

    :array_f
    .array-data 4
        -0xc83b48
        -0xbc5028
        -0xb5791c
        -0x9f8d14
        -0x759410
        -0x4f9418
        -0x268428
        -0xf5f30
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 75
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 54
    new-instance p1, Ljava/util/Random;

    const-wide/32 v0, 0x13528a6

    invoke-direct {p1, v0, v1}, Ljava/util/Random;-><init>(J)V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->rnd:Ljava/util/Random;

    .line 55
    sget-object p1, Lcom/ache/replay/MountainBgView;->HUE_COLORS:[I

    array-length p1, p1

    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->sprites:[Landroid/graphics/Bitmap;

    .line 62
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    .line 63
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->pFill:Landroid/graphics/Paint;

    .line 64
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->pHalo:Landroid/graphics/Paint;

    .line 65
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    .line 66
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->pDot:Landroid/graphics/Paint;

    .line 70
    const p1, -0x383cb080    # -99999.0f

    iput p1, p0, Lcom/ache/replay/MountainBgView;->tx:F

    iput p1, p0, Lcom/ache/replay/MountainBgView;->ty:F

    .line 76
    invoke-virtual {p0}, Lcom/ache/replay/MountainBgView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/ache/replay/MountainBgView;->density:F

    .line 77
    const/4 p1, 0x0

    :goto_0
    sget-object v1, Lcom/ache/replay/MountainBgView;->HUE_COLORS:[I

    array-length v2, v1

    if-ge p1, v2, :cond_0

    .line 78
    iget-object v2, p0, Lcom/ache/replay/MountainBgView;->sprites:[Landroid/graphics/Bitmap;

    aget v1, v1, p1

    const v3, 0x3f59999a    # 0.85f

    invoke-direct {p0, v1, v3}, Lcom/ache/replay/MountainBgView;->makeSprite(IF)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v2, p1

    .line 77
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 80
    :cond_0
    const p1, -0xd0901

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v1}, Lcom/ache/replay/MountainBgView;->makeSprite(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/MountainBgView;->coreSpr:Landroid/graphics/Bitmap;

    .line 81
    iget-object p1, p0, Lcom/ache/replay/MountainBgView;->pFill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object p1, p0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    iget-object p1, p0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 84
    iget-object p1, p0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 85
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/ache/replay/MountainBgView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 86
    return-void
.end method

.method private build(II)V
    .locals 19

    .line 125
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 126
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    sget-object v5, Lcom/ache/replay/MountainBgView;->PROFILE:[[F

    array-length v6, v5

    const/4 v7, 0x1

    if-ge v4, v6, :cond_1

    .line 127
    aget-object v5, v5, v4

    aget v6, v5, v3

    int-to-float v8, v1

    mul-float/2addr v6, v8

    aget v5, v5, v7

    int-to-float v7, v2

    mul-float/2addr v5, v7

    .line 128
    if-nez v4, :cond_0

    iget-object v7, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    invoke-virtual {v7, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 129
    :cond_0
    iget-object v7, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    invoke-virtual {v7, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 126
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 131
    :cond_1
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v9, 0x0

    int-to-float v2, v2

    const v5, 0x3e75c28f    # 0.24f

    mul-float v10, v2, v5

    int-to-float v1, v1

    const v5, 0x3f266666    # 0.65f

    mul-float v12, v2, v5

    const v6, -0xf501f

    const/16 v8, -0x2d1a

    const v11, -0x693201

    const v13, -0x465a01

    filled-new-array {v11, v13, v6, v8}, [I

    move-result-object v13

    const/4 v6, 0x4

    new-array v14, v6, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v8, v4

    move v11, v1

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v4, v0, Lcom/ache/replay/MountainBgView;->ridgeGrad:Landroid/graphics/LinearGradient;

    .line 135
    nop

    .line 136
    const/16 v4, 0x960

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->px:[F

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->py:[F

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    .line 137
    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->pph:[F

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->psp:[F

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->phue:[F

    .line 138
    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->pa:[F

    new-array v6, v4, [F

    iput-object v6, v0, Lcom/ache/replay/MountainBgView;->pdep:[F

    .line 139
    iput v3, v0, Lcom/ache/replay/MountainBgView;->count:I

    .line 140
    nop

    :goto_2
    const v8, 0x3f99999a    # 1.2f

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v3, v4, :cond_3

    .line 141
    invoke-direct {v0, v9, v10}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v11

    .line 142
    invoke-direct {v0, v11}, Lcom/ache/replay/MountainBgView;->ridgeY(F)F

    move-result v12

    .line 143
    invoke-direct {v0, v9, v10}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v13

    float-to-double v13, v13

    const-wide v6, 0x3ff8ccccc0000000L    # 1.5499999523162842

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 144
    const v7, 0x3f8ccccd    # 1.1f

    sub-float v13, v7, v12

    mul-float/2addr v6, v13

    add-float/2addr v6, v12

    .line 145
    sub-float v12, v6, v12

    const v14, 0x358637bd    # 1.0E-6f

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    div-float v13, v12, v13

    .line 146
    const v14, 0x3cf5c28f    # 0.03f

    div-float/2addr v12, v14

    sub-float v12, v10, v12

    invoke-static {v9, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 147
    iget-object v14, v0, Lcom/ache/replay/MountainBgView;->px:[F

    iget v4, v0, Lcom/ache/replay/MountainBgView;->count:I

    mul-float v16, v11, v1

    aput v16, v14, v4

    .line 148
    iget-object v14, v0, Lcom/ache/replay/MountainBgView;->py:[F

    mul-float v16, v6, v2

    aput v16, v14, v4

    .line 149
    iget-object v14, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    const v15, 0x3fc66666    # 1.55f

    invoke-direct {v0, v5, v15}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v15

    invoke-direct {v0, v15}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v15

    const/high16 v17, 0x3f400000    # 0.75f

    mul-float v12, v12, v17

    const v18, 0x3f4ccccd    # 0.8f

    add-float v12, v12, v18

    mul-float/2addr v15, v12

    aput v15, v14, v4

    .line 150
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pa:[F

    iget v12, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v14, 0x3e947ae1    # 0.29f

    mul-float/2addr v14, v13

    const v15, 0x3ecccccd    # 0.4f

    sub-float/2addr v15, v14

    invoke-direct {v0, v5, v10}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v14

    mul-float/2addr v15, v14

    aput v15, v4, v12

    .line 152
    const v4, 0x3f59db23    # 0.851f

    cmpg-float v4, v6, v4

    if-gez v4, :cond_2

    .line 153
    sub-float v6, v6, v18

    const v4, 0x3d50e560    # 0.051f

    div-float/2addr v6, v4

    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float v4, v10, v4

    .line 154
    iget-object v6, v0, Lcom/ache/replay/MountainBgView;->phue:[F

    iget v11, v0, Lcom/ache/replay/MountainBgView;->count:I

    aput v8, v6, v11

    .line 155
    iget-object v6, v0, Lcom/ache/replay/MountainBgView;->pa:[F

    aget v8, v6, v11

    const v12, 0x3ff33333    # 1.9f

    mul-float/2addr v8, v12

    const v12, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v12

    add-float/2addr v8, v4

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v4

    aput v4, v6, v11

    .line 156
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    aget v8, v4, v6

    const v10, 0x3f933333    # 1.15f

    mul-float/2addr v8, v10

    aput v8, v4, v6

    .line 157
    goto :goto_3

    .line 158
    :cond_2
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->phue:[F

    iget v8, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v12

    mul-float v6, v6, v17

    add-float/2addr v11, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v6

    aput v6, v4, v8

    .line 160
    :goto_3
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pph:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v8, 0x40c8f5c3    # 6.28f

    invoke-direct {v0, v9, v8}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v8

    aput v8, v4, v6

    .line 161
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->psp:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v8, 0x3e99999a    # 0.3f

    invoke-direct {v0, v8, v7}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v7

    aput v7, v4, v6

    .line 162
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pdep:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    aput v13, v4, v6

    .line 163
    const/4 v4, 0x1

    add-int/2addr v6, v4

    iput v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    .line 140
    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x960

    const/4 v7, 0x1

    goto/16 :goto_2

    .line 166
    :cond_3
    move v3, v9

    :goto_4
    cmpg-float v4, v3, v10

    if-gtz v4, :cond_5

    .line 167
    iget v4, v0, Lcom/ache/replay/MountainBgView;->count:I

    iget-object v5, v0, Lcom/ache/replay/MountainBgView;->px:[F

    array-length v5, v5

    if-lt v4, v5, :cond_4

    goto :goto_5

    .line 168
    :cond_4
    invoke-direct {v0, v3}, Lcom/ache/replay/MountainBgView;->ridgeY(F)F

    move-result v4

    .line 169
    iget-object v5, v0, Lcom/ache/replay/MountainBgView;->px:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    mul-float v7, v3, v1

    const v11, -0x40cccccd    # -0.7f

    const v12, 0x3f333333    # 0.7f

    invoke-direct {v0, v11, v12}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v13

    invoke-direct {v0, v13}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v13

    add-float/2addr v7, v13

    aput v7, v5, v6

    .line 170
    iget-object v5, v0, Lcom/ache/replay/MountainBgView;->py:[F

    iget v6, v0, Lcom/ache/replay/MountainBgView;->count:I

    mul-float/2addr v4, v2

    invoke-direct {v0, v11, v12}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v7

    invoke-direct {v0, v7}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v7

    add-float/2addr v4, v7

    aput v4, v5, v6

    .line 171
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v6, 0x3f666666    # 0.9f

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v6, v7}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v6

    invoke-direct {v0, v6}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v6

    aput v6, v4, v5

    .line 172
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pa:[F

    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    invoke-direct {v0, v12, v10}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v6

    aput v6, v4, v5

    .line 173
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->phue:[F

    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    aput v8, v4, v5

    .line 174
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pph:[F

    const v6, 0x40c8f5c3    # 6.28f

    invoke-direct {v0, v9, v6}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v7

    aput v7, v4, v5

    .line 175
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->psp:[F

    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    const v7, 0x3f19999a    # 0.6f

    const v11, 0x3fe66666    # 1.8f

    invoke-direct {v0, v7, v11}, Lcom/ache/replay/MountainBgView;->rnd(FF)F

    move-result v7

    aput v7, v4, v5

    .line 176
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pdep:[F

    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    aput v9, v4, v5

    .line 177
    const/4 v4, 0x1

    add-int/2addr v5, v4

    iput v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    .line 166
    const v5, 0x3b449ba6    # 0.003f

    add-float/2addr v3, v5

    goto/16 :goto_4

    .line 179
    :cond_5
    :goto_5
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private dp(F)F
    .locals 1

    .line 182
    iget v0, p0, Lcom/ache/replay/MountainBgView;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private makeSprite(IF)Landroid/graphics/Bitmap;
    .locals 15

    .line 89
    nop

    .line 90
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x20

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 91
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 92
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 93
    nop

    .line 94
    invoke-static/range {p1 .. p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static/range {p1 .. p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static/range {p1 .. p1}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    .line 95
    new-instance v13, Landroid/graphics/RadialGradient;

    const/16 v6, 0x10

    int-to-float v14, v6

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float v6, v6, p2

    float-to-int v6, v6

    .line 96
    const/16 v7, 0xff

    invoke-static {v6, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/high16 v7, 0x43660000    # 230.0f

    mul-float v7, v7, p2

    float-to-int v7, v7

    .line 97
    invoke-static {v7, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    .line 98
    const/16 v8, 0x5a

    invoke-static {v8, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    .line 99
    const/4 v9, 0x0

    invoke-static {v9, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    filled-new-array {v6, v7, v8, v3}, [I

    move-result-object v10

    const/4 v3, 0x4

    new-array v11, v3, [F

    fill-array-data v11, :array_0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v13

    move v7, v14

    move v8, v14

    move v9, v14

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 101
    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 102
    invoke-virtual {v1, v14, v14, v14, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 103
    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private ridgeY(F)F
    .locals 7

    .line 107
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/ache/replay/MountainBgView;->PROFILE:[[F

    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ge v1, v3, :cond_1

    .line 108
    aget-object v3, v2, v1

    aget v5, v3, v0

    aget v3, v3, v4

    .line 109
    add-int/lit8 v1, v1, 0x1

    aget-object v2, v2, v1

    aget v6, v2, v0

    aget v2, v2, v4

    .line 110
    cmpl-float v4, p1, v5

    if-ltz v4, :cond_0

    cmpg-float v4, p1, v6

    if-gtz v4, :cond_0

    .line 111
    sub-float/2addr p1, v5

    const v0, 0x358637bd    # 1.0E-6f

    sub-float/2addr v6, v5

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p1, v0

    .line 112
    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v3, v2

    return v3

    .line 107
    :cond_0
    goto :goto_0

    .line 115
    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    return p1
.end method

.method private rnd(FF)F
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/ache/replay/MountainBgView;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    sub-float/2addr p2, p1

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/MountainBgView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/MountainBgView;->getHeight()I

    move-result v2

    .line 192
    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    iget-object v3, v0, Lcom/ache/replay/MountainBgView;->px:[F

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 193
    :cond_0
    iget v3, v0, Lcom/ache/replay/MountainBgView;->t:F

    const v4, 0x3c83126f    # 0.016f

    add-float/2addr v3, v4

    iput v3, v0, Lcom/ache/replay/MountainBgView;->t:F

    .line 195
    const v3, -0xfaf8f6

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 197
    iget-object v3, v0, Lcom/ache/replay/MountainBgView;->pHalo:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RadialGradient;

    sget-object v5, Lcom/ache/replay/MountainBgView;->PROFILE:[[F

    const/4 v6, 0x5

    aget-object v5, v5, v6

    const/4 v15, 0x0

    aget v6, v5, v15

    int-to-float v1, v1

    mul-float v9, v6, v1

    const/16 v16, 0x1

    aget v5, v5, v16

    int-to-float v6, v2

    mul-float v10, v5, v6

    const v5, 0x3f0ccccd    # 0.55f

    mul-float v11, v6, v5

    const v2, 0x386078d7

    const v8, 0x1a785ac8

    filled-new-array {v2, v8, v15}, [I

    move-result-object v12

    const/4 v2, 0x3

    new-array v13, v2, [F

    fill-array-data v13, :array_0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v8, v4

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 200
    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v8, v0, Lcom/ache/replay/MountainBgView;->pHalo:Landroid/graphics/Paint;

    move v9, v1

    move-object/from16 v1, p1

    move v4, v9

    move v10, v5

    move v5, v6

    move v11, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 203
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 204
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 205
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const v3, 0x33aed2ff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 206
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 207
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 208
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const v3, 0x40266666    # 2.6f

    invoke-direct {v0, v3}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 209
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const v4, 0x66cfe4ff

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 210
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 211
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->ridgeGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 212
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const v4, 0x3fa66666    # 1.3f

    invoke-direct {v0, v4}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 213
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 214
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 215
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 216
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    const v4, -0x26070301

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    iget-object v1, v0, Lcom/ache/replay/MountainBgView;->ridgePath:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->pStroke:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 220
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-direct {v0, v1}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v1

    .line 221
    move v4, v15

    :goto_0
    iget v5, v0, Lcom/ache/replay/MountainBgView;->count:I

    if-ge v4, v5, :cond_4

    .line 222
    iget-object v5, v0, Lcom/ache/replay/MountainBgView;->px:[F

    aget v5, v5, v4

    iget-object v6, v0, Lcom/ache/replay/MountainBgView;->py:[F

    aget v6, v6, v4

    .line 223
    iget-object v8, v0, Lcom/ache/replay/MountainBgView;->pa:[F

    aget v8, v8, v4

    iget v10, v0, Lcom/ache/replay/MountainBgView;->t:F

    iget-object v12, v0, Lcom/ache/replay/MountainBgView;->psp:[F

    aget v12, v12, v4

    mul-float/2addr v10, v12

    const v12, 0x3fcccccd    # 1.6f

    mul-float/2addr v10, v12

    iget-object v12, v0, Lcom/ache/replay/MountainBgView;->pph:[F

    aget v12, v12, v4

    add-float/2addr v10, v12

    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v10, v12

    const v12, 0x3e3851ec    # 0.18f

    mul-float/2addr v10, v12

    const v12, 0x3f51eb85    # 0.82f

    add-float/2addr v10, v12

    mul-float/2addr v8, v10

    .line 224
    iget-object v10, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    aget v10, v10, v4

    .line 226
    iget v12, v0, Lcom/ache/replay/MountainBgView;->tx:F

    sub-float v12, v5, v12

    iget v13, v0, Lcom/ache/replay/MountainBgView;->ty:F

    sub-float v13, v6, v13

    .line 227
    mul-float v14, v12, v12

    mul-float v17, v13, v13

    add-float v14, v14, v17

    .line 228
    mul-float v17, v1, v1

    cmpg-float v17, v14, v17

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v17, :cond_1

    .line 229
    move/from16 v18, v4

    float-to-double v3, v14

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    double-to-float v10, v14

    div-float/2addr v10, v1

    sub-float v10, v2, v10

    .line 230
    const v14, 0x3f59999a    # 0.85f

    mul-float/2addr v14, v10

    add-float/2addr v8, v14

    invoke-static {v2, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 231
    iget-object v14, v0, Lcom/ache/replay/MountainBgView;->pr:[F

    aget v14, v14, v18

    const v15, 0x3f19999a    # 0.6f

    mul-float/2addr v15, v10

    add-float/2addr v15, v2

    mul-float/2addr v14, v15

    .line 232
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3a83126f    # 0.001f

    add-float/2addr v3, v4

    .line 233
    div-float/2addr v12, v3

    mul-float/2addr v12, v10

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v15

    mul-float/2addr v12, v15

    add-float/2addr v5, v12

    .line 234
    div-float/2addr v13, v3

    mul-float/2addr v13, v10

    invoke-direct {v0, v4}, Lcom/ache/replay/MountainBgView;->dp(F)F

    move-result v3

    mul-float/2addr v13, v3

    add-float/2addr v6, v13

    move v10, v14

    goto :goto_1

    .line 228
    :cond_1
    move/from16 v18, v4

    .line 236
    :goto_1
    iget-boolean v3, v0, Lcom/ache/replay/MountainBgView;->down:Z

    if-eqz v3, :cond_2

    const/high16 v3, 0x3f000000    # 0.5f

    iget v4, v0, Lcom/ache/replay/MountainBgView;->flash:F

    mul-float/2addr v4, v3

    add-float/2addr v8, v4

    invoke-static {v2, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 239
    :cond_2
    iget v3, v0, Lcom/ache/replay/MountainBgView;->t:F

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v4

    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->px:[F

    aget v4, v4, v18

    div-float/2addr v4, v9

    const v12, 0x40466666    # 3.1f

    mul-float/2addr v4, v12

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide v12, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v12

    iget v12, v0, Lcom/ache/replay/MountainBgView;->t:F

    const v13, 0x3df5c28f    # 0.12f

    mul-float/2addr v12, v13

    iget-object v13, v0, Lcom/ache/replay/MountainBgView;->py:[F

    aget v13, v13, v18

    div-float/2addr v13, v11

    const/high16 v14, 0x40000000    # 2.0f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    float-to-double v12, v12

    .line 240
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide v14, 0x3faeb851eb851eb8L    # 0.06

    mul-double/2addr v12, v14

    add-double/2addr v3, v12

    double-to-float v3, v3

    .line 243
    iget-object v4, v0, Lcom/ache/replay/MountainBgView;->phue:[F

    aget v4, v4, v18

    cmpl-float v12, v4, v2

    const/4 v13, 0x0

    if-lez v12, :cond_3

    .line 244
    iget-object v3, v0, Lcom/ache/replay/MountainBgView;->coreSpr:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    goto :goto_2

    .line 246
    :cond_3
    add-float/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v13, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 247
    sget-object v4, Lcom/ache/replay/MountainBgView;->HUE_COLORS:[I

    array-length v12, v4

    add-int/lit8 v12, v12, -0x1

    int-to-float v12, v12

    mul-float/2addr v3, v12

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 248
    iget-object v12, v0, Lcom/ache/replay/MountainBgView;->sprites:[Landroid/graphics/Bitmap;

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v3, v12, v3

    .line 250
    :goto_2
    iget-object v12, v0, Lcom/ache/replay/MountainBgView;->pDot:Landroid/graphics/Paint;

    invoke-static {v2, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v8, 0x436b0000    # 235.0f

    mul-float/2addr v2, v8

    float-to-int v2, v2

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 251
    const v2, 0x40266666    # 2.6f

    mul-float/2addr v10, v2

    .line 252
    new-instance v8, Landroid/graphics/RectF;

    sub-float v12, v5, v10

    sub-float v13, v6, v10

    add-float/2addr v5, v10

    add-float/2addr v6, v10

    invoke-direct {v8, v12, v13, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lcom/ache/replay/MountainBgView;->pDot:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v7, v3, v6, v8, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 221
    add-int/lit8 v3, v18, 0x1

    move v15, v4

    move v4, v3

    move v3, v2

    move-object v2, v6

    goto/16 :goto_0

    .line 256
    :cond_4
    iget v1, v0, Lcom/ache/replay/MountainBgView;->flash:F

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/ache/replay/MountainBgView;->flash:F

    .line 257
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/MountainBgView;->postInvalidateOnAnimation()V

    .line 258
    return-void

    .line 192
    :cond_5
    :goto_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 120
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 121
    invoke-direct {p0, p1, p2}, Lcom/ache/replay/MountainBgView;->build(II)V

    .line 122
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 262
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 274
    :pswitch_0
    iput-boolean v1, p0, Lcom/ache/replay/MountainBgView;->down:Z

    .line 275
    const p1, -0x383cb080    # -99999.0f

    iput p1, p0, Lcom/ache/replay/MountainBgView;->ty:F

    iput p1, p0, Lcom/ache/replay/MountainBgView;->tx:F

    goto :goto_0

    .line 265
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/MountainBgView;->tx:F

    .line 266
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/MountainBgView;->ty:F

    .line 267
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_0

    .line 268
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/MountainBgView;->down:Z

    .line 269
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/ache/replay/MountainBgView;->flash:F

    .line 278
    :cond_0
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
