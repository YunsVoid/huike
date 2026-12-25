.class final Lcom/ache/replay/OverlayPlacement;
.super Ljava/lang/Object;
.source "OverlayPlacement.java"


# static fields
.field static final ABOVE:I = 0x0

.field static final BELOW:I = 0x1

.field static final LEFT:I = 0x2

.field static final RIGHT:I = 0x3


# instance fields
.field final anchor:I

.field final side:I

.field final x:I

.field final y:I


# direct methods
.method private constructor <init>(IIII)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/ache/replay/OverlayPlacement;->x:I

    .line 16
    iput p2, p0, Lcom/ache/replay/OverlayPlacement;->y:I

    .line 17
    iput p3, p0, Lcom/ache/replay/OverlayPlacement;->side:I

    .line 18
    iput p4, p0, Lcom/ache/replay/OverlayPlacement;->anchor:I

    .line 19
    return-void
.end method

.method private static clamp(III)I
    .locals 0

    .line 53
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static find(Lcom/ache/replay/WindowGeometry;IIII)Lcom/ache/replay/OverlayPlacement;
    .locals 10

    .line 22
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v1, p0, Lcom/ache/replay/WindowGeometry;->left:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-gt p1, v0, :cond_a

    iget v0, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->top:I

    sub-int/2addr v0, v2

    if-le p2, v0, :cond_0

    goto/16 :goto_6

    .line 23
    :cond_0
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v2, p0, Lcom/ache/replay/WindowGeometry;->width:I

    const/4 v3, 0x2

    div-int/2addr v2, v3

    add-int/2addr v0, v2

    .line 24
    iget v2, p0, Lcom/ache/replay/WindowGeometry;->y:I

    iget v4, p0, Lcom/ache/replay/WindowGeometry;->height:I

    div-int/2addr v4, v3

    add-int/2addr v2, v4

    .line 25
    div-int/lit8 v4, p1, 0x2

    sub-int v4, v0, v4

    iget v5, p0, Lcom/ache/replay/WindowGeometry;->left:I

    iget v6, p0, Lcom/ache/replay/WindowGeometry;->right:I

    sub-int/2addr v6, p1

    invoke-static {v4, v5, v6}, Lcom/ache/replay/OverlayPlacement;->clamp(III)I

    move-result v4

    .line 26
    div-int/lit8 v5, p2, 0x2

    sub-int v5, v2, v5

    iget v6, p0, Lcom/ache/replay/WindowGeometry;->top:I

    iget v7, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    sub-int/2addr v7, p2

    invoke-static {v5, v6, v7}, Lcom/ache/replay/OverlayPlacement;->clamp(III)I

    move-result v5

    .line 27
    iget v6, p0, Lcom/ache/replay/WindowGeometry;->y:I

    iget v7, p0, Lcom/ache/replay/WindowGeometry;->top:I

    sub-int/2addr v6, v7

    add-int v7, p2, p3

    if-lt v6, v7, :cond_1

    .line 28
    new-instance v6, Lcom/ache/replay/OverlayPlacement;

    iget v8, p0, Lcom/ache/replay/WindowGeometry;->y:I

    sub-int/2addr v8, p3

    sub-int/2addr v8, p2

    const/4 p2, 0x0

    sub-int v9, v0, v4

    invoke-direct {v6, v4, v8, p2, v9}, Lcom/ache/replay/OverlayPlacement;-><init>(IIII)V

    goto :goto_0

    :cond_1
    move-object v6, v1

    .line 29
    :goto_0
    iget p2, p0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v8, p0, Lcom/ache/replay/WindowGeometry;->y:I

    sub-int/2addr p2, v8

    iget v8, p0, Lcom/ache/replay/WindowGeometry;->height:I

    sub-int/2addr p2, v8

    if-lt p2, v7, :cond_2

    .line 30
    new-instance p2, Lcom/ache/replay/OverlayPlacement;

    iget v7, p0, Lcom/ache/replay/WindowGeometry;->y:I

    iget v8, p0, Lcom/ache/replay/WindowGeometry;->height:I

    add-int/2addr v7, v8

    add-int/2addr v7, p3

    const/4 v8, 0x1

    sub-int/2addr v0, v4

    invoke-direct {p2, v4, v7, v8, v0}, Lcom/ache/replay/OverlayPlacement;-><init>(IIII)V

    goto :goto_1

    :cond_2
    move-object p2, v1

    .line 31
    :goto_1
    iget v0, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v4, p0, Lcom/ache/replay/WindowGeometry;->left:I

    sub-int/2addr v0, v4

    add-int v4, p1, p3

    if-lt v0, v4, :cond_3

    .line 32
    new-instance v0, Lcom/ache/replay/OverlayPlacement;

    iget v7, p0, Lcom/ache/replay/WindowGeometry;->x:I

    sub-int/2addr v7, p3

    sub-int/2addr v7, p1

    sub-int p1, v2, v5

    invoke-direct {v0, v7, v5, v3, p1}, Lcom/ache/replay/OverlayPlacement;-><init>(IIII)V

    goto :goto_2

    :cond_3
    move-object v0, v1

    .line 33
    :goto_2
    iget p1, p0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->x:I

    sub-int/2addr p1, v3

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->width:I

    sub-int/2addr p1, v3

    if-lt p1, v4, :cond_4

    .line 34
    new-instance p1, Lcom/ache/replay/OverlayPlacement;

    iget v3, p0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v4, p0, Lcom/ache/replay/WindowGeometry;->width:I

    add-int/2addr v3, v4

    add-int/2addr v3, p3

    const/4 p3, 0x3

    sub-int/2addr v2, v5

    invoke-direct {p1, v3, v5, p3, v2}, Lcom/ache/replay/OverlayPlacement;-><init>(IIII)V

    goto :goto_3

    :cond_4
    move-object p1, v1

    .line 36
    :goto_3
    iget p3, p0, Lcom/ache/replay/WindowGeometry;->side:I

    if-ltz p3, :cond_5

    iget p0, p0, Lcom/ache/replay/WindowGeometry;->side:I

    goto :goto_4

    :cond_5
    invoke-virtual {p0, p4}, Lcom/ache/replay/WindowGeometry;->near(I)I

    move-result p0

    .line 39
    :goto_4
    packed-switch p0, :pswitch_data_0

    .line 44
    goto :goto_5

    .line 43
    :pswitch_0
    move-object v1, v6

    goto :goto_5

    .line 42
    :pswitch_1
    move-object v1, p2

    goto :goto_5

    .line 41
    :pswitch_2
    move-object v1, v0

    goto :goto_5

    .line 40
    :pswitch_3
    move-object v1, p1

    .line 46
    :goto_5
    if-eqz v1, :cond_6

    return-object v1

    .line 47
    :cond_6
    if-eqz v6, :cond_7

    return-object v6

    .line 48
    :cond_7
    if-eqz p2, :cond_8

    return-object p2

    .line 49
    :cond_8
    if-eqz p1, :cond_9

    move-object v0, p1

    :cond_9
    return-object v0

    .line 22
    :cond_a
    :goto_6
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static params(Ljava/lang/String;I)Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 57
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    or-int/lit8 p1, p1, 0x8

    or-int/lit16 v4, p1, 0x100

    const/4 v5, -0x3

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/16 v3, 0x7f6

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 61
    const/16 p1, 0x33

    iput p1, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 62
    invoke-virtual {v6, p0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 63
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x1e

    if-lt p0, p1, :cond_0

    .line 64
    const/4 p0, 0x0

    invoke-virtual {v6, p0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 65
    const/4 p0, 0x3

    iput p0, v6, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 67
    :cond_0
    return-object v6
.end method


# virtual methods
.method apply(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;II)Z
    .locals 3

    .line 71
    nop

    .line 72
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 73
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 74
    iget v0, p1, Landroid/graphics/Rect;->left:I

    .line 75
    iget p1, p1, Landroid/graphics/Rect;->top:I

    goto :goto_0

    .line 72
    :cond_0
    move p1, v2

    move v0, p1

    .line 77
    :goto_0
    iget v1, p0, Lcom/ache/replay/OverlayPlacement;->x:I

    sub-int/2addr v1, v0

    iget v0, p0, Lcom/ache/replay/OverlayPlacement;->y:I

    sub-int/2addr v0, p1

    .line 78
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne p1, v1, :cond_1

    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne p1, v0, :cond_1

    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne p1, p3, :cond_1

    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne p1, p4, :cond_1

    return v2

    .line 79
    :cond_1
    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 80
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 81
    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 82
    iput p4, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 83
    const/4 p1, 0x1

    return p1
.end method
