.class public final Lcom/ache/replay/WindowGeometry;
.super Ljava/lang/Object;
.source "WindowGeometry.java"


# instance fields
.field public bottom:I

.field public collapsed:Z

.field public expanded:I

.field public height:I

.field public left:I

.field public right:I

.field public side:I

.field public top:I

.field public width:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    return-void
.end method


# virtual methods
.method public bounds(IIIIII)V
    .locals 1

    .line 7
    iput p1, p0, Lcom/ache/replay/WindowGeometry;->left:I

    iput p2, p0, Lcom/ache/replay/WindowGeometry;->top:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->right:I

    add-int/2addr p2, v0

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    .line 8
    iget p1, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget p2, p0, Lcom/ache/replay/WindowGeometry;->left:I

    sub-int/2addr p1, p2

    iget p2, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget p3, p0, Lcom/ache/replay/WindowGeometry;->top:I

    sub-int/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    .line 9
    iget p1, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->width:I

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->height:I

    .line 10
    iget-boolean p1, p0, Lcom/ache/replay/WindowGeometry;->collapsed:Z

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    const/4 p2, 0x2

    if-ge p1, p2, :cond_0

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    invoke-static {p1, p6}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->width:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    invoke-static {p1, p6}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->height:I

    .line 11
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/ache/replay/WindowGeometry;->clamp()V

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-ltz p1, :cond_2

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/WindowGeometry;->dock(I)V

    .line 12
    :cond_2
    return-void
.end method

.method public clamp()V
    .locals 4

    .line 13
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->left:I

    iget v1, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->width:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->top:I

    iget v1, p0, Lcom/ache/replay/WindowGeometry;->y:I

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->height:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->y:I

    return-void
.end method

.method public collapse(I)V
    .locals 2

    .line 17
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-gez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/WindowGeometry;->collapsed:Z

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->width:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->height:I

    :goto_0
    iget p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/WindowGeometry;->dock(I)V

    return-void
.end method

.method public dock(I)V
    .locals 1

    .line 16
    iput p1, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-nez p1, :cond_0

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->left:I

    :goto_0
    iput p1, p0, Lcom/ache/replay/WindowGeometry;->x:I

    goto :goto_2

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->width:I

    sub-int/2addr p1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->top:I

    :goto_1
    iput p1, p0, Lcom/ache/replay/WindowGeometry;->y:I

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    iget p1, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->height:I

    sub-int/2addr p1, v0

    goto :goto_1

    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/ache/replay/WindowGeometry;->clamp()V

    return-void
.end method

.method public expand()V
    .locals 1

    .line 18
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/WindowGeometry;->collapsed:Z

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->width:I

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->expanded:I

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->height:I

    invoke-virtual {p0}, Lcom/ache/replay/WindowGeometry;->clamp()V

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    invoke-virtual {p0, v0}, Lcom/ache/replay/WindowGeometry;->dock(I)V

    :cond_0
    return-void
.end method

.method public move(II)V
    .locals 1

    .line 14
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    iput p1, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iput p2, p0, Lcom/ache/replay/WindowGeometry;->y:I

    invoke-virtual {p0}, Lcom/ache/replay/WindowGeometry;->clamp()V

    return-void
.end method

.method public near(I)I
    .locals 5

    .line 15
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v1, p0, Lcom/ache/replay/WindowGeometry;->left:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->x:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->width:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->y:I

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->top:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v4, p0, Lcom/ache/replay/WindowGeometry;->y:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/ache/replay/WindowGeometry;->height:I

    sub-int/2addr v3, v4

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    aget v3, v0, v2

    aget v4, v0, v1

    if-ge v3, v4, :cond_0

    move v1, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    aget v0, v0, v1

    if-gt v0, p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, -0x1

    :goto_1
    return v1
.end method
