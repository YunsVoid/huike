.class public final Lcom/ache/replay/QuickClipRange;
.super Ljava/lang/Object;
.source "QuickClipRange.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/QuickClipRange$Frame;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static endUs(Ljava/util/List;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/ache/replay/QuickClipRange$Frame;",
            ">;)J"
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lcom/ache/replay/QuickClipRange;->lastFrame(Ljava/util/List;)I

    move-result v0

    .line 21
    if-gez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ache/replay/QuickClipRange$Frame;

    invoke-interface {p0}, Lcom/ache/replay/QuickClipRange$Frame;->timestampUs()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public static fileSuffix()Ljava/lang/String;
    .locals 4

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_\u77ed\u7247_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const/16 v3, 0x24

    invoke-static {v1, v2, v3}, Ljava/lang/Long;->toUnsignedString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static lastFrame(Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/ache/replay/QuickClipRange$Frame;",
            ">;)I"
        }
    .end annotation

    .line 14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 15
    :goto_0
    if-ltz v0, :cond_0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/QuickClipRange$Frame;

    invoke-interface {v1}, Lcom/ache/replay/QuickClipRange$Frame;->isCodecConfig()Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 16
    :cond_0
    return v0
.end method

.method public static start(Ljava/util/List;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/ache/replay/QuickClipRange$Frame;",
            ">;I)I"
        }
    .end annotation

    .line 29
    invoke-static {p0}, Lcom/ache/replay/QuickClipRange;->lastFrame(Ljava/util/List;)I

    move-result v0

    .line 30
    const/4 v1, -0x1

    if-ltz v0, :cond_3

    if-gtz p1, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/QuickClipRange$Frame;

    invoke-interface {v2}, Lcom/ache/replay/QuickClipRange$Frame;->timestampUs()J

    move-result-wide v2

    int-to-long v4, p1

    const-wide/32 v6, 0xf4240

    mul-long/2addr v4, v6

    sub-long/2addr v2, v4

    .line 33
    const/4 p1, 0x0

    :goto_0
    if-gt p1, v0, :cond_2

    .line 34
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/QuickClipRange$Frame;

    .line 35
    invoke-interface {v4}, Lcom/ache/replay/QuickClipRange$Frame;->isCodecConfig()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v4}, Lcom/ache/replay/QuickClipRange$Frame;->isKeyFrame()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Lcom/ache/replay/QuickClipRange$Frame;->timestampUs()J

    move-result-wide v4

    cmp-long v4, v4, v2

    if-ltz v4, :cond_1

    return p1

    .line 33
    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 37
    :cond_2
    return v1

    .line 30
    :cond_3
    :goto_1
    return v1
.end method
