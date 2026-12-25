.class public final Lcom/ache/replay/OverlayToast;
.super Ljava/lang/Object;
.source "OverlayToast.java"


# static fields
.field public static final FAIL:I = -0x6595

.field public static final INFO:I = -0x602f01

.field public static final OK:I = -0x941a58

.field public static final WARN:I = -0x3695

.field private static sDismiss:Ljava/lang/Runnable;

.field private static final sUi:Landroid/os/Handler;

.field private static sView:Landroid/view/View;

.field private static sWm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ache/replay/OverlayToast;->sUi:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static synthetic access$000()Landroid/view/WindowManager;
    .locals 1

    .line 13
    sget-object v0, Lcom/ache/replay/OverlayToast;->sWm:Landroid/view/WindowManager;

    return-object v0
.end method

.method public static hide()V
    .locals 4

    .line 103
    sget-object v0, Lcom/ache/replay/OverlayToast;->sDismiss:Ljava/lang/Runnable;

    .line 104
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 105
    sget-object v2, Lcom/ache/replay/OverlayToast;->sUi:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 106
    sput-object v1, Lcom/ache/replay/OverlayToast;->sDismiss:Ljava/lang/Runnable;

    .line 108
    :cond_0
    sget-object v0, Lcom/ache/replay/OverlayToast;->sView:Landroid/view/View;

    .line 109
    sput-object v1, Lcom/ache/replay/OverlayToast;->sView:Landroid/view/View;

    .line 110
    if-eqz v0, :cond_2

    sget-object v1, Lcom/ache/replay/OverlayToast;->sWm:Landroid/view/WindowManager;

    if-nez v1, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xb4

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/ache/replay/OverlayToast$2;

    invoke-direct {v2, v0}, Lcom/ache/replay/OverlayToast$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 122
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    goto :goto_0

    .line 123
    :catchall_0
    move-exception v1

    .line 125
    :try_start_1
    sget-object v1, Lcom/ache/replay/OverlayToast;->sWm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 127
    goto :goto_0

    .line 126
    :catchall_1
    move-exception v0

    .line 129
    :goto_0
    return-void

    .line 111
    :cond_2
    :goto_1
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V
    .locals 7

    .line 99
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v6}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLandroid/view/View$OnClickListener;)V

    .line 100
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLandroid/view/View$OnClickListener;)V
    .locals 18

    .line 28
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v2, p4

    move-object/from16 v4, p6

    :try_start_0
    invoke-static {}, Lcom/ache/replay/OverlayToast;->hide()V

    .line 29
    const-string v5, "window"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    .line 30
    sput-object v5, Lcom/ache/replay/OverlayToast;->sWm:Landroid/view/WindowManager;

    .line 31
    if-nez v5, :cond_0

    .line 32
    return-void

    .line 34
    :cond_0
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 37
    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 39
    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v6, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 40
    const/high16 v7, 0x59000000

    const v9, 0x33ffffff

    const v10, 0x4479c000    # 999.0f

    invoke-static {v0, v10, v7, v9}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 41
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 42
    const-string v9, "\u25cf"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    const/high16 v9, 0x41100000    # 9.0f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 44
    move/from16 v9, p3

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 46
    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 47
    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    move-object/from16 v12, p1

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    const/4 v12, -0x1

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    const/high16 v12, 0x43660000    # 230.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 55
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    if-eqz v1, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_1

    .line 57
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 63
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 64
    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 65
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 66
    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 67
    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    :cond_1
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v13, -0x2

    const/4 v14, -0x2

    const/16 v15, 0x7f6

    const/16 v16, 0x208

    const/16 v17, -0x3

    move-object v12, v1

    invoke-direct/range {v12 .. v17}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 72
    const/16 v7, 0x31

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 73
    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 74
    if-eqz v4, :cond_2

    .line 75
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 76
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-static {v6, v10}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 79
    :cond_2
    sput-object v5, Lcom/ache/replay/OverlayToast;->sView:Landroid/view/View;

    .line 80
    sget-object v4, Lcom/ache/replay/OverlayToast;->sWm:Landroid/view/WindowManager;

    invoke-interface {v4, v5, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 82
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 83
    invoke-virtual {v5}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0xdc

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 84
    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-lez v0, :cond_3

    .line 85
    new-instance v0, Lcom/ache/replay/OverlayToast$1;

    invoke-direct {v0}, Lcom/ache/replay/OverlayToast$1;-><init>()V

    .line 91
    sput-object v0, Lcom/ache/replay/OverlayToast;->sDismiss:Ljava/lang/Runnable;

    .line 92
    sget-object v1, Lcom/ache/replay/OverlayToast;->sUi:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    :cond_3
    goto :goto_0

    .line 94
    :catchall_0
    move-exception v0

    .line 96
    :goto_0
    return-void
.end method
