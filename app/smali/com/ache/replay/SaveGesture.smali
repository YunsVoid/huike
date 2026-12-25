.class public final Lcom/ache/replay/SaveGesture;
.super Ljava/lang/Object;
.source "SaveGesture.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field public static final KEY:Ljava/lang/String; = "save_double_tap"


# instance fields
.field private blocked:Z

.field private boundary:Lcom/ache/replay/WindowBoundary;

.field private final boundaryHandler:Landroid/os/Handler;

.field private final boundaryTick:Ljava/lang/Runnable;

.field private downX:F

.field private downY:F

.field private legacyMoved:Z

.field private final original:Landroid/view/View$OnTouchListener;

.field private final prefs:Landroid/content/SharedPreferences;

.field private registered:Z

.field private final sequence:Lcom/ache/replay/TapSequence;

.field private startX:I

.field private startY:I


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/view/View$OnTouchListener;)V
    .locals 9

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/SaveGesture;->boundaryHandler:Landroid/os/Handler;

    .line 23
    new-instance v0, Lcom/ache/replay/SaveGesture$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/SaveGesture$1;-><init>(Lcom/ache/replay/SaveGesture;)V

    iput-object v0, p0, Lcom/ache/replay/SaveGesture;->boundaryTick:Ljava/lang/Runnable;

    .line 25
    iput-object p2, p0, Lcom/ache/replay/SaveGesture;->original:Landroid/view/View$OnTouchListener;

    .line 26
    invoke-static {p1}, Lcom/ache/replay/WindowBoundary;->get(Landroid/view/View;)Lcom/ache/replay/WindowBoundary;

    move-result-object p2

    iput-object p2, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    .line 27
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    .line 28
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    .line 30
    new-instance v0, Lcom/ache/replay/TapSequence;

    const/16 v2, 0xc

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v3, v2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledDoubleTapSlop()I

    move-result p2

    int-to-float v4, p2

    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result p2

    int-to-long v5, p2

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p2

    int-to-long v7, p2

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/ache/replay/TapSequence;-><init>(FFJJ)V

    iput-object v0, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    .line 31
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 32
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/ache/replay/SaveGesture;->onViewAttachedToWindow(Landroid/view/View;)V

    goto :goto_0

    .line 33
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    iget-object p2, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "save_double_tap"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/ache/replay/TapSequence;->mode(Z)V

    .line 34
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/SaveGesture;)Lcom/ache/replay/WindowBoundary;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ache/replay/SaveGesture;)Landroid/os/Handler;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/ache/replay/SaveGesture;->boundaryHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static addControls(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 67
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 68
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance v2, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v0}, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;-><init>(Landroid/widget/Button;Landroid/content/SharedPreferences;)V

    .line 70
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance p1, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, v0, v2}, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/Runnable;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    return-void
.end method

