.class public final Lcom/ache/replay/TapSequence;
.super Ljava/lang/Object;
.source "TapSequence.java"


# instance fields
.field private doubleMode:Z

.field private final doubleSlop:F

.field private down:Z

.field private downAt:J

.field private firstUp:J

.field private firstX:F

.field private firstY:F

.field private final holdTimeout:J

.field private invalid:Z

.field private pending:Z

.field private second:Z

.field private final slop:F

.field private final timeout:J

.field private x:F

.field private y:F


# direct methods
.method public constructor <init>(FFJJ)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/ache/replay/TapSequence;->slop:F

    iput p2, p0, Lcom/ache/replay/TapSequence;->doubleSlop:F

    iput-wide p3, p0, Lcom/ache/replay/TapSequence;->timeout:J

    iput-wide p5, p0, Lcom/ache/replay/TapSequence;->holdTimeout:J

    .line 12
    return-void
.end method

.method private far(FFFFF)Z
    .locals 0

    .line 15
    sub-float/2addr p1, p3

    mul-float/2addr p1, p1

    sub-float/2addr p2, p4

    mul-float/2addr p2, p2

    add-float/2addr p1, p2

    mul-float/2addr p5, p5

    cmpl-float p1, p1, p5

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public event(IIFFJ)Z
    .locals 8

    .line 17
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_b

    const/4 p2, 0x3

    if-eq p1, p2, :cond_b

    const/4 p2, 0x5

    if-eq p1, p2, :cond_b

    const/4 p2, 0x6

    if-ne p1, p2, :cond_0

    goto/16 :goto_1

    .line 18
    :cond_0
    if-nez p1, :cond_3

    .line 19
    iget-boolean p1, p0, Lcom/ache/replay/TapSequence;->down:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/TapSequence;->reset()V

    .line 20
    :cond_1
    iget-boolean p1, p0, Lcom/ache/replay/TapSequence;->pending:Z

    if-eqz p1, :cond_2

    iget-wide p1, p0, Lcom/ache/replay/TapSequence;->firstUp:J

    cmp-long p1, p5, p1

    if-ltz p1, :cond_2

    iget-wide p1, p0, Lcom/ache/replay/TapSequence;->firstUp:J

    sub-long p1, p5, p1

    iget-wide v2, p0, Lcom/ache/replay/TapSequence;->timeout:J

    cmp-long p1, p1, v2

    if-gtz p1, :cond_2

    iget v5, p0, Lcom/ache/replay/TapSequence;->firstX:F

    iget v6, p0, Lcom/ache/replay/TapSequence;->firstY:F

    iget v7, p0, Lcom/ache/replay/TapSequence;->doubleSlop:F

    move-object v2, p0

    move v3, p3

    move v4, p4

    invoke-direct/range {v2 .. v7}, Lcom/ache/replay/TapSequence;->far(FFFFF)Z

    move-result p1

    if-nez p1, :cond_2

    move p1, v1

    goto :goto_0

    :cond_2
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lcom/ache/replay/TapSequence;->second:Z

    .line 21
    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->pending:Z

    iput-boolean v1, p0, Lcom/ache/replay/TapSequence;->down:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->invalid:Z

    iput p3, p0, Lcom/ache/replay/TapSequence;->x:F

    iput p4, p0, Lcom/ache/replay/TapSequence;->y:F

    iput-wide p5, p0, Lcom/ache/replay/TapSequence;->downAt:J

    return v0

    .line 23
    :cond_3
    iget-boolean p2, p0, Lcom/ache/replay/TapSequence;->down:Z

    if-nez p2, :cond_4

    return v0

    .line 24
    :cond_4
    iget v5, p0, Lcom/ache/replay/TapSequence;->x:F

    iget v6, p0, Lcom/ache/replay/TapSequence;->y:F

    iget v7, p0, Lcom/ache/replay/TapSequence;->slop:F

    move-object v2, p0

    move v3, p3

    move v4, p4

    invoke-direct/range {v2 .. v7}, Lcom/ache/replay/TapSequence;->far(FFFFF)Z

    move-result p2

    if-nez p2, :cond_5

    iget-wide p2, p0, Lcom/ache/replay/TapSequence;->downAt:J

    cmp-long p2, p5, p2

    if-ltz p2, :cond_5

    iget-wide p2, p0, Lcom/ache/replay/TapSequence;->downAt:J

    sub-long p2, p5, p2

    iget-wide v2, p0, Lcom/ache/replay/TapSequence;->holdTimeout:J

    cmp-long p2, p2, v2

    if-lez p2, :cond_6

    :cond_5
    iput-boolean v1, p0, Lcom/ache/replay/TapSequence;->invalid:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->pending:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->second:Z

    .line 25
    :cond_6
    if-eq p1, v1, :cond_7

    return v0

    .line 26
    :cond_7
    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->down:Z

    .line 27
    iget-boolean p1, p0, Lcom/ache/replay/TapSequence;->invalid:Z

    if-eqz p1, :cond_8

    return v0

    .line 28
    :cond_8
    iget-boolean p1, p0, Lcom/ache/replay/TapSequence;->doubleMode:Z

    if-nez p1, :cond_9

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->pending:Z

    return v1

    .line 29
    :cond_9
    iget-boolean p1, p0, Lcom/ache/replay/TapSequence;->second:Z

    if-eqz p1, :cond_a

    iget-wide p1, p0, Lcom/ache/replay/TapSequence;->firstUp:J

    sub-long p1, p5, p1

    iget-wide p3, p0, Lcom/ache/replay/TapSequence;->timeout:J

    cmp-long p1, p1, p3

    if-gtz p1, :cond_a

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->pending:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->second:Z

    return v1

    .line 30
    :cond_a
    iput-boolean v1, p0, Lcom/ache/replay/TapSequence;->pending:Z

    iput-wide p5, p0, Lcom/ache/replay/TapSequence;->firstUp:J

    iget p1, p0, Lcom/ache/replay/TapSequence;->x:F

    iput p1, p0, Lcom/ache/replay/TapSequence;->firstX:F

    iget p1, p0, Lcom/ache/replay/TapSequence;->y:F

    iput p1, p0, Lcom/ache/replay/TapSequence;->firstY:F

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->second:Z

    return v0

    .line 17
    :cond_b
    :goto_1
    invoke-virtual {p0}, Lcom/ache/replay/TapSequence;->reset()V

    return v0
.end method

.method public mode(Z)V
    .locals 0

    .line 13
    invoke-virtual {p0}, Lcom/ache/replay/TapSequence;->reset()V

    iput-boolean p1, p0, Lcom/ache/replay/TapSequence;->doubleMode:Z

    return-void
.end method

.method public reset()V
    .locals 1

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->down:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->invalid:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->pending:Z

    iput-boolean v0, p0, Lcom/ache/replay/TapSequence;->second:Z

    return-void
.end method
