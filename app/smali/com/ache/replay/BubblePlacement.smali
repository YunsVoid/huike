.class public final Lcom/ache/replay/BubblePlacement;
.super Ljava/lang/Object;
.source "BubblePlacement.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bubble(IIIIIIIIIII)[I
    .locals 13

    .line 4
    move v0, p0

    move v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    sub-int v4, p2, v0

    move/from16 v5, p8

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sub-int v6, p3, v1

    move/from16 v7, p9

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 5
    sub-int v7, v2, v0

    sub-int v8, p2, v2

    sub-int v8, v8, p6

    sub-int v9, v3, v1

    sub-int v10, p3, v3

    sub-int v10, v10, p7

    filled-new-array {v7, v8, v9, v10}, [I

    move-result-object v7

    .line 6
    const/4 v8, 0x0

    move v9, v5

    move v10, v8

    :goto_0
    const/4 v11, 0x4

    if-ge v9, v11, :cond_1

    aget v11, v7, v9

    aget v12, v7, v10

    if-le v11, v12, :cond_0

    move v10, v9

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 7
    :cond_1
    sub-int v7, p6, v4

    const/4 v9, 0x2

    div-int/2addr v7, v9

    add-int/2addr v7, v2

    sub-int v11, p7, v6

    div-int/2addr v11, v9

    add-int/2addr v11, v3

    .line 8
    if-nez v10, :cond_2

    sub-int v7, v2, p10

    sub-int/2addr v7, v4

    goto :goto_1

    :cond_2
    if-ne v10, v5, :cond_3

    add-int v7, v2, p6

    add-int v7, v7, p10

    goto :goto_1

    :cond_3
    if-ne v10, v9, :cond_4

    sub-int v9, v3, p10

    sub-int v11, v9, v6

    goto :goto_1

    :cond_4
    add-int v9, v3, p7

    add-int v11, v9, p10

    .line 9
    :goto_1
    sub-int v9, p2, v4

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {p0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int v7, p3, v6

    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {p1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 11
    add-int v7, v2, p6

    if-ge v0, v7, :cond_5

    add-int v7, v0, v4

    if-le v7, v2, :cond_5

    add-int v2, v3, p7

    if-ge v1, v2, :cond_5

    add-int v2, v1, v6

    if-le v2, v3, :cond_5

    move v8, v5

    .line 12
    :cond_5
    xor-int/lit8 v2, v8, 0x1

    filled-new-array {v0, v1, v4, v6, v2}, [I

    move-result-object v0

    return-object v0
.end method
