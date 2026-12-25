.class public final Lcom/ache/replay/SaveBubble;
.super Ljava/lang/Object;
.source "SaveBubble.java"


# instance fields
.field private final owner:Landroid/view/View;

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private size:I

.field private text:Landroid/widget/TextView;

.field private final tick:Ljava/lang/Runnable;

.field private final wm:Landroid/view/WindowManager;

.field private writing:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/ache/replay/SaveBubble$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/SaveBubble$1;-><init>(Lcom/ache/replay/SaveBubble;)V

    iput-object v0, p0, Lcom/ache/replay/SaveBubble;->tick:Ljava/lang/Runnable;

    .line 28
    iput-object p1, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    .line 29
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    .line 30
    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/SaveBubble;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/ache/replay/SaveBubble;->writing:Z

    return p0
.end method

.method static synthetic access$100(Lcom/ache/replay/SaveBubble;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/ache/replay/SaveBubble;->update()V

    return-void
.end method

.method static synthetic access$200(Lcom/ache/replay/SaveBubble;)Landroid/view/View;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    return-object p0
.end method

.method private remove()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 47
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 48
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    .line 50
    iput-object v0, p0, Lcom/ache/replay/SaveBubble;->params:Landroid/view/WindowManager$LayoutParams;

    .line 51
    return-void
.end method

.method static resize(Landroid/widget/TextView;I)V
    .locals 5

    .line 65
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 66
    mul-int/lit8 v1, p1, 0x3

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v3, 0x41000000    # 8.0f

    add-float/2addr v1, v3

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 67
    mul-int/lit8 v3, p1, 0x2

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x40c00000    # 6.0f

    add-float/2addr v3, v4

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 68
    invoke-virtual {p0, v1, v0, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 69
    mul-int/lit8 p1, p1, 0xa

    int-to-float p1, p1

    div-float/2addr p1, v2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    return-void
.end method

.method static sample(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 2

    .line 54
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 55
    const-string v1, "\u4fdd\u5b58\u4e2d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 57
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 58
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 59
    const v1, -0xb6cdb8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    new-instance v1, Lcom/ache/replay/SpeechBubbleDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v1, p0}, Lcom/ache/replay/SpeechBubbleDrawable;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    return-object v0
.end method

.method private update()V
    .locals 9

    .line 73
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 78
    invoke-static {v0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 79
    invoke-direct {p0}, Lcom/ache/replay/SaveBubble;->remove()V

    .line 80
    return-void

    .line 83
    :cond_1
    invoke-static {v0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleSize(Landroid/content/Context;)I

    move-result v1

    .line 84
    iget-object v2, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v3

    .line 85
    :goto_0
    if-eqz v2, :cond_3

    invoke-static {v0}, Lcom/ache/replay/SaveBubble;->sample(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    goto :goto_1

    :cond_3
    iget-object v4, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    .line 86
    :goto_1
    if-nez v2, :cond_4

    iget v5, p0, Lcom/ache/replay/SaveBubble;->size:I

    if-eq v5, v1, :cond_5

    :cond_4
    invoke-static {v4, v1}, Lcom/ache/replay/SaveBubble;->resize(Landroid/widget/TextView;I)V

    .line 87
    :cond_5
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 88
    if-nez v2, :cond_6

    iget v5, p0, Lcom/ache/replay/SaveBubble;->size:I

    if-eq v5, v1, :cond_7

    :cond_6
    invoke-virtual {v4, v3, v3}, Landroid/widget/TextView;->measure(II)V

    .line 89
    :cond_7
    iput v1, p0, Lcom/ache/replay/SaveBubble;->size:I

    .line 90
    invoke-virtual {v4}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v4}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v3

    .line 91
    iget-object v5, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    invoke-static {v5}, Lcom/ache/replay/WindowBoundary;->get(Landroid/view/View;)Lcom/ache/replay/WindowBoundary;

    move-result-object v5

    .line 92
    iget-object v6, v5, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    const/4 v7, 0x2

    invoke-virtual {v5, v7}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v7

    const/16 v8, 0x18

    invoke-virtual {v5, v8}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v5

    invoke-static {v6, v1, v3, v7, v5}, Lcom/ache/replay/OverlayPlacement;->find(Lcom/ache/replay/WindowGeometry;IIII)Lcom/ache/replay/OverlayPlacement;

    move-result-object v5

    .line 93
    if-nez v5, :cond_8

    .line 94
    invoke-direct {p0}, Lcom/ache/replay/SaveBubble;->remove()V

    .line 95
    return-void

    .line 97
    :cond_8
    invoke-virtual {v4}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    check-cast v6, Lcom/ache/replay/SpeechBubbleDrawable;

    .line 98
    iget v7, v5, Lcom/ache/replay/OverlayPlacement;->side:I

    iget v8, v5, Lcom/ache/replay/OverlayPlacement;->anchor:I

    invoke-virtual {v6, v7, v8}, Lcom/ache/replay/SpeechBubbleDrawable;->pointTo(II)V

    .line 99
    if-eqz v2, :cond_9

    .line 100
    const-string v6, "Replay saving bubble"

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lcom/ache/replay/OverlayPlacement;->params(Ljava/lang/String;I)Landroid/view/WindowManager$LayoutParams;

    move-result-object v6

    goto :goto_2

    .line 101
    :cond_9
    iget-object v6, p0, Lcom/ache/replay/SaveBubble;->params:Landroid/view/WindowManager$LayoutParams;

    .line 102
    :goto_2
    if-eqz v2, :cond_a

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1f

    if-lt v7, v8, :cond_a

    .line 103
    const-class v7, Landroid/hardware/input/InputManager;

    invoke-virtual {v0, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 104
    if-eqz v0, :cond_a

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getMaximumObscuringOpacityForTouch()F

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 106
    :cond_a
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    invoke-virtual {v5, v0, v6, v1, v3}, Lcom/ache/replay/OverlayPlacement;->apply(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;II)Z

    move-result v0

    .line 108
    if-eqz v2, :cond_b

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, v4, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    iput-object v4, p0, Lcom/ache/replay/SaveBubble;->text:Landroid/widget/TextView;

    .line 111
    iput-object v6, p0, Lcom/ache/replay/SaveBubble;->params:Landroid/view/WindowManager$LayoutParams;

    goto :goto_4

    .line 115
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_3

    .line 112
    :cond_b
    if-eqz v0, :cond_c

    .line 113
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, v4, v6}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 116
    :goto_3
    invoke-direct {p0}, Lcom/ache/replay/SaveBubble;->remove()V

    goto :goto_5

    .line 117
    :cond_c
    :goto_4
    nop

    .line 118
    :goto_5
    return-void

    .line 74
    :cond_d
    :goto_6
    invoke-virtual {p0}, Lcom/ache/replay/SaveBubble;->stop()V

    .line 75
    return-void
.end method


# virtual methods
.method public start()V
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/ache/replay/SaveBubble;->writing:Z

    if-eqz v0, :cond_0

    return-void

    .line 34
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/SaveBubble;->writing:Z

    .line 35
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->tick:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 36
    return-void
.end method

.method public stop()V
    .locals 2

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/SaveBubble;->writing:Z

    .line 40
    iget-object v0, p0, Lcom/ache/replay/SaveBubble;->owner:Landroid/view/View;

    iget-object v1, p0, Lcom/ache/replay/SaveBubble;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 41
    invoke-direct {p0}, Lcom/ache/replay/SaveBubble;->remove()V

    .line 42
    return-void
.end method
