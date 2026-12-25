.class public Lcom/ache/replay/Settings;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/Settings$Res;,
        Lcom/ache/replay/Settings$Tier;,
        Lcom/ache/replay/Settings$EncoderCapability;,
        Lcom/ache/replay/Settings$Plan;
    }
.end annotation


# static fields
.field public static final AUDIO_GAME:I = 0x0

.field public static final AUDIO_LABEL:[Ljava/lang/String;

.field public static final AUDIO_MIC:I = 0x1

.field public static final AUDIO_MIX:I = 0x2

.field public static final BG_BASE:[I

.field public static final BG_COOL:I = 0x2

.field public static final BG_CUSTOM:I = 0x5

.field public static final BG_FIELD_A:[I

.field public static final BG_FIELD_B:[I

.field public static final BG_HUE:[F

.field public static final BG_MOYU:I = 0x0

.field public static final BG_PURE:I = 0x4

.field public static final BG_SAT:[F

.field public static final BG_SPREAD:[F

.field public static final BG_THEME_NAMES:[Ljava/lang/String;

.field public static final BG_THEME_TIP:[Ljava/lang/String;

.field public static final BG_VIOLET:I = 0x3

.field public static final BG_WARM:I = 0x1

.field public static final DURATIONS:[I

.field public static final FPS_OPTIONS:[I

.field public static final GW_AUTO:I = 0x2

.field public static final GW_LABEL:[Ljava/lang/String;

.field public static final GW_OFF:I = 0x0

.field public static final GW_REMIND:I = 0x1

.field private static final K_AUDIO:Ljava/lang/String; = "audio_mode"

.field private static final K_BALL_ALPHA:Ljava/lang/String; = "ball_alpha"

.field private static final K_BALL_SIZE:Ljava/lang/String; = "ball_size"

.field private static final K_BG_COUNT:Ljava/lang/String; = "bg_count"

.field private static final K_BG_HUE:Ljava/lang/String; = "bg_hue"

.field private static final K_BG_INTENSITY:Ljava/lang/String; = "bg_intensity"

.field private static final K_BG_SPEED:Ljava/lang/String; = "bg_speed"

.field private static final K_BG_THEME:Ljava/lang/String; = "bg_theme"

.field private static final K_FPS:Ljava/lang/String; = "fps_value"

.field private static final K_GAME_WATCH:Ljava/lang/String; = "game_watch"

.field private static final K_GW_MODE:Ljava/lang/String; = "gw_mode"

.field private static final K_MAX_MB:Ljava/lang/String; = "max_mb"

.field private static final K_RES_LONG:Ljava/lang/String; = "res_long"

.field private static final K_RES_OLD:Ljava/lang/String; = "res_index"

.field private static final K_ROTATE_KEEP:Ljava/lang/String; = "rotate_keep"

.field private static final K_SCOPE:Ljava/lang/String; = "rec_scope"

.field private static final K_SECONDS:Ljava/lang/String; = "seconds"

.field private static final K_SECONDS_MODE:Ljava/lang/String; = "seconds_mode"

.field private static final K_SEEN_VERSION:Ljava/lang/String; = "seen_version"

.field private static final K_TIER:Ljava/lang/String; = "tier"

.field private static final K_WIDE_THUMB:Ljava/lang/String; = "wide_thumb"

.field private static final OLD_RES_SIDES:[I

.field public static final RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

.field public static final SCOPE_APP:I = 0x1

.field public static final SCOPE_SCREEN:I = 0x0

.field public static final SEC_MAX:I = 0x708

.field public static final SEC_MIN:I = 0x5

.field public static final SM_BALANCE:I = 0x1

.field public static final SM_LABEL:[Ljava/lang/String;

.field public static final SM_LONG:I = 0x2

.field public static final SM_RAM:I = 0x0

.field public static final SM_TIP:[Ljava/lang/String;

.field private static final SP:Ljava/lang/String; = "replay_cfg"

.field public static final STORAGE_DEFAULT_MB:I = 0x3c00

.field public static final STORAGE_LABEL:[Ljava/lang/String;

.field public static final STORAGE_MAX_GB:I = 0xc8

.field public static final STORAGE_MB:[I

.field public static final STORAGE_MIN_GB:I = 0x1

.field public static final TIERS:[Lcom/ache/replay/Settings$Tier;

.field public static final TIER_CUSTOM:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 55
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/ache/replay/Settings;->OLD_RES_SIDES:[I

    .line 56
    new-instance v2, Lcom/ache/replay/Settings$Res;

    const-string v1, "480p"

    const/16 v3, 0x356

    invoke-direct {v2, v1, v3}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lcom/ache/replay/Settings$Res;

    const-string v1, "720p"

    const/16 v9, 0x500

    invoke-direct {v3, v1, v9}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v4, Lcom/ache/replay/Settings$Res;

    const-string v1, "1080p"

    const/16 v10, 0x780

    invoke-direct {v4, v1, v10}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lcom/ache/replay/Settings$Res;

    const-string v1, "1.5K"

    const/16 v6, 0xa98

    invoke-direct {v5, v1, v6}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v6, Lcom/ache/replay/Settings$Res;

    const-string v1, "2K"

    const/16 v11, 0xa00

    invoke-direct {v6, v1, v11}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lcom/ache/replay/Settings$Res;

    const-string v1, "4K"

    const/16 v8, 0xf00

    invoke-direct {v7, v1, v8}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    new-instance v8, Lcom/ache/replay/Settings$Res;

    const-string v1, "\u539f\u753b"

    const/4 v12, 0x0

    invoke-direct {v8, v1, v12}, Lcom/ache/replay/Settings$Res;-><init>(Ljava/lang/String;I)V

    filled-new-array/range {v2 .. v8}, [Lcom/ache/replay/Settings$Res;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 57
    const/16 v1, 0x8

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    .line 58
    new-instance v1, Lcom/ache/replay/Settings$Tier;

    const-string v2, "\u6d41\u7545"

    const/16 v3, 0x3c

    invoke-direct {v1, v2, v9, v3}, Lcom/ache/replay/Settings$Tier;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lcom/ache/replay/Settings$Tier;

    const-string v4, "\u6807\u51c6"

    invoke-direct {v2, v4, v10, v3}, Lcom/ache/replay/Settings$Tier;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lcom/ache/replay/Settings$Tier;

    const-string v5, "\u9ad8\u6e05"

    const/16 v6, 0x78

    invoke-direct {v3, v5, v10, v6}, Lcom/ache/replay/Settings$Tier;-><init>(Ljava/lang/String;II)V

    new-instance v5, Lcom/ache/replay/Settings$Tier;

    const-string v7, "\u6781\u81f4"

    invoke-direct {v5, v7, v11, v6}, Lcom/ache/replay/Settings$Tier;-><init>(Ljava/lang/String;II)V

    filled-new-array {v1, v2, v3, v5}, [Lcom/ache/replay/Settings$Tier;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    .line 59
    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lcom/ache/replay/Settings;->DURATIONS:[I

    .line 73
    const/16 v1, 0x1800

    const/16 v2, 0x2800

    const/16 v3, 0x800

    const/16 v4, 0x1000

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->STORAGE_MB:[I

    .line 74
    const-string v1, "6G"

    const-string v2, "10G"

    const-string v3, "2G"

    const-string v4, "4G"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->STORAGE_LABEL:[Ljava/lang/String;

    .line 75
    const-string v1, "\u4ec5\u9ea6\u514b\u98ce"

    const-string v2, "\u4e24\u8005\u6df7\u5408"

    const-string v3, "\u4ec5\u6e38\u620f\u58f0"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->AUDIO_LABEL:[Ljava/lang/String;

    .line 76
    const-string v1, "\u53ea\u63d0\u9192"

    const-string v2, "\u81ea\u52a8\u5f39\u5f55\u5c4f"

    const-string v3, "\u5173\u95ed"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->GW_LABEL:[Ljava/lang/String;

    .line 85
    const-string v1, "\u667a\u80fd\u6298\u4e2d"

    const-string v2, "\u957f\u56de\u770b"

    const-string v3, "\u4e0d\u5199\u5b58\u50a8"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->SM_LABEL:[Ljava/lang/String;

    .line 86
    const-string v1, "\u8fb9\u5f55\u8fb9\u5199\u5b58\u50a8\uff0c\u5185\u5b58\u51e0\u4e4e\u4e0d\u5360\u3002\u56de\u770b\u65f6\u957f\u8ddf\u7740\u300c\u5b58\u50a8\u4e0a\u9650\u300d\u7684\u4e00\u534a\u8d70\uff0c\u65e5\u5e38\u591f\u7528\uff08\u63a8\u8350\uff09"

    const-string v2, "\u8fb9\u5f55\u8fb9\u5199\u5b58\u50a8\uff0c\u56de\u770b\u65f6\u957f\u53ef\u4ee5\u62c9\u5230 10 \u5206\u949f\u3002\u5360\u5b58\u50a8\u66f4\u591a\uff0c\u957f\u65f6\u95f4\u56de\u770b\u9009\u5b83"

    const-string v3, "\u56de\u770b\u7f13\u51b2\u53ea\u653e\u5185\u5b58\u3001\u4e0d\u5360\u624b\u673a\u5b58\u50a8\u3002\u6700\u7701\u7535\u3001\u6700\u4e0d\u6253\u6270\u6e38\u620f\uff0c\u4f46\u56de\u770b\u65f6\u957f\u53d7\u5185\u5b58\u9650\u5236\uff081080p60 \u7ea6 1 \u5206\u949f\uff09"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->SM_TIP:[Ljava/lang/String;

    .line 630
    const-string v2, "\u58a8\u7389"

    const-string v3, "\u6696\u591c"

    const-string v4, "\u51b7\u96fe"

    const-string v5, "\u7d2b\u591c"

    const-string v6, "\u7eaf\u9ed1"

    const-string v7, "\u81ea\u5b9a\u4e49"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ache/replay/Settings;->BG_THEME_NAMES:[Ljava/lang/String;

    .line 632
    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Lcom/ache/replay/Settings;->BG_BASE:[I

    .line 635
    new-array v1, v0, [F

    fill-array-data v1, :array_4

    sput-object v1, Lcom/ache/replay/Settings;->BG_HUE:[F

    .line 637
    new-array v1, v0, [F

    fill-array-data v1, :array_5

    sput-object v1, Lcom/ache/replay/Settings;->BG_SPREAD:[F

    .line 639
    new-array v1, v0, [F

    fill-array-data v1, :array_6

    sput-object v1, Lcom/ache/replay/Settings;->BG_SAT:[F

    .line 645
    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Lcom/ache/replay/Settings;->BG_FIELD_A:[I

    .line 647
    new-array v0, v0, [I

    fill-array-data v0, :array_8

    sput-object v0, Lcom/ache/replay/Settings;->BG_FIELD_B:[I

    .line 649
    const-string v1, "\u8fd1\u9ed1\u5e95 + \u7425\u73c0\u6697\u91d1\u96fe\uff0c\u548c\u9999\u69df\u91d1\u662f\u4e00\u8def\u7684\uff08\u63a8\u8350\uff09"

    const-string v2, "\u539f\u6765\u7684\u6837\u5b50\uff1a\u6696\u68d5\u5e95 + \u5f69\u8272\u5149\u6591\uff0c\u5e95\u8272\u4f1a\u968f\u65f6\u95f4\u53d8"

    const-string v3, "\u8fd1\u9ed1\u504f\u84dd + \u51b7\u9752\u5149\u6591"

    const-string v4, "\u8fd1\u9ed1\u504f\u975b + \u7d2b\u8c03\u5149\u6591"

    const-string v5, "\u7eaf\u8fd1\u9ed1\u3001\u4e0d\u51fa\u5149\u6591 \u2014\u2014 \u6700\u886c\u6db2\u6001\u73bb\u7483\u7684\u8fb9\u5149"

    const-string v6, "\u5e95\u8272\u8fd1\u9ed1\uff0c\u8272\u8c03\u4f60\u81ea\u5df1\u62d6"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/Settings;->BG_THEME_TIP:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x500
        0x780
        0xa98
        0xa00
        0xf00
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x1e
        0x2d
        0x3c
        0x5a
        0x78
        0x90
        0xa5
        0xb9
    .end array-data

    :array_2
    .array-data 4
        0xf
        0x1e
        0x3c
        0x5a
        0x78
        0xb4
    .end array-data

    :array_3
    .array-data 4
        -0xf8f8f6
        -0xd5e0e6
        -0xfaf8f4
        -0xf8faf4
        -0xfafaf9
        -0xf8f8f6
    .end array-data

    :array_4
    .array-data 4
        0x42180000    # 38.0f
        -0x40800000    # -1.0f
        0x434d0000    # 205.0f
        0x43880000    # 272.0f
        -0x40800000    # -1.0f
        0x42180000    # 38.0f
    .end array-data

    :array_5
    .array-data 4
        0x3e99999a    # 0.3f
        0x0
        0x3ee66666    # 0.45f
        0x3ecccccd    # 0.4f
        0x0
        0x3ee66666    # 0.45f
    .end array-data

    :array_6
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f266666    # 0.65f
    .end array-data

    :array_7
    .array-data 4
        0x2affe2b0
        0x30ffb060
        0x268cc4ff
        0x26b08cff
        0x0
        0x2affe2b0
    .end array-data

    :array_8
    .array-data 4
        0x1e7a8cd0
        0x18c07850
        0x184fb8b0
        0x186a5ad0
        0x0
        0x1e7a8cd0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static align16(I)I
    .locals 1

    .line 311
    const/16 v0, 0x10

    div-int/2addr p0, v0

    mul-int/2addr p0, v0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static applyTier(Landroid/content/Context;I)V
    .locals 4

    .line 266
    if-ltz p1, :cond_1

    .line 267
    sget-object v0, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    .line 268
    array-length v1, v0

    if-lt p1, v1, :cond_0

    .line 269
    return-void

    .line 271
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    sget-object v2, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {p0, v3, p1}, Lcom/ache/replay/Settings;->tierResIndexFor(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result p0

    aget-object p0, v2, p0

    iget p0, p0, Lcom/ache/replay/Settings$Res;->longSide:I

    const-string v2, "res_long"

    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    aget-object v0, v0, p1

    iget v0, v0, Lcom/ache/replay/Settings$Tier;->fps:I

    const-string v1, "fps_value"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "tier"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 273
    :cond_1
    return-void
.end method

.method public static bgIntensityScale(Landroid/content/Context;)F
    .locals 1

    .line 706
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgIntensity(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr p0, v0

    const v0, 0x3ecccccd    # 0.4f

    add-float/2addr p0, v0

    return p0
.end method

.method public static bgSpeedPhase(Landroid/content/Context;)F
    .locals 1

    .line 882
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgSpeed(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3a83126f    # 0.001f

    mul-float/2addr p0, v0

    return p0
.end method

.method public static bufferBudgetBytes(Landroid/content/Context;)J
    .locals 4

    .line 437
    const-wide/16 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 440
    goto :goto_0

    .line 438
    :catchall_0
    move-exception v2

    .line 439
    move-wide v2, v0

    .line 441
    :goto_0
    cmp-long v0, v2, v0

    if-gtz v0, :cond_0

    .line 443
    :try_start_1
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    int-to-long v0, p0

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    mul-long/2addr v2, v0

    .line 446
    goto :goto_1

    .line 444
    :catchall_1
    move-exception p0

    .line 445
    const-wide/32 v2, 0x8000000

    .line 448
    :cond_0
    :goto_1
    const-wide/16 v0, 0x3

    div-long/2addr v2, v0

    const-wide/32 v0, 0x9000000

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x1800000

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static computeBitrate(III)I
    .locals 2

    .line 410
    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    long-to-float p0, v0

    const p1, 0x49fd2000    # 2073600.0f

    div-float/2addr p0, p1

    .line 411
    const p1, 0x3e99999a    # 0.3f

    cmpg-float p1, p0, p1

    if-gtz p1, :cond_0

    .line 412
    const/high16 p0, 0x300000

    goto :goto_0

    .line 413
    :cond_0
    const p1, 0x3f0ccccd    # 0.55f

    cmpg-float p1, p0, p1

    if-gtz p1, :cond_1

    .line 414
    const/high16 p0, 0x800000

    goto :goto_0

    .line 415
    :cond_1
    const p1, 0x3fb33333    # 1.4f

    cmpg-float p1, p0, p1

    if-gtz p1, :cond_2

    .line 416
    const/high16 p0, 0x1000000

    goto :goto_0

    .line 417
    :cond_2
    const p1, 0x3ff33333    # 1.9f

    cmpg-float p1, p0, p1

    if-gtz p1, :cond_3

    .line 418
    const/high16 p0, 0x1800000

    goto :goto_0

    .line 420
    :cond_3
    const p1, 0x40266666    # 2.6f

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_4

    const/high16 p0, 0x2000000

    goto :goto_0

    :cond_4
    const/high16 p0, 0x3800000

    .line 425
    :goto_0
    const/16 p1, 0xf

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-double p1, p1

    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    .line 426
    const-wide v0, 0x3fe3333333333333L    # 0.6

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    double-to-float p1, p1

    .line 427
    int-to-float p0, p0

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static computeSize(Landroid/content/Context;Landroid/util/DisplayMetrics;)[I
    .locals 0

    .line 290
    invoke-static {p0}, Lcom/ache/replay/Settings;->getResIndex(Landroid/content/Context;)I

    move-result p0

    invoke-static {p1, p0}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object p0

    return-object p0
.end method

.method public static currentTierName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 285
    invoke-static {p0}, Lcom/ache/replay/Settings;->matchTier(Landroid/content/Context;)I

    move-result p0

    .line 286
    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u81ea\u5b9a\u4e49"

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    aget-object p0, v0, p0

    iget-object p0, p0, Lcom/ache/replay/Settings$Tier;->name:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public static displayMaxHz(Landroid/content/Context;)I
    .locals 8

    .line 322
    const/16 v0, 0x3c

    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 323
    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 324
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 325
    nop

    .line 326
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v6, v1, v4

    .line 327
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    cmpl-float v7, v7, v5

    if-lez v7, :cond_0

    .line 328
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    .line 326
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 331
    :cond_1
    cmpg-float v1, v5, v3

    if-gtz v1, :cond_2

    .line 332
    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result v5

    .line 334
    :cond_2
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v1, 0x1e

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 336
    :cond_3
    return v0

    .line 337
    :catchall_0
    move-exception p0

    .line 338
    return v0
.end method

.method public static displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    .locals 3

    .line 989
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 991
    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 992
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 993
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 994
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v1, :cond_0

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    .line 995
    return-object v0

    .line 999
    :cond_0
    goto :goto_0

    .line 998
    :catchall_0
    move-exception v1

    .line 1002
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 1003
    if-eqz p0, :cond_1

    iget v1, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v1, :cond_1

    iget v1, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v1, :cond_1

    .line 1004
    iget v1, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1005
    iget v1, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1006
    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    iput p0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1007
    return-object v0

    .line 1010
    :cond_1
    goto :goto_1

    .line 1009
    :catchall_1
    move-exception p0

    .line 1011
    :goto_1
    const/16 p0, 0x438

    iput p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1012
    const/16 p0, 0x780

    iput p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1013
    const/16 p0, 0x140

    iput p0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 1014
    return-object v0
.end method

.method public static getAudioMode(Landroid/content/Context;)I
    .locals 2

    .line 843
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "audio_mode"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getBallAlpha(Landroid/content/Context;)I
    .locals 2

    .line 826
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "ball_alpha"

    const/16 v1, 0x28

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x14

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBallSize(Landroid/content/Context;)I
    .locals 2

    .line 817
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "ball_size"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x2

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBgCount(Landroid/content/Context;)I
    .locals 2

    .line 886
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "bg_count"

    const/16 v1, 0x1e

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBgHue(Landroid/content/Context;)I
    .locals 2

    .line 689
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "bg_hue"

    const/16 v1, 0x26

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x167

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBgImageUri(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "bg_image_uri"

    const-string p0, ""

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getBgIntensity(Landroid/content/Context;)I
    .locals 2

    .line 698
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "bg_intensity"

    const/4 v1, 0x5

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xa

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBgSpeed(Landroid/content/Context;)I
    .locals 2

    .line 874
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "bg_speed"

    const/4 v1, 0x4

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xa

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBgTheme(Landroid/content/Context;)I
    .locals 2

    .line 679
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "bg_theme"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 680
    if-ltz p0, :cond_1

    const/4 v0, 0x5

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static getFps(Landroid/content/Context;)I
    .locals 5

    .line 234
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fps_value"

    const/16 v1, 0x3c

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 235
    sget-object v0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget v4, v0, v3

    .line 236
    if-ne v4, p0, :cond_0

    .line 237
    return p0

    .line 235
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 240
    :cond_1
    return v1
.end method

.method public static getGameWatchMode(Landroid/content/Context;)I
    .locals 2

    .line 851
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "gw_mode"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 852
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "game_watch"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 854
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 855
    if-ltz p0, :cond_2

    const/4 v1, 0x2

    if-le p0, v1, :cond_1

    goto :goto_0

    .line 858
    :cond_1
    return p0

    .line 856
    :cond_2
    :goto_0
    return v0
.end method

.method public static getMaxMb(Landroid/content/Context;)I
    .locals 2

    .line 791
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "max_mb"

    const/16 v1, 0x3c00

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 792
    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x32000

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x400

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_0
    return v1
.end method

.method public static getResIndex(Landroid/content/Context;)I
    .locals 3

    .line 190
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "res_long"

    const/high16 v2, -0x80000000

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 191
    if-ne v0, v2, :cond_0

    .line 192
    invoke-static {p0}, Lcom/ache/replay/Settings;->migrateOldResIndex(Landroid/content/Context;)I

    move-result v0

    .line 194
    :cond_0
    const/4 p0, 0x0

    .line 196
    :goto_0
    sget-object v1, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 197
    array-length v2, v1

    if-ge p0, v2, :cond_2

    .line 198
    aget-object v1, v1, p0

    iget v1, v1, Lcom/ache/replay/Settings$Res;->longSide:I

    if-ne v1, v0, :cond_1

    .line 199
    return p0

    .line 201
    :cond_1
    add-int/lit8 p0, p0, 0x1

    .line 205
    goto :goto_0

    .line 203
    :cond_2
    const/4 p0, 0x2

    return p0
.end method

.method public static getScope(Landroid/content/Context;)I
    .locals 2

    .line 670
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "rec_scope"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 671
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    return v1
.end method

.method public static getSeconds(Landroid/content/Context;)I
    .locals 2

    .line 756
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "seconds"

    const/16 v1, 0x3c

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x708

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x5

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getSecondsMode(Landroid/content/Context;)I
    .locals 2

    .line 464
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "seconds_mode"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 465
    if-ltz p0, :cond_1

    const/4 v0, 0x2

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static getSeenVersion(Landroid/content/Context;)I
    .locals 2

    .line 711
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "seen_version"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getTierIndex(Landroid/content/Context;)I
    .locals 2

    .line 276
    invoke-static {p0}, Lcom/ache/replay/Settings;->matchTier(Landroid/content/Context;)I

    move-result v0

    .line 277
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "tier"

    const/4 v1, 0x2

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :cond_0
    return v0
.end method

.method public static hasOverlay(Landroid/content/Context;)Z
    .locals 5

    .line 738
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 739
    return v0

    .line 742
    :cond_0
    goto :goto_0

    .line 741
    :catchall_0
    move-exception v1

    .line 744
    :goto_0
    const/4 v1, 0x0

    :try_start_1
    const-string v2, "appops"

    .line 745
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager;

    .line 746
    if-eqz v2, :cond_2

    .line 747
    const-string v3, "android:system_alert_window"

    .line 748
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 747
    invoke-virtual {v2, v3, v4, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    return v0

    .line 751
    :cond_2
    goto :goto_2

    .line 750
    :catchall_1
    move-exception p0

    .line 752
    :goto_2
    return v1
.end method

.method public static isGameWatchOn(Landroid/content/Context;)Z
    .locals 0

    .line 866
    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isRotateKeep(Landroid/content/Context;)Z
    .locals 2

    .line 808
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "rotate_keep"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isWideThumb(Landroid/content/Context;)Z
    .locals 2

    .line 835
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "wide_thumb"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static matchTier(Landroid/content/Context;)I
    .locals 6

    .line 248
    invoke-static {p0}, Lcom/ache/replay/Settings;->getResIndex(Landroid/content/Context;)I

    move-result v0

    .line 249
    invoke-static {p0}, Lcom/ache/replay/Settings;->getFps(Landroid/content/Context;)I

    move-result v1

    .line 250
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 251
    const/4 v3, 0x0

    .line 253
    :goto_0
    sget-object v4, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    .line 254
    array-length v5, v4

    if-ge v3, v5, :cond_1

    .line 255
    invoke-static {p0, v2, v3}, Lcom/ache/replay/Settings;->tierResIndexFor(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v5

    if-ne v5, v0, :cond_0

    aget-object v4, v4, v3

    iget v4, v4, Lcom/ache/replay/Settings$Tier;->fps:I

    if-ne v4, v1, :cond_0

    .line 256
    return v3

    .line 258
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 262
    goto :goto_0

    .line 260
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static maxSecondsFor(Landroid/content/Context;III)I
    .locals 8

    .line 452
    invoke-static {p1, p2, p3}, Lcom/ache/replay/Settings;->computeBitrate(III)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x8

    div-long/2addr p1, v0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 453
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result p3

    const-wide/16 v0, 0x5

    const-wide/16 v2, 0x708

    if-eqz p3, :cond_0

    .line 455
    invoke-static {p0}, Lcom/ache/replay/Settings;->spoolBudgetBytes(Landroid/content/Context;)J

    move-result-wide v4

    mul-long v6, p1, v2

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 456
    div-long/2addr v4, p1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    .line 458
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->bufferBudgetBytes(Landroid/content/Context;)J

    move-result-wide v4

    div-long/2addr v4, p1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method public static maxSecondsNow(Landroid/content/Context;)I
    .locals 4

    .line 765
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 766
    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I

    move-result v1

    .line 767
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Settings;->resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v2

    .line 768
    invoke-static {v0, v1}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 769
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-static {p0, v1, v0, v2}, Lcom/ache/replay/Settings;->maxSecondsFor(Landroid/content/Context;III)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 770
    :catchall_0
    move-exception p0

    .line 771
    const/16 p0, 0x708

    return p0
.end method

.method public static mbPerMinute(I)I
    .locals 1

    .line 431
    int-to-float p0, p0

    const/high16 v0, 0x41000000    # 8.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x44800000    # 1024.0f

    div-float/2addr p0, v0

    div-float/2addr p0, v0

    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static migrateOldResIndex(Landroid/content/Context;)I
    .locals 4

    .line 211
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "res_index"

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 212
    const/16 v1, 0x780

    if-ltz v0, :cond_1

    .line 213
    sget-object v2, Lcom/ache/replay/Settings;->OLD_RES_SIDES:[I

    .line 214
    array-length v3, v2

    if-ge v0, v3, :cond_0

    .line 215
    aget v0, v2, v0

    move v1, v0

    goto :goto_0

    .line 217
    :cond_0
    nop

    .line 219
    :goto_0
    goto :goto_1

    .line 220
    :cond_1
    nop

    .line 222
    :goto_1
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "res_long"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 223
    return v1
.end method

.method public static plan(Landroid/content/Context;Landroid/util/DisplayMetrics;)Lcom/ache/replay/Settings$Plan;
    .locals 8

    .line 394
    invoke-static {p0}, Lcom/ache/replay/Settings;->getResIndex(Landroid/content/Context;)I

    move-result v0

    .line 395
    invoke-static {p0}, Lcom/ache/replay/Settings;->getFps(Landroid/content/Context;)I

    move-result v1

    .line 396
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I

    move-result v4

    .line 397
    invoke-static {p0, p1, v4}, Lcom/ache/replay/Settings;->resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v6

    .line 398
    invoke-static {p1, v4}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object p0

    .line 399
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    aget-object v2, v2, v4

    iget-object v2, v2, Lcom/ache/replay/Settings$Res;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u00b7 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "fps"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-ne v4, v0, :cond_0

    if-ne v6, v1, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    const-string v2, "\uff08\u5df2\u81ea\u52a8\u964d\u7ea7\uff09"

    :goto_0
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 400
    nop

    .line 401
    const/4 p1, 0x0

    aget v2, p0, p1

    const/4 v5, 0x1

    aget p0, p0, v5

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 402
    if-ne v4, v0, :cond_1

    if-ne v6, v1, :cond_1

    .line 403
    move v7, p1

    goto :goto_1

    .line 405
    :cond_1
    move v7, v5

    :goto_1
    new-instance p1, Lcom/ache/replay/Settings$Plan;

    move-object v2, p1

    move v5, p0

    invoke-direct/range {v2 .. v7}, Lcom/ache/replay/Settings$Plan;-><init>(Ljava/lang/String;IIIZ)V

    return-object p1
.end method

.method public static replayWindowBytes(Landroid/content/Context;III)J
    .locals 2

    .line 487
    invoke-static {p1, p2, p3}, Lcom/ache/replay/Settings;->computeBitrate(III)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x8

    div-long/2addr p1, v0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 488
    const/16 p3, 0x708

    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p3, 0x5

    invoke-static {p3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long v0, p0

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method public static resFitsScreen(Landroid/util/DisplayMetrics;I)Z
    .locals 3

    .line 315
    sget-object v0, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 316
    array-length v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    .line 317
    invoke-virtual {p1}, Lcom/ache/replay/Settings$Res;->isNative()Z

    move-result v0

    if-nez v0, :cond_1

    iget p1, p1, Lcom/ache/replay/Settings$Res;->longSide:I

    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-gt p1, p0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :cond_1
    :goto_0
    return v2
.end method

.method public static resIndexForLong(I)I
    .locals 3

    .line 119
    const/4 v0, 0x0

    .line 121
    :goto_0
    sget-object v1, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 122
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 123
    aget-object v1, v1, v0

    iget v1, v1, Lcom/ache/replay/Settings$Res;->longSide:I

    if-ne v1, p0, :cond_0

    .line 124
    return v0

    .line 126
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 130
    goto :goto_0

    .line 128
    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method public static resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I
    .locals 9

    .line 343
    invoke-static {p0}, Lcom/ache/replay/Settings;->getFps(Landroid/content/Context;)I

    move-result v0

    .line 344
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMaxHz(Landroid/content/Context;)I

    move-result v1

    .line 345
    if-gt v0, v1, :cond_0

    invoke-static {p0, p1, p2, v0}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 346
    return v0

    .line 348
    :cond_0
    nop

    .line 349
    sget-object v2, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, -0x1

    move v6, v4

    :goto_0
    if-ge v6, v3, :cond_2

    aget v7, v2, v6

    .line 350
    if-gt v7, v0, :cond_1

    if-gt v7, v1, :cond_1

    invoke-static {p0, p1, p2, v7}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 351
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 349
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 354
    :cond_2
    if-lez v5, :cond_3

    goto :goto_1

    :cond_3
    sget-object p0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget p0, p0, v4

    const/16 p1, 0x1e

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    :goto_1
    return v5
.end method

.method public static resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I
    .locals 8

    .line 358
    invoke-static {p0}, Lcom/ache/replay/Settings;->getResIndex(Landroid/content/Context;)I

    move-result v0

    .line 359
    sget-object v1, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {p0, p1, v0, v1}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 360
    return v0

    .line 362
    :cond_0
    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 363
    aget v1, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 364
    nop

    .line 365
    nop

    .line 366
    const/4 v1, -0x1

    move v4, v2

    move v5, v4

    :goto_0
    sget-object v6, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    array-length v6, v6

    if-ge v4, v6, :cond_2

    .line 367
    invoke-static {p1, v4}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v6

    .line 368
    aget v7, v6, v2

    aget v6, v6, v3

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 369
    if-gt v6, v0, :cond_1

    sget-object v7, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v7, v7, v2

    invoke-static {p0, p1, v4, v7}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v7

    if-eqz v7, :cond_1

    if-le v6, v1, :cond_1

    .line 370
    nop

    .line 371
    move v5, v4

    move v1, v6

    .line 366
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 374
    :cond_2
    return v5
.end method

.method public static setAudioMode(Landroid/content/Context;I)V
    .locals 1

    .line 847
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "audio_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 848
    return-void
.end method

.method public static setBallAlpha(Landroid/content/Context;I)V
    .locals 1

    .line 830
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x14

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "ball_alpha"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 831
    return-void
.end method

.method public static setBallSize(Landroid/content/Context;I)V
    .locals 1

    .line 821
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "ball_size"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 822
    return-void
.end method

.method public static setBgCount(Landroid/content/Context;I)V
    .locals 1

    .line 890
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "bg_count"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 891
    return-void
.end method

.method public static setBgHue(Landroid/content/Context;I)V
    .locals 1

    .line 693
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/16 v0, 0x167

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "bg_hue"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 694
    return-void
.end method

.method public static setBgImageUri(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string p0, "bg_image_uri"

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static setBgIntensity(Landroid/content/Context;I)V
    .locals 1

    .line 702
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/16 v0, 0xa

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "bg_intensity"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 703
    return-void
.end method

.method public static setBgSpeed(Landroid/content/Context;I)V
    .locals 1

    .line 878
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/16 v0, 0xa

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "bg_speed"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 879
    return-void
.end method

.method public static setBgTheme(Landroid/content/Context;I)V
    .locals 1

    .line 684
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x5

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "bg_theme"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 685
    return-void
.end method

.method public static setFps(Landroid/content/Context;I)V
    .locals 1

    .line 244
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fps_value"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 245
    return-void
.end method

.method public static setGameWatchMode(Landroid/content/Context;I)V
    .locals 1

    .line 862
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "gw_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 863
    return-void
.end method

.method public static setGameWatchOn(Landroid/content/Context;Z)V
    .locals 0

    .line 870
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->setGameWatchMode(Landroid/content/Context;I)V

    .line 871
    return-void
.end method

.method public static setMaxMb(Landroid/content/Context;I)V
    .locals 1

    .line 796
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "max_mb"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 797
    return-void
.end method

.method public static setResIndex(Landroid/content/Context;I)V
    .locals 2

    .line 227
    sget-object v0, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 228
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    iget p1, p1, Lcom/ache/replay/Settings$Res;->longSide:I

    const-string v0, "res_long"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 229
    return-void
.end method

.method public static setRotateKeep(Landroid/content/Context;Z)V
    .locals 1

    .line 812
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "rotate_keep"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 813
    return-void
.end method

.method public static setScope(Landroid/content/Context;I)V
    .locals 1

    .line 675
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string p1, "rec_scope"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 676
    return-void
.end method

.method public static setSeconds(Landroid/content/Context;I)V
    .locals 1

    .line 760
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x5

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const-string p1, "seconds"

    invoke-interface {v0, p1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 761
    return-void
.end method

.method public static setSecondsMode(Landroid/content/Context;I)V
    .locals 1

    .line 469
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string v0, "seconds_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 470
    return-void
.end method

.method public static setSeenVersion(Landroid/content/Context;I)V
    .locals 1

    .line 715
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "seen_version"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 716
    return-void
.end method

.method public static setTierIndex(Landroid/content/Context;I)V
    .locals 0

    .line 281
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->applyTier(Landroid/content/Context;I)V

    .line 282
    return-void
.end method

.method public static setWideThumb(Landroid/content/Context;Z)V
    .locals 1

    .line 839
    invoke-static {p0}, Lcom/ache/replay/Settings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "wide_thumb"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 840
    return-void
.end method

.method public static sizeForIndex(Landroid/util/DisplayMetrics;I)[I
    .locals 3

    .line 294
    sget-object v0, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    .line 295
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    .line 296
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 297
    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 298
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 299
    invoke-virtual {p1}, Lcom/ache/replay/Settings$Res;->isNative()Z

    move-result v2

    if-nez v2, :cond_1

    iget v2, p1, Lcom/ache/replay/Settings$Res;->longSide:I

    if-lt v2, v1, :cond_0

    goto :goto_0

    .line 306
    :cond_0
    iget p1, p1, Lcom/ache/replay/Settings$Res;->longSide:I

    int-to-float p1, p1

    int-to-float v1, v1

    div-float/2addr p1, v1

    .line 307
    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Lcom/ache/replay/Settings;->align16(I)I

    move-result v0

    int-to-float p0, p0

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/ache/replay/Settings;->align16(I)I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 300
    :cond_1
    :goto_0
    invoke-static {v0}, Lcom/ache/replay/Settings;->align16(I)I

    move-result p1

    invoke-static {p0}, Lcom/ache/replay/Settings;->align16(I)I

    move-result p0

    filled-new-array {p1, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 186
    const-string v0, "replay_cfg"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static spoolBudgetBytes(Landroid/content/Context;)J
    .locals 5

    .line 474
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result v0

    .line 475
    if-nez v0, :cond_0

    .line 476
    const-wide/16 v0, 0x0

    return-wide v0

    .line 478
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->getMaxMb(Landroid/content/Context;)I

    move-result p0

    int-to-long v1, p0

    .line 479
    const/4 p0, 0x1

    if-ne v0, p0, :cond_1

    .line 480
    const-wide/16 v3, 0x2

    div-long/2addr v1, v3

    .line 482
    :cond_1
    const-wide/16 v3, 0x400

    mul-long/2addr v1, v3

    mul-long/2addr v1, v3

    const-wide/32 v3, 0x4000000

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static statusBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 721
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 722
    if-lez v0, :cond_0

    .line 723
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 726
    :cond_0
    goto :goto_0

    .line 725
    :catchall_0
    move-exception p0

    .line 727
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static storageIndex(I)I
    .locals 3

    .line 776
    const/4 v0, 0x0

    .line 778
    :goto_0
    sget-object v1, Lcom/ache/replay/Settings;->STORAGE_MB:[I

    .line 779
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 780
    aget v1, v1, v0

    if-ne v1, p0, :cond_0

    .line 781
    return v0

    .line 783
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 787
    goto :goto_0

    .line 785
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static tierParams(Landroid/content/Context;Landroid/util/DisplayMetrics;I)Ljava/lang/String;
    .locals 3

    .line 175
    const-string v0, ""

    if-gez p2, :cond_0

    .line 176
    return-object v0

    .line 178
    :cond_0
    sget-object v1, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    .line 179
    array-length v2, v1

    if-lt p2, v2, :cond_1

    .line 180
    return-object v0

    .line 182
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    invoke-static {p0, p1, p2}, Lcom/ache/replay/Settings;->tierResIndexFor(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result p0

    aget-object p0, v2, p0

    iget-object p0, p0, Lcom/ache/replay/Settings$Res;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget-object p1, v1, p2

    iget p1, p1, Lcom/ache/replay/Settings$Tier;->fps:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "fps"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tierResIndexFor(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I
    .locals 10

    .line 136
    const/16 v0, 0x780

    if-ltz p2, :cond_1

    .line 137
    sget-object v1, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    .line 138
    array-length v2, v1

    if-ge p2, v2, :cond_0

    .line 139
    aget-object p2, v1, p2

    iget p2, p2, Lcom/ache/replay/Settings$Tier;->resLong:I

    move v0, p2

    goto :goto_0

    .line 141
    :cond_0
    nop

    .line 143
    :goto_0
    goto :goto_1

    .line 144
    :cond_1
    nop

    .line 146
    :goto_1
    sget-object p2, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    const/4 v1, 0x0

    aget p2, p2, v1

    .line 147
    nop

    .line 148
    nop

    .line 149
    nop

    .line 150
    nop

    .line 151
    const/4 v2, -0x1

    const v3, 0x7fffffff

    move v6, v1

    move v4, v2

    move v5, v3

    move v3, v4

    :goto_2
    sget-object v7, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    array-length v7, v7

    if-ge v6, v7, :cond_4

    .line 152
    invoke-static {p1, v6}, Lcom/ache/replay/Settings;->resFitsScreen(Landroid/util/DisplayMetrics;I)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-static {p0, p1, v6, p2}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 153
    invoke-static {p1, v6}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v7

    .line 154
    aget v8, v7, v1

    const/4 v9, 0x1

    aget v7, v7, v9

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 155
    if-gt v7, v0, :cond_2

    if-le v7, v4, :cond_2

    .line 156
    nop

    .line 157
    move v2, v6

    move v4, v7

    .line 159
    :cond_2
    if-ge v7, v5, :cond_3

    .line 160
    nop

    .line 161
    move v3, v6

    move v5, v7

    .line 151
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 165
    :cond_4
    if-ltz v2, :cond_5

    .line 166
    return v2

    .line 168
    :cond_5
    if-ltz v3, :cond_6

    .line 169
    return v3

    .line 171
    :cond_6
    const/4 p0, 0x2

    return p0
.end method

