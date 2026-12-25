.class final Lcom/ache/replay/M3;
.super Ljava/lang/Object;
.source "M3.java"


# static fields
.field static final FLAT:Z = true

.field static final FLAT_BACKGROUND:Z = true

.field static final ON_PRIMARY_CONTAINER_DARK:I = -0xf1ebe6

.field static final ON_SURFACE:I = -0x26221e

.field static final ON_SURFACE_VARIANT:I = -0x655e56

.field static final OUTLINE:I = -0x91897f

.field static final OUTLINE_VARIANT:I = -0xd4cfc9

.field static final R_BUTTON:F = 20.0f

.field static final R_CARD:F = 20.0f

.field static final R_GROUP:F = 18.0f

.field static final R_PILL:F = 999.0f

.field static final SURFACE:I = -0xeceae8

.field static final SURFACE_CONTAINER:I = -0xdcd8d2

.field static final SURFACE_HIGH:I = -0xd1ccc5

.field static final SURFACE_LOW:I = -0xe6e3e0

.field static onPrimary:I

.field static onPrimaryContainer:I

.field static onSecondaryContainer:I

.field static onTertiaryContainer:I

.field static primary:I

.field static primaryContainer:I

.field private static sReady:Z

.field static secondaryContainer:I

.field static tertiaryContainer:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 57
    invoke-static {}, Lcom/ache/replay/M3;->applyPalette()V

    .line 58
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyPalette()V
    .locals 1

    .line 71
    const v0, 0xffffb1cb

    sput v0, Lcom/ache/replay/M3;->primary:I

    .line 72
    const v0, -0xf0eae5

    sput v0, Lcom/ache/replay/M3;->onPrimary:I

    .line 73
    const v0, -0xd5cbbe

    sput v0, Lcom/ache/replay/M3;->primaryContainer:I

    .line 74
    const v0, -0x392d20

    sput v0, Lcom/ache/replay/M3;->onPrimaryContainer:I

    .line 75
    const v0, -0xd9d3cc

    sput v0, Lcom/ache/replay/M3;->secondaryContainer:I

    .line 76
    const v0, -0x453c32

    sput v0, Lcom/ache/replay/M3;->onSecondaryContainer:I

    .line 77
    const v0, -0xd1d5dc

    sput v0, Lcom/ache/replay/M3;->tertiaryContainer:I

    .line 78
    const v0, -0x303948

    sput v0, Lcom/ache/replay/M3;->onTertiaryContainer:I

    .line 79
    return-void
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/ache/replay/Appearance;->init(Landroid/content/Context;)V
    return-void
.end method

.method private static legacyInit(Landroid/content/Context;)V
    .locals 1

    const-class p0, Lcom/ache/replay/M3;

    monitor-enter p0

    .line 62
    :try_start_0
    sget-boolean v0, Lcom/ache/replay/M3;->sReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 63
    monitor-exit p0

    return-void

    .line 65
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Lcom/ache/replay/M3;->sReady:Z

    .line 66
    invoke-static {}, Lcom/ache/replay/M3;->applyPalette()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    .line 61
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static isDynamic()Z
    .locals 1

    .line 82
    const/4 v0, 0x0

    return v0
.end method
