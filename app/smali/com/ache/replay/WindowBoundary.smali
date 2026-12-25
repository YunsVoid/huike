.class public final Lcom/ache/replay/WindowBoundary;
.super Ljava/lang/Object;
.source "WindowBoundary.java"


# static fields
.field private static final ALL:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/ache/replay/WindowBoundary;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final geometry:Lcom/ache/replay/WindowGeometry;

.field private initialized:Z

.field private originX:I

.field private originY:I

.field private final reference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private sentFlags:I

.field private sentGravity:I

.field private sentH:I

.field private sentW:I

.field private sentX:I

.field private sentY:I

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/ache/replay/WindowBoundary;->ALL:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Lcom/ache/replay/WindowGeometry;

    invoke-direct {v0}, Lcom/ache/replay/WindowGeometry;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    .line 17
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/ache/replay/WindowBoundary;->sentX:I

    .line 18
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ache/replay/WindowBoundary;->reference:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private apply()V
    .locals 6

    .line 47
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->reference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 48
    iget-object v2, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v2, v2, Lcom/ache/replay/WindowGeometry;->x:I

    iget v3, p0, Lcom/ache/replay/WindowBoundary;->originX:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v3, v3, Lcom/ache/replay/WindowGeometry;->y:I

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->originY:I

    sub-int/2addr v3, v4

    .line 49
    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentX:I

    if-ne v4, v2, :cond_1

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentY:I

    if-ne v4, v3, :cond_1

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentW:I

    iget-object v5, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v5, v5, Lcom/ache/replay/WindowGeometry;->width:I

    if-ne v4, v5, :cond_1

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentH:I

    iget-object v5, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v5, v5, Lcom/ache/replay/WindowGeometry;->height:I

    if-ne v4, v5, :cond_1

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentGravity:I

    iget v5, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-ne v4, v5, :cond_1

    iget v4, p0, Lcom/ache/replay/WindowBoundary;->sentFlags:I

    iget v5, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-ne v4, v5, :cond_1

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v4, v2, :cond_1

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne v4, v3, :cond_1

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v5, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v5, v5, Lcom/ache/replay/WindowGeometry;->width:I

    if-ne v4, v5, :cond_1

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v5, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v5, v5, Lcom/ache/replay/WindowGeometry;->height:I

    if-ne v4, v5, :cond_1

    return-void

    .line 50
    :cond_1
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v4, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v4, v4, Lcom/ache/replay/WindowGeometry;->width:I

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v4, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v4, v4, Lcom/ache/replay/WindowGeometry;->height:I

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 51
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "window"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput v2, p0, Lcom/ache/replay/WindowBoundary;->sentX:I

    iput v3, p0, Lcom/ache/replay/WindowBoundary;->sentY:I

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p0, Lcom/ache/replay/WindowBoundary;->sentW:I

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v0, p0, Lcom/ache/replay/WindowBoundary;->sentH:I

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v0, p0, Lcom/ache/replay/WindowBoundary;->sentGravity:I

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iput v0, p0, Lcom/ache/replay/WindowBoundary;->sentFlags:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 52
    :goto_0
    return-void

    .line 47
    :cond_2
    :goto_1
    return-void
.end method