.method public static install(Landroid/view/View;Landroid/view/View$OnTouchListener;)V
    .locals 1

    .line 35
    new-instance v0, Lcom/ache/replay/SaveGesture;

    invoke-direct {v0, p0, p1}, Lcom/ache/replay/SaveGesture;-><init>(Landroid/view/View;Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static isMascot(Landroid/view/View;)Z
    .locals 3

    .line 65
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "mascotGeneration"

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    return v0
.end method

.method static synthetic lambda$addControls$0(Landroid/widget/Button;Landroid/content/SharedPreferences;)V
    .locals 3

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u60ac\u6d6e\u7a97\u624b\u52bf\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "save_double_tap"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u53cc\u51fb"

    goto :goto_0

    :cond_0
    const-string p1, "\u5355\u51fb"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u4fdd\u5b58\u56de\u653e"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$addControls$1(Landroid/content/SharedPreferences;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 74
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string p3, "save_double_tap"

    invoke-interface {p0, p3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 75
    return-void
.end method

.method static synthetic lambda$addControls$2(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 71
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 72
    const-string p0, "\u4fdd\u5b58\u56de\u653e\u624b\u52bf\uff08\u5f85\u5f55\u5236\u5165\u53e3\u540c\u6837\u751f\u6548\uff09"

    invoke-virtual {p3, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p3, "\u5355\u51fb\uff08\u9ed8\u8ba4\uff09"

    const-string v0, "\u53cc\u51fb\uff1a\u7b2c\u4e00\u51fb\u4e0d\u89e6\u53d1"

    filled-new-array {p3, v0}, [Ljava/lang/String;

    move-result-object p3

    .line 73
    const-string v0, "save_double_tap"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2}, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda2;-><init>(Landroid/content/SharedPreferences;Ljava/lang/Runnable;)V

    invoke-virtual {p0, p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 75
    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 71
    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .line 47
    const-string p1, "save_double_tap"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p2, p1}, Lcom/ache/replay/TapSequence;->mode(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    .line 48
    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12

    .line 50
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v7

    .line 51
    const/4 v8, 0x0

    if-nez v7, :cond_0

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {v0}, Lcom/ache/replay/WindowBoundary;->refresh()V

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    iget-object v0, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->x:I

    iput v0, p0, Lcom/ache/replay/SaveGesture;->startX:I

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    iget-object v0, v0, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    iget v0, v0, Lcom/ache/replay/WindowGeometry;->y:I

    iput v0, p0, Lcom/ache/replay/SaveGesture;->startY:I

    iput-boolean v8, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    iput-boolean v8, p0, Lcom/ache/replay/SaveGesture;->legacyMoved:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/SaveGesture;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/SaveGesture;->downY:F

    .line 52
    :cond_0
    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ne v7, v9, :cond_2

    iget-boolean v0, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    if-nez v0, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/ache/replay/SaveGesture;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v2, p0, Lcom/ache/replay/SaveGesture;->downY:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    const/16 v3, 0xc

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    mul-float v3, v0, v0

    mul-float v4, v1, v1

    add-float/2addr v3, v4

    mul-int/2addr v2, v2

    int-to-float v2, v2

    cmpl-float v2, v3, v2

    if-lez v2, :cond_1

    iput-boolean v10, p0, Lcom/ache/replay/SaveGesture;->legacyMoved:Z

    :cond_1
    iget-boolean v2, p0, Lcom/ache/replay/SaveGesture;->legacyMoved:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    iget v3, p0, Lcom/ache/replay/SaveGesture;->startX:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v3, p0, Lcom/ache/replay/SaveGesture;->startY:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Lcom/ache/replay/WindowBoundary;->move(II)V

    .line 53
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v11, 0x3

    if-ne v0, v10, :cond_3

    const/4 v0, 0x5

    if-eq v7, v0, :cond_3

    const/4 v0, 0x6

    if-eq v7, v0, :cond_3

    if-ne v7, v11, :cond_4

    :cond_3
    iput-boolean v10, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    .line 54
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    move v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/ache/replay/TapSequence;->event(IIFFJ)Z

    move-result v0

    .line 55
    iget-boolean v1, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    if-nez v1, :cond_5

    iget-boolean v1, p0, Lcom/ache/replay/SaveGesture;->legacyMoved:Z

    if-nez v1, :cond_5

    if-ne v7, v10, :cond_6

    if-nez v0, :cond_6

    :cond_5
    move v8, v10

    .line 56
    :cond_6
    if-eqz v8, :cond_8

    .line 57
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p2

    invoke-virtual {p2, v11}, Landroid/view/MotionEvent;->setAction(I)V

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->original:Landroid/view/View$OnTouchListener;

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 59
    if-ne v7, v10, :cond_7

    iget-boolean p2, p0, Lcom/ache/replay/SaveGesture;->legacyMoved:Z

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-static {p1}, Lcom/ache/replay/SaveGesture;->isMascot(Landroid/view/View;)Z

    move-result p1

    invoke-virtual {p2, p1}, Lcom/ache/replay/WindowBoundary;->snap(Z)V

    .line 60
    :cond_7
    return v10

    .line 58
    :catchall_0
    move-exception p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    throw p1

    .line 62
    :cond_8
    if-ne v7, v9, :cond_9

    return v10

    .line 63
    :cond_9
    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->original:Landroid/view/View$OnTouchListener;

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 3

    .line 37
    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->boundary:Lcom/ache/replay/WindowBoundary;

    invoke-virtual {p1}, Lcom/ache/replay/WindowBoundary;->refresh()V

    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->boundaryHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundaryTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->boundaryHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundaryTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 38
    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "save_double_tap"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/ache/replay/TapSequence;->mode(Z)V

    iput-boolean v2, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    .line 39
    iget-boolean p1, p0, Lcom/ache/replay/SaveGesture;->registered:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/SaveGesture;->registered:Z

    .line 40
    :cond_0
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 42
    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->boundaryHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ache/replay/SaveGesture;->boundaryTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 43
    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->sequence:Lcom/ache/replay/TapSequence;

    invoke-virtual {p1}, Lcom/ache/replay/TapSequence;->reset()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/SaveGesture;->blocked:Z

    .line 44
    iget-boolean p1, p0, Lcom/ache/replay/SaveGesture;->registered:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/SaveGesture;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/SaveGesture;->registered:Z

    .line 45
    :cond_0
    return-void
.end method
