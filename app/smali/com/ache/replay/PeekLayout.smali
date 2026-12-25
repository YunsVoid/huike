.class public final Lcom/ache/replay/PeekLayout;
.super Ljava/lang/Object;
.source "PeekLayout.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static offset(Ljava/lang/String;II)I
    .locals 3

    .line 6
    const-string v0, "left"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "right"

    if-eqz v0, :cond_0

    const/high16 v0, 0x42600000    # 56.0f

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x433b0000    # 187.0f

    goto :goto_0

    :cond_1
    const-string v0, "top"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/high16 v0, 0x42a80000    # 84.0f

    goto :goto_0

    :cond_2
    const/high16 v0, 0x43300000    # 176.0f

    .line 7
    :goto_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x43800000    # 256.0f

    if-nez v1, :cond_4

    const-string v1, "bottom"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    int-to-float p0, p1

    mul-float/2addr p0, v0

    div-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    neg-int p0, p0

    goto :goto_2

    :cond_4
    :goto_1
    int-to-float p0, p1

    mul-float/2addr p0, v0

    div-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    sub-int p0, p2, p0

    :goto_2
    return p0
.end method

.method public static strip(II)I
    .locals 2

    .line 4
    int-to-float v0, p0

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method