.method public static get(Landroid/view/View;)Lcom/ache/replay/WindowBoundary;
    .locals 2

    .line 19
    sget-object v0, Lcom/ache/replay/WindowBoundary;->ALL:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/WindowBoundary;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ache/replay/WindowBoundary;

    invoke-direct {v0, p0}, Lcom/ache/replay/WindowBoundary;-><init>(Landroid/view/View;)V

    sget-object v1, Lcom/ache/replay/WindowBoundary;->ALL:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public collapse()V
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget-object v1, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v1, v1, Lcom/ache/replay/WindowGeometry;->expanded:I

    const/16 v2, 0x18

    invoke-virtual {p0, v2}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Lcom/ache/replay/PeekLayout;->strip(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowGeometry;->collapse(I)V

    invoke-direct {p0}, Lcom/ache/replay/WindowBoundary;->apply()V

    return-void
.end method

.method public dp(I)I
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->reference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_0
    return p1
.end method

.method public edge()Ljava/lang/String;
    .locals 5

    .line 57
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->side:I

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->side:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowGeometry;->near(I)I

    move-result v0

    :goto_0
    if-gez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const-string v1, "top"

    const-string v2, "bottom"

    const-string v3, "left"

    const-string v4, "right"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aget-object v0, v1, v0

    :goto_1
    return-object v0
.end method

.method public expand()V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    invoke-virtual {v0}, Lcom/ache/replay/WindowGeometry;->expand()V

    invoke-virtual {p0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    return-void
.end method

.method public move(II)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    invoke-virtual {v0, p1, p2}, Lcom/ache/replay/WindowGeometry;->move(II)V

    invoke-direct {p0}, Lcom/ache/replay/WindowBoundary;->apply()V

    return-void
.end method

.method public refresh()V
    .locals 20

    .line 23
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ache/replay/WindowBoundary;->reference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/WindowManager$LayoutParams;

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 24
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "window"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 25
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 26
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 27
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    const/16 v7, 0x1e

    const/4 v8, 0x0

    if-lt v5, v7, :cond_1

    .line 28
    invoke-interface {v2}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 29
    invoke-virtual {v2}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v5

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v9

    or-int/2addr v5, v9

    invoke-virtual {v2, v5}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v2

    .line 30
    iget v5, v2, Landroid/graphics/Insets;->left:I

    iget v9, v2, Landroid/graphics/Insets;->top:I

    iget v10, v2, Landroid/graphics/Insets;->right:I

    iget v2, v2, Landroid/graphics/Insets;->bottom:I

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    new-instance v5, Landroid/util/DisplayMetrics;

    invoke-direct {v5}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v2, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v4, v8, v8, v2, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 33
    invoke-virtual {v1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v9

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v10

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v11

    .line 34
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v6, :cond_2

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v12

    if-eqz v12, :cond_2

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v12

    invoke-static {v5, v12}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v12

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v12

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    .line 36
    :cond_2
    move v2, v11

    goto :goto_0

    .line 33
    :cond_3
    move v2, v8

    move v5, v2

    move v9, v5

    move v10, v9

    .line 36
    :goto_0
    iget v11, v4, Landroid/graphics/Rect;->left:I

    iput v11, v0, Lcom/ache/replay/WindowBoundary;->originX:I

    iget v11, v4, Landroid/graphics/Rect;->top:I

    iput v11, v0, Lcom/ache/replay/WindowBoundary;->originY:I

    .line 37
    iget-boolean v11, v0, Lcom/ache/replay/WindowBoundary;->initialized:Z

    const/4 v12, 0x1

    if-nez v11, :cond_5

    const/4 v11, 0x2

    new-array v11, v11, [I

    invoke-virtual {v1, v11}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v1, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    aget v13, v11, v8

    iput v13, v1, Lcom/ache/replay/WindowGeometry;->x:I

    iget-object v1, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    aget v11, v11, v12

    iput v11, v1, Lcom/ache/replay/WindowGeometry;->y:I

    iget v1, v0, Lcom/ache/replay/WindowBoundary;->size:I

    if-nez v1, :cond_4

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/ache/replay/WindowBoundary;->size:I

    :cond_4
    iput-boolean v12, v0, Lcom/ache/replay/WindowBoundary;->initialized:Z

    goto :goto_1

    .line 38
    :cond_5
    iget-object v1, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget-boolean v1, v1, Lcom/ache/replay/WindowGeometry;->collapsed:Z

    if-nez v1, :cond_6

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    if-lez v1, :cond_6

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v11, v0, Lcom/ache/replay/WindowBoundary;->sentW:I

    if-eq v1, v11, :cond_6

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v11, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v11, v11, Lcom/ache/replay/WindowGeometry;->width:I

    if-eq v1, v11, :cond_6

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v1, v0, Lcom/ache/replay/WindowBoundary;->size:I

    .line 39
    :cond_6
    :goto_1
    iget-object v13, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v1, v4, Landroid/graphics/Rect;->left:I

    add-int v14, v1, v5

    iget v1, v4, Landroid/graphics/Rect;->top:I

    add-int v15, v1, v9

    iget v1, v4, Landroid/graphics/Rect;->right:I

    sub-int v16, v1, v10

    iget v1, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v17, v1, v2

    iget v1, v0, Lcom/ache/replay/WindowBoundary;->size:I

    iget v2, v0, Lcom/ache/replay/WindowBoundary;->size:I

    const/16 v4, 0x18

    invoke-virtual {v0, v4}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v4

    invoke-static {v2, v4}, Lcom/ache/replay/PeekLayout;->strip(II)I

    move-result v19

    move/from16 v18, v1

    invoke-virtual/range {v13 .. v19}, Lcom/ache/replay/WindowGeometry;->bounds(IIIIII)V

    .line 41
    const/16 v1, 0x33

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v1, v1, 0x100

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 42
    iget v1, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, -0x201

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 43
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v7, :cond_7

    invoke-virtual {v3, v8}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/4 v1, 0x3

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    goto :goto_2

    .line 44
    :cond_7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v6, :cond_8

    iput v12, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 45
    :cond_8
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/WindowBoundary;->apply()V

    .line 46
    return-void

    .line 23
    :cond_9
    :goto_3
    return-void
.end method

.method public size(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/ache/replay/WindowBoundary;->size:I

    invoke-virtual {p0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    return-void
.end method

.method public snap(Z)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    invoke-virtual {p0, p1}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x7fffffff

    :goto_0
    invoke-virtual {v0, p1}, Lcom/ache/replay/WindowGeometry;->near(I)I

    move-result p1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    invoke-virtual {v0, p1}, Lcom/ache/replay/WindowGeometry;->dock(I)V

    :cond_1
    invoke-direct {p0}, Lcom/ache/replay/WindowBoundary;->apply()V

    return-void
.end method
