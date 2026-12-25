.class public Lcom/ache/replay/FloatBallView;
.super Landroid/view/View;
.source "FloatBallView.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field private static final DOCK_DURATION_MS:J = 0xa5L

.field private static final MOTION_EASE:Landroid/view/animation/PathInterpolator;


# instance fields
.field private animator:Lcom/ache/replay/mascot/XilianAnimator;

.field private attached:Z

.field private boundary:Lcom/ache/replay/WindowBoundary;

.field private bubble:Lcom/ache/replay/SaveBubble;

.field private cancelled:Z

.field private collapsed:Z

.field private dockAnimation:Landroid/animation/ValueAnimator;

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private edge:Ljava/lang/String;

.field private edgeSince:J

.field private expandedSize:I

.field private frame:Landroid/graphics/drawable/Drawable;

.field private volatile generation:J

.field private image:Landroid/widget/ImageView;

.field private longPressConsumed:Z

.field private final main:Landroid/os/Handler;

.field private final monitor:Ljava/lang/Runnable;

.field private final positionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressed:Z

.field private quickClip:Lcom/ache/replay/QuickClipButton;

.field private saving:Z

.field private scale:F

.field private final showQuickClip:Ljava/lang/Runnable;

.field private touchAnimation:Landroid/animation/ValueAnimator;

.field private touchScale:F

.field private final usable:Landroid/graphics/Rect;


