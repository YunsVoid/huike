.class final Lcom/ache/replay/QuickClipButton;
.super Ljava/lang/Object;
.source "QuickClipButton.java"


# static fields
.field static final EXTRA_SECONDS:Ljava/lang/String; = "com.ache.replay.QUICK_CLIP_SECONDS"


# instance fields
.field private button:Landroid/widget/TextView;

.field private final owner:Landroid/view/View;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    .line 25
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/ache/replay/QuickClipButton;->wm:Landroid/view/WindowManager;

    .line 26
    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/QuickClipButton;)Landroid/view/View;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    return-object p0
.end method

.method static resize(Landroid/widget/TextView;I)V
    .locals 11

    .line 43
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 44
    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    .line 45
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, p1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    const/high16 v1, 0x41000000    # 8.0f

    mul-float v2, p1, v1

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 47
    const/high16 v3, 0x41e80000    # 29.0f

    mul-float/2addr p1, v3

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 48
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 47
    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 49
    const/high16 v3, 0x42400000    # 48.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 50
    sub-int p1, v4, p1

    div-int/lit8 v10, p1, 0x2

    .line 51
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 52
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 53
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 54
    const/16 p1, -0xf07

    invoke-virtual {v6, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 55
    mul-float/2addr v1, v0

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 56
    const/4 p1, 0x1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, -0x67926f

    invoke-virtual {v6, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 57
    new-instance p1, Landroid/graphics/drawable/InsetDrawable;

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v5, p1

    move v8, v10

    invoke-direct/range {v5 .. v10}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    .line 58
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x2b945981

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, p1, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 60
    const/4 p1, 0x0

    invoke-virtual {p0, v2, p1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 61
    return-void
.end method

.method static sample(Landroid/content/Context;I)Landroid/widget/TextView;
    .locals 3

    .line 33
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b58 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u79d2"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 35
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fdd\u5b58\u6700\u8fd1 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 36
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 37
    const p0, -0xb8d6be

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 39
    return-object v0
.end method


# virtual methods
.method close()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;

    .line 130
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;

    .line 132
    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/QuickClipButton;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_0

    .line 133
    :catch_0
    move-exception v0

    .line 136
    :goto_0
    return-void
.end method

.method isOpen()Z
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$show$0$com-ache-replay-QuickClipButton(Landroid/widget/TextView;ILandroid/view/View;)V
    .locals 1

    .line 98
    iget-object p3, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;

    if-eq p3, p1, :cond_0

    return-void

    .line 99
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 100
    iget-object p1, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 102
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-string p3, "com.ache.replay.SAVE"

    invoke-direct {p1, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    .line 103
    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "com.ache.replay.ReplayService"

    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 104
    const-string p3, "com.ache.replay.QUICK_CLIP_SECONDS"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 106
    :try_start_0
    iget-object p2, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    goto :goto_1

    .line 107
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 108
    :goto_0
    iget-object p1, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "无法保存短片，请确认回录仍在运行。"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 110
    :goto_1
    return-void
.end method

.method show()V
    .locals 7

    .line 64
    invoke-virtual {p0}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 65
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ache/replay/ReplayOverlayOptions;->seconds(Landroid/content/Context;)I

    move-result v0

    .line 67
    iget-object v1, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-static {v1}, Lcom/ache/replay/WindowBoundary;->get(Landroid/view/View;)Lcom/ache/replay/WindowBoundary;

    move-result-object v1

    .line 68
    invoke-virtual {v1}, Lcom/ache/replay/WindowBoundary;->refresh()V

    .line 69
    iget-object v2, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/ache/replay/QuickClipButton;->sample(Landroid/content/Context;I)Landroid/widget/TextView;

    move-result-object v2

    .line 70
    iget-object v3, p0, Lcom/ache/replay/QuickClipButton;->owner:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/ache/replay/ReplayOverlayOptions;->buttonSize(Landroid/content/Context;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/ache/replay/QuickClipButton;->resize(Landroid/widget/TextView;I)V

    .line 71
    new-instance v3, Lcom/ache/replay/QuickClipButton$1;

    invoke-direct {v3, p0}, Lcom/ache/replay/QuickClipButton$1;-><init>(Lcom/ache/replay/QuickClipButton;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 97
    new-instance v3, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2, v0}, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/QuickClipButton;Landroid/widget/TextView;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 112
    invoke-virtual {v2, v0, v0}, Landroid/widget/TextView;->measure(II)V

    .line 113
    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v3

    .line 114
    iget-object v4, v1, Lcom/ache/replay/WindowBoundary;->geometry:Lcom/ache/replay/WindowGeometry;

    const/4 v5, 0x4

    invoke-virtual {v1, v5}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v5

    const/16 v6, 0x18

    invoke-virtual {v1, v6}, Lcom/ache/replay/WindowBoundary;->dp(I)I

    move-result v1

    invoke-static {v4, v0, v3, v5, v1}, Lcom/ache/replay/OverlayPlacement;->find(Lcom/ache/replay/WindowGeometry;IIII)Lcom/ache/replay/OverlayPlacement;

    move-result-object v1

    .line 115
    if-nez v1, :cond_1

    return-void

    .line 116
    :cond_1
    const-string v4, "Replay short clip"

    const v5, 0x40020

    invoke-static {v4, v5}, Lcom/ache/replay/OverlayPlacement;->params(Ljava/lang/String;I)Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    .line 118
    iget-object v5, p0, Lcom/ache/replay/QuickClipButton;->wm:Landroid/view/WindowManager;

    invoke-virtual {v1, v5, v4, v0, v3}, Lcom/ache/replay/OverlayPlacement;->apply(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;II)Z

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, v2, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iput-object v2, p0, Lcom/ache/replay/QuickClipButton;->button:Landroid/widget/TextView;
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    goto :goto_1

    .line 122
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    .line 123
    :goto_0
    invoke-virtual {p0}, Lcom/ache/replay/QuickClipButton;->close()V

    .line 125
    :goto_1
    return-void

    .line 65
    :cond_2
    :goto_2
    return-void
.end method
