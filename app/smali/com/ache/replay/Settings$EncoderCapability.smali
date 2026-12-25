.class public Lcom/ache/replay/Settings$EncoderCapability;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EncoderCapability"
.end annotation


# static fields
.field private static sCache:[Ljava/lang/Boolean;

.field private static sCacheKey:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 895
    const/4 v0, 0x0

    sput v0, Lcom/ache/replay/Settings$EncoderCapability;->sCacheKey:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 893
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findEncoder()Landroid/media/MediaCodecInfo;
    .locals 11

    .line 972
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/media/MediaCodecList;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v1}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 973
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 974
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v8, v2

    :goto_1
    if-ge v8, v7, :cond_1

    aget-object v9, v6, v8

    .line 975
    const-string v10, "video/avc"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v9, :cond_0

    .line 976
    return-object v5

    .line 974
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 972
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 981
    :cond_2
    return-object v0

    .line 982
    :catchall_0
    move-exception v1

    .line 983
    return-object v0
.end method

.method private static fpsIndex(I)I
    .locals 2

    .line 928
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 929
    sget-object v1, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_0

    .line 930
    return v0

    .line 928
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 933
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static probe(Landroid/util/DisplayMetrics;II)Z
    .locals 7

    .line 940
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object p0

    .line 941
    invoke-static {}, Lcom/ache/replay/Settings$EncoderCapability;->findEncoder()Landroid/media/MediaCodecInfo;

    move-result-object p1

    .line 942
    if-nez p1, :cond_0

    .line 943
    return v0

    .line 945
    :cond_0
    invoke-virtual {p1}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v1

    .line 946
    array-length v2, v1

    .line 947
    const/4 v3, 0x0

    move v4, v3

    .line 949
    :goto_0
    if-lt v4, v2, :cond_1

    .line 950
    nop

    .line 951
    const/4 p1, 0x0

    goto :goto_1

    .line 953
    :cond_1
    aget-object v5, v1, v4

    .line 954
    const-string v6, "video/avc"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 955
    add-int/lit8 v4, v4, 0x1

    .line 960
    goto :goto_0

    .line 957
    :cond_2
    invoke-virtual {p1, v5}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p1

    .line 958
    nop

    .line 961
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 962
    aget v1, p0, v3

    aget p0, p0, v0

    int-to-double v2, p2

    invoke-virtual {p1, v1, p0, v2, v3}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 964
    :cond_3
    return v0

    .line 965
    :catchall_0
    move-exception p0

    .line 966
    return v0
.end method

.method public static reset()V
    .locals 1

    .line 898
    const/4 v0, 0x0

    sput-object v0, Lcom/ache/replay/Settings$EncoderCapability;->sCache:[Ljava/lang/Boolean;

    .line 899
    return-void
.end method

.method public static supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z
    .locals 4

    .line 902
    iget p0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 903
    invoke-static {p3}, Lcom/ache/replay/Settings$EncoderCapability;->fpsIndex(I)I

    move-result v0

    .line 904
    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 905
    return v1

    .line 907
    :cond_0
    sget-object v2, Lcom/ache/replay/Settings$EncoderCapability;->sCache:[Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    sget v2, Lcom/ache/replay/Settings$EncoderCapability;->sCacheKey:I

    if-eq v2, p0, :cond_2

    .line 908
    :cond_1
    sget-object v2, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    array-length v2, v2

    sget-object v3, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v3, v3

    mul-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/Boolean;

    sput-object v2, Lcom/ache/replay/Settings$EncoderCapability;->sCache:[Ljava/lang/Boolean;

    .line 909
    sput p0, Lcom/ache/replay/Settings$EncoderCapability;->sCacheKey:I

    .line 911
    :cond_2
    sget-object p0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length p0, p0

    mul-int/2addr p0, p2

    add-int/2addr p0, v0

    .line 912
    if-ltz p0, :cond_4

    .line 913
    sget-object v0, Lcom/ache/replay/Settings$EncoderCapability;->sCache:[Ljava/lang/Boolean;

    .line 914
    array-length v2, v0

    if-ge p0, v2, :cond_4

    .line 915
    aget-object v0, v0, p0

    .line 916
    if-eqz v0, :cond_3

    .line 917
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 919
    :cond_3
    invoke-static {p1, p2, p3}, Lcom/ache/replay/Settings$EncoderCapability;->probe(Landroid/util/DisplayMetrics;II)Z

    move-result p1

    .line 920
    sget-object p2, Lcom/ache/replay/Settings$EncoderCapability;->sCache:[Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    aput-object p3, p2, p0

    .line 921
    return p1

    .line 924
    :cond_4
    return v1
.end method