# direct methods
.method public static synthetic $r8$lambda$wZtfd6vJBEVW4yEptlHk8SN0LYo(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->offerQuickClip()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 26
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/ache/replay/FloatBallView;->MOTION_EASE:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 61
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    .line 34
    new-instance v0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda4;-><init>(Lcom/ache/replay/FloatBallView;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->showQuickClip:Ljava/lang/Runnable;

    .line 38
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/ache/replay/FloatBallView;->scale:F

    .line 39
    iput v0, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    .line 45
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->usable:Landroid/graphics/Rect;

    .line 47
    new-instance v0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda5;-><init>(Lcom/ache/replay/FloatBallView;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->positionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 48
    new-instance v0, Lcom/ache/replay/FloatBallView$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView$1;-><init>(Lcom/ache/replay/FloatBallView;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->monitor:Ljava/lang/Runnable;

    .line 62
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/FloatBallView;->prefs:Landroid/content/SharedPreferences;

    .line 63
    invoke-virtual {p0, v1}, Lcom/ache/replay/FloatBallView;->setWillNotDraw(Z)V

    .line 64
    const-string p1, "\u6614\u6d9f\u60ac\u6d6e\u7a97"

    invoke-virtual {p0, p1}, Lcom/ache/replay/FloatBallView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 65
    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/FloatBallView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    return p0
.end method

.method static synthetic access$100(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->updatePosition()V

    return-void
.end method

.method static synthetic access$1000(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->collapse()V

    return-void
.end method

.method static synthetic access$1100(Lcom/ache/replay/FloatBallView;)Landroid/os/Handler;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/ache/replay/FloatBallView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/ache/replay/FloatBallView;->frame:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/ache/replay/FloatBallView;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/ache/replay/FloatBallView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$200(Lcom/ache/replay/FloatBallView;)Lcom/ache/replay/mascot/XilianAnimator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ache/replay/FloatBallView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    return p0
.end method

.method static synthetic access$400(Lcom/ache/replay/FloatBallView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    return p0
.end method

.method static synthetic access$500(Lcom/ache/replay/FloatBallView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    return p0
.end method

.method static synthetic access$600(Lcom/ache/replay/FloatBallView;)Lcom/ache/replay/QuickClipButton;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    return-object p0
.end method

.method static synthetic access$700(Lcom/ache/replay/FloatBallView;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/ache/replay/FloatBallView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    return p0
.end method

.method static synthetic access$900(Lcom/ache/replay/FloatBallView;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    return-wide v0
.end method

.method private animateDockAfterDrag()V
    .locals 8

    .line 193
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 197
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    .line 198
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    iget-object v0, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    .line 199
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    const/16 v2, 0x18

    invoke-virtual {v1, v2}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowGeometry;->near(I)I

    move-result v1

    .line 200
    if-gez v1, :cond_1

    return-void

    .line 201
    :cond_1
    iget v4, v0, Lcom/ache/replay/WindowGeometry;->x:I

    iget v6, v0, Lcom/ache/replay/WindowGeometry;->y:I

    .line 202
    if-nez v1, :cond_2

    iget v2, v0, Lcom/ache/replay/WindowGeometry;->left:I

    :goto_0
    move v5, v2

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    iget v2, v0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v3, v0, Lcom/ache/replay/WindowGeometry;->width:I

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_3
    move v5, v4

    .line 203
    :goto_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->top:I

    move v7, v0

    goto :goto_2

    :cond_4
    const/4 v3, 0x3

    if-ne v1, v3, :cond_5

    iget v1, v0, Lcom/ache/replay/WindowGeometry;->bottom:I

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->height:I

    sub-int/2addr v1, v0

    move v7, v1

    goto :goto_2

    :cond_5
    move v7, v6

    .line 204
    :goto_2
    if-ne v4, v5, :cond_6

    if-ne v6, v7, :cond_6

    .line 205
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->snapNearEdge()V

    .line 206
    return-void

    .line 208
    :cond_6
    new-array v0, v2, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    .line 209
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xa5

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 210
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    sget-object v1, Lcom/ache/replay/FloatBallView;->MOTION_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 211
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda6;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda6;-><init>(Lcom/ache/replay/FloatBallView;IIII)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 216
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/ache/replay/FloatBallView$3;

    invoke-direct {v1, p0}, Lcom/ache/replay/FloatBallView$3;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 223
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 224
    return-void

    .line 194
    :cond_7
    :goto_3
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->snapNearEdge()V

    .line 195
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private animatePress(Z)V
    .locals 4

    .line 151
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 152
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    const v1, 0x3f747ae1    # 0.955f

    goto :goto_0

    :cond_1
    move v1, v0

    .line 153
    :goto_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 154
    iput v0, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    .line 155
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->invalidate()V

    .line 156
    return-void

    .line 158
    :cond_2
    iget v0, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    return-void

    .line 159
    :cond_3
    iget v0, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    .line 160
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_4

    const-wide/16 v1, 0x55

    goto :goto_1

    :cond_4
    const-wide/16 v1, 0x87

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 161
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/ache/replay/FloatBallView;->MOTION_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 162
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 166
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 167
    return-void
.end method

.method private applySettings()V
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-nez v0, :cond_0

    return-void

    .line 132
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->stopDockAnimation()V

    .line 133
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->expand()V

    .line 134
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ball_size_dp"

    const/16 v2, 0x48

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xa0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x20

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/ache/replay/FloatBallView;->dp(F)I

    move-result v0

    iput v0, p0, Lcom/ache/replay/FloatBallView;->expandedSize:I

    .line 135
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 136
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    iget v1, p0, Lcom/ache/replay/FloatBallView;->expandedSize:I

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowBoundary;->size(I)V

    .line 137
    :cond_1
    return-void
.end method

.method private collapse()V
    .locals 2

    .line 234
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 235
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowBoundary;->snap(Z)V

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->collapse()V

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    iget-object v0, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->expanded:I

    iput v0, p0, Lcom/ache/replay/FloatBallView;->expandedSize:I

    .line 237
    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    .line 238
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->setDock(Ljava/lang/String;)V

    .line 239
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->invalidate()V

    .line 240
    return-void

    .line 235
    :cond_1
    :goto_0
    return-void
.end method

.method private dismissQuickClip()V
    .locals 2

    .line 321
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->showQuickClip:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 322
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    invoke-virtual {v0}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 323
    :cond_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 126
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private expand()V
    .locals 2

    .line 242
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    if-nez v0, :cond_0

    return-void

    .line 243
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 244
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    .line 245
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->expand()V

    .line 246
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->setDock(Ljava/lang/String;)V

    .line 247
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    .line 248
    return-void
.end method

.method private offerQuickClip()V
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->longPressConsumed:Z

    .line 317
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    invoke-virtual {v0}, Lcom/ache/replay/QuickClipButton;->show()V

    .line 318
    return-void

    .line 315
    :cond_1
    :goto_0
    return-void
.end method

.method private stayedWithinTouchSlop(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 326
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/ache/replay/FloatBallView;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/ache/replay/FloatBallView;->downY:F

    sub-float/2addr p1, v1

    .line 327
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    const/16 v2, 0xc

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 328
    mul-float/2addr v0, v0

    mul-float/2addr p1, p1

    add-float/2addr v0, p1

    mul-int/2addr v1, v1

    int-to-float p1, v1

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private stopDockAnimation()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    .line 229
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->dockAnimation:Landroid/animation/ValueAnimator;

    .line 230
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 231
    return-void
.end method

.method private updateOpacity(Z)V
    .locals 5

    .line 139
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 140
    :goto_1
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_2

    const-string v2, "ball_active"

    goto :goto_2

    :cond_2
    const-string v2, "ball_idle"

    :goto_2
    const/16 v3, 0x64

    if-eqz v0, :cond_3

    move v4, v3

    goto :goto_3

    :cond_3
    const/16 v4, 0x50

    :goto_3
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 141
    const/16 v2, 0xa

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    .line 142
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 143
    if-eqz p1, :cond_6

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_5

    .line 145
    :cond_4
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getAlpha()F

    move-result p1

    cmpl-float p1, p1, v1

    if-eqz p1, :cond_7

    .line 146
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz v0, :cond_5

    const-wide/16 v0, 0x5f

    goto :goto_4

    :cond_5
    const-wide/16 v0, 0xb4

    :goto_4
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lcom/ache/replay/FloatBallView;->MOTION_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_6

    .line 144
    :cond_6
    :goto_5
    invoke-virtual {p0, v1}, Lcom/ache/replay/FloatBallView;->setAlpha(F)V

    .line 148
    :cond_7
    :goto_6
    return-void
.end method

.method private updatePosition()V
    .locals 6

    .line 178
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    iget-object v0, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    .line 180
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->usable:Landroid/graphics/Rect;

    iget v2, v0, Lcom/ache/replay/WindowGeometry;->left:I

    iget v3, v0, Lcom/ache/replay/WindowGeometry;->top:I

    iget v4, v0, Lcom/ache/replay/WindowGeometry;->right:I

    iget v5, v0, Lcom/ache/replay/WindowGeometry;->bottom:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 181
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    iget v2, v0, Lcom/ache/replay/WindowGeometry;->x:I

    int-to-float v2, v2

    iget v3, v0, Lcom/ache/replay/WindowGeometry;->width:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, v0, Lcom/ache/replay/WindowGeometry;->y:I

    int-to-float v3, v3

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->height:I

    int-to-float v0, v0

    div-float/2addr v0, v4

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->usable:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    iget-object v4, p0, Lcom/ache/replay/FloatBallView;->usable:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/ache/replay/mascot/XilianAnimator;->setPosition(FFFF)V

    .line 182
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 183
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->edge()Ljava/lang/String;

    move-result-object v0

    .line 184
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    .line 185
    :cond_2
    return-void

    .line 182
    :cond_3
    :goto_0
    return-void

    .line 178
    :cond_4
    :goto_1
    return-void
.end method

.method private window()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 128
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public ballScale()F
    .locals 1

    .line 364
    iget v0, p0, Lcom/ache/replay/FloatBallView;->scale:F

    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 250
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 251
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 252
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 253
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 254
    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->longPressConsumed:Z

    .line 255
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->stopDockAnimation()V

    .line 256
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->expand()V

    .line 257
    iput-boolean v2, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    .line 258
    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    .line 259
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iput v3, p0, Lcom/ache/replay/FloatBallView;->downX:F

    .line 260
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iput v3, p0, Lcom/ache/replay/FloatBallView;->downY:F

    .line 261
    iget-object v3, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {v3}, Lcom/ache/replay/mascot/XilianAnimator;->touchDown()V

    .line 262
    invoke-direct {p0, v2}, Lcom/ache/replay/FloatBallView;->animatePress(Z)V

    .line 263
    invoke-direct {p0, v2}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    .line 264
    iget-object v3, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    if-eqz v3, :cond_3

    iget-boolean v3, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-nez v3, :cond_3

    .line 265
    iget-object v3, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    iget-object v4, p0, Lcom/ache/replay/FloatBallView;->showQuickClip:Ljava/lang/Runnable;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v5

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 267
    :cond_1
    const/4 v3, 0x5

    if-ne v0, v3, :cond_2

    .line 268
    iput-boolean v2, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    .line 269
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 270
    invoke-direct {p0, v1}, Lcom/ache/replay/FloatBallView;->animatePress(Z)V

    goto :goto_0

    .line 271
    :cond_2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-boolean v3, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    if-eqz v3, :cond_3

    iget-boolean v3, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    if-nez v3, :cond_3

    iget-boolean v3, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    if-nez v3, :cond_3

    .line 272
    invoke-direct {p0, p1}, Lcom/ache/replay/FloatBallView;->stayedWithinTouchSlop(Landroid/view/MotionEvent;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 273
    iput-boolean v2, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    .line 274
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 275
    invoke-direct {p0, v1}, Lcom/ache/replay/FloatBallView;->animatePress(Z)V

    .line 276
    iget-object v3, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {v3}, Lcom/ache/replay/mascot/XilianAnimator;->dragStart()V

    .line 280
    :cond_3
    :goto_0
    const/4 v3, 0x3

    if-ne v0, v3, :cond_4

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 281
    :cond_4
    if-ne v0, v2, :cond_5

    iget-object v4, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/ache/replay/FloatBallView;->showQuickClip:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 283
    :cond_5
    iget-object v4, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    if-eqz v4, :cond_6

    .line 284
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v6

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-ltz v4, :cond_6

    move v4, v2

    goto :goto_1

    :cond_6
    move v4, v1

    .line 286
    :goto_1
    if-ne v0, v2, :cond_8

    iget-boolean v5, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    if-nez v5, :cond_7

    iget-boolean v5, p0, Lcom/ache/replay/FloatBallView;->longPressConsumed:Z

    if-nez v5, :cond_7

    if-eqz v4, :cond_8

    .line 287
    :cond_7
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 288
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 290
    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 292
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 293
    nop

    .line 294
    goto :goto_2

    .line 292
    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 293
    throw v0

    .line 295
    :cond_8
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    .line 297
    :goto_2
    if-eq v0, v2, :cond_9

    if-ne v0, v3, :cond_c

    .line 298
    :cond_9
    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    .line 299
    iget-boolean p1, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    if-eqz p1, :cond_b

    .line 300
    iput-boolean v1, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    .line 301
    iget-boolean p1, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    if-nez p1, :cond_a

    if-ne v0, v2, :cond_a

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->animateDockAfterDrag()V

    .line 302
    :cond_a
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->updatePosition()V

    .line 303
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {p1}, Lcom/ache/replay/mascot/XilianAnimator;->dragEnd()V

    goto :goto_3

    .line 305
    :cond_b
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {p1}, Lcom/ache/replay/mascot/XilianAnimator;->touchUp()V

    .line 307
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    .line 308
    invoke-direct {p0, v1}, Lcom/ache/replay/FloatBallView;->animatePress(Z)V

    .line 309
    invoke-direct {p0, v2}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    .line 311
    :cond_c
    return v4
.end method

.method synthetic lambda$animateDockAfterDrag$3$com-ache-replay-FloatBallView(IIIILandroid/animation/ValueAnimator;)V
    .locals 2

    .line 212
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Float;

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p5

    .line 213
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    int-to-float v1, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float/2addr p1, p5

    add-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p2, p3

    sub-int/2addr p4, p3

    int-to-float p3, p4

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    .line 214
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 213
    invoke-virtual {v0, p1, p2}, Lcom/ache/replay/WindowBoundary;->move(II)V

    .line 215
    return-void
.end method

.method synthetic lambda$animatePress$2$com-ache-replay-FloatBallView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 163
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    .line 164
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->invalidate()V

    .line 165
    return-void
.end method

.method synthetic lambda$mascotSaveFinished$1$com-ache-replay-FloatBallView()V
    .locals 2

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    return-void
.end method

.method synthetic lambda$new$0$com-ache-replay-FloatBallView()Z
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->updatePosition()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$onConfigurationChanged$5$com-ache-replay-FloatBallView()V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->updatePosition()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    return-void
.end method

.method synthetic lambda$performClick$4$com-ache-replay-FloatBallView()V
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {v0}, Lcom/ache/replay/mascot/XilianAnimator;->previewAction()V

    .line 337
    :cond_0
    return-void
.end method

.method public mascotGeneration()J
    .locals 2

    .line 108
    iget-wide v0, p0, Lcom/ache/replay/FloatBallView;->generation:J

    return-wide v0
.end method

.method public mascotSaveFinished(JZ)V
    .locals 2

    .line 122
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lcom/ache/replay/FloatBallView;->generation:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    invoke-virtual {p1}, Lcom/ache/replay/SaveBubble;->stop()V

    .line 124
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    new-instance p2, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {p1, p3, p2}, Lcom/ache/replay/mascot/XilianAnimator;->saveFinished(ZLjava/lang/Runnable;)V

    .line 125
    return-void

    .line 122
    :cond_2
    :goto_0
    return-void
.end method

.method public mascotSaveStarted(J)V
    .locals 2

    .line 110
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/ache/replay/FloatBallView;->generation:J

    cmp-long p1, v0, p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->stopDockAnimation()V

    .line 112
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    .line 113
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 114
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->expand()V

    .line 115
    invoke-direct {p0, p1}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    .line 116
    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {p1}, Lcom/ache/replay/mascot/XilianAnimator;->saveStarted()V

    .line 117
    return-void

    .line 110
    :cond_1
    :goto_0
    return-void
.end method

.method public mascotWriteStarted(J)V
    .locals 2

    .line 119
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/ache/replay/FloatBallView;->generation:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    invoke-virtual {p1}, Lcom/ache/replay/SaveBubble;->start()V

    .line 120
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 5

    .line 67
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 68
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    iget-wide v1, p0, Lcom/ache/replay/FloatBallView;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/ache/replay/FloatBallView;->generation:J

    .line 69
    invoke-static {p0}, Lcom/ache/replay/WindowBoundary;->get(Landroid/view/View;)Lcom/ache/replay/WindowBoundary;

    move-result-object v1

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    .line 70
    new-instance v1, Lcom/ache/replay/FloatBallView$2;

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/ache/replay/FloatBallView$2;-><init>(Lcom/ache/replay/FloatBallView;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->image:Landroid/widget/ImageView;

    .line 73
    new-instance v1, Lcom/ache/replay/mascot/XilianAnimator;

    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->image:Landroid/widget/ImageView;

    invoke-direct {v1, v2}, Lcom/ache/replay/mascot/XilianAnimator;-><init>(Landroid/widget/ImageView;)V

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    .line 74
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 75
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->positionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 76
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_0

    .line 77
    invoke-virtual {p0, v0}, Lcom/ache/replay/FloatBallView;->setClickable(Z)V

    .line 78
    const-string v0, "\u6614\u6d9f\u60ac\u6d6e\u7a97\uff0c\u70b9\u51fb\u9884\u89c8\u52a8\u4f5c"

    invoke-virtual {p0, v0}, Lcom/ache/replay/FloatBallView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.ache.replay.ReplayService"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 80
    new-instance v0, Lcom/ache/replay/SaveBubble;

    invoke-direct {v0, p0}, Lcom/ache/replay/SaveBubble;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    .line 81
    new-instance v0, Lcom/ache/replay/QuickClipButton;

    invoke-direct {v0, p0}, Lcom/ache/replay/QuickClipButton;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    .line 82
    invoke-static {p0}, Lcom/ache/replay/MascotSaveBridge;->register(Lcom/ache/replay/FloatBallView;)V

    .line 84
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->applySettings()V

    .line 85
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    .line 86
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->monitor:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 341
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 342
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 343
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->stopDockAnimation()V

    .line 344
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->expand()V

    .line 345
    new-instance p1, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {p0, p1}, Lcom/ache/replay/FloatBallView;->post(Ljava/lang/Runnable;)Z

    .line 346
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 5

    .line 89
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->attached:Z

    iget-wide v1, p0, Lcom/ache/replay/FloatBallView;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/ache/replay/FloatBallView;->generation:J

    .line 90
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->stopDockAnimation()V

    .line 91
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 92
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 93
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->touchAnimation:Landroid/animation/ValueAnimator;

    .line 94
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    .line 95
    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->dragging:Z

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->pressed:Z

    .line 96
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    invoke-virtual {v2}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 97
    :cond_1
    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->quickClip:Lcom/ache/replay/QuickClipButton;

    .line 98
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    invoke-virtual {v2}, Lcom/ache/replay/SaveBubble;->stop()V

    .line 99
    :cond_2
    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->bubble:Lcom/ache/replay/SaveBubble;

    .line 100
    invoke-static {p0}, Lcom/ache/replay/MascotSaveBridge;->unregister(Lcom/ache/replay/FloatBallView;)V

    .line 101
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 102
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    iget-object v3, p0, Lcom/ache/replay/FloatBallView;->positionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 103
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 104
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    invoke-virtual {v2}, Lcom/ache/replay/mascot/XilianAnimator;->close()V

    .line 105
    :cond_3
    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->image:Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/ache/replay/FloatBallView;->frame:Landroid/graphics/drawable/Drawable;

    iput-boolean v0, p0, Lcom/ache/replay/FloatBallView;->saving:Z

    .line 106
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 107
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 348
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 349
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->frame:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    return-void

    .line 350
    :cond_0
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/ache/replay/FloatBallView;->expandedSize:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 351
    :goto_0
    nop

    .line 352
    iget-boolean v1, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 353
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    const-string v3, "left"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    const-string v3, "right"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 354
    :cond_2
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getHeight()I

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/ache/replay/PeekLayout;->offset(Ljava/lang/String;II)I

    move-result v1

    move v3, v1

    move v1, v2

    goto :goto_2

    .line 353
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->edge:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getWidth()I

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/ache/replay/PeekLayout;->offset(Ljava/lang/String;II)I

    move-result v1

    move v3, v2

    goto :goto_2

    .line 356
    :cond_4
    move v1, v2

    move v3, v1

    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getHeight()I

    move-result v5

    invoke-virtual {p1, v2, v2, v4, v5}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 357
    iget-boolean v2, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    if-nez v2, :cond_5

    iget v2, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-eqz v2, :cond_5

    .line 358
    iget v2, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    iget v4, p0, Lcom/ache/replay/FloatBallView;->touchScale:F

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/ache/replay/FloatBallView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    invoke-virtual {p1, v2, v4, v5, v7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 360
    :cond_5
    iget-object v2, p0, Lcom/ache/replay/FloatBallView;->frame:Landroid/graphics/drawable/Drawable;

    add-int v4, v1, v0

    add-int/2addr v0, v3

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->frame:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 361
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 170
    const-string p1, "ball_size_dp"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 171
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 172
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->applySettings()V

    .line 174
    :cond_0
    const-string p1, "quick_clip_button_size"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "quick_clip_seconds"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->dismissQuickClip()V

    .line 175
    :cond_2
    const-string p1, "ball_active"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "ball_idle"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/ache/replay/FloatBallView;->updateOpacity(Z)V

    .line 176
    :cond_4
    return-void
.end method

.method public performClick()Z
    .locals 2

    .line 332
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    .line 333
    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->window()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/ache/replay/FloatBallView;->animator:Lcom/ache/replay/mascot/XilianAnimator;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/ache/replay/FloatBallView;->cancelled:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 335
    :cond_0
    new-instance v0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/FloatBallView;->post(Ljava/lang/Runnable;)Z

    .line 338
    const/4 v0, 0x1

    return v0

    .line 333
    :cond_1
    :goto_0
    return v0
.end method

.method public setAlert(Z)V
    .locals 0

    .line 367
    return-void
.end method

.method public setBallScale(F)V
    .locals 0

    .line 363
    iput p1, p0, Lcom/ache/replay/FloatBallView;->scale:F

    return-void
.end method

.method public setDragging(Z)V
    .locals 0

    .line 366
    return-void
.end method

.method public setSquash(FF)V
    .locals 0

    .line 365
    return-void
.end method

.method public snapNearEdge()V
    .locals 2

    .line 188
    iget-boolean v0, p0, Lcom/ache/replay/FloatBallView;->collapsed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    if-nez v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView;->boundary:Lcom/ache/replay/WindowBoundary;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ache/replay/WindowBoundary;->snap(Z)V

    invoke-direct {p0}, Lcom/ache/replay/FloatBallView;->updatePosition()V

    .line 190
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/FloatBallView;->edgeSince:J

    .line 191
    return-void

    .line 188
    :cond_1
    :goto_0
    return-void
.end method
