.class public final Lcom/ache/replay/UnifiedBallSettings;
.super Ljava/lang/Object;
.source "UnifiedBallSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 4

    .line 11
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 12
    const-string v2, "save_double_tap"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u53cc\u51fb"

    goto :goto_0

    :cond_0
    const-string v1, "\u5355\u51fb"

    :goto_0
    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    const-string v3, "\u4fdd\u5b58\u56de\u653e\u624b\u52bf"

    invoke-static {p0, v3, v1, v2}, Lcom/ache/replay/UnifiedBallSettings;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 13
    if-eqz p2, :cond_1

    invoke-static {p0, p1, v0}, Lcom/ache/replay/UnifiedBallSettings;->addClipOptions(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V

    .line 15
    :cond_1
    return-void
.end method

.method private static addClipOptions(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
    .locals 4

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->seconds(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u79d2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    const-string v2, "\u957f\u6309\u4fdd\u5b58\u77ed\u7247"

    invoke-static {p0, v2, v0, v1}, Lcom/ache/replay/UnifiedBallSettings;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->buttonSize(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p2}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    const-string v3, "\u77ed\u7247\u6309\u94ae\u5927\u5c0f"

    invoke-static {p0, v3, v0, v2}, Lcom/ache/replay/UnifiedBallSettings;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 20
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f00\u542f \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleSize(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u5173\u95ed"

    .line 21
    :goto_0
    new-instance v1, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p2}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    const-string p2, "\u4fdd\u5b58\u6c14\u6ce1"

    invoke-static {p0, p2, v0, v1}, Lcom/ache/replay/UnifiedBallSettings;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 22
    return-void
.end method

.method private static chooseBubble(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 7

    .line 99
    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->panel(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 100
    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 101
    const-string v2, "保存时显示气泡"

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 102
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 103
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    new-instance v3, Landroid/widget/SeekBar;

    invoke-direct {v3, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 107
    const/16 v4, 0x3c

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 108
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleSize(Landroid/content/Context;)I

    move-result v4

    add-int/lit8 v4, v4, -0x50

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 109
    const-string v4, "\u6c14\u6ce1\u5927\u5c0f"

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 110
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    invoke-static {p0}, Lcom/ache/replay/SaveBubble;->sample(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    .line 112
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 113
    const/4 v6, 0x1

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 114
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v5, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;

    invoke-direct {v5, v3, v2, v4, v1}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;-><init>(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V

    .line 122
    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda6;

    invoke-direct {v2, v5}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 123
    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$2;

    invoke-direct {v2, v5}, Lcom/ache/replay/UnifiedBallSettings$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 128
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 129
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u4fdd\u5b58\u6c14\u6ce1"

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;

    invoke-direct {v2, p1, v1, v3, p0}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;-><init>(Landroid/content/SharedPreferences;Landroid/widget/Switch;Landroid/widget/SeekBar;Landroid/app/Activity;)V

    .line 130
    const-string p0, "\u786e\u5b9a"

    invoke-virtual {v0, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 129
    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->show(Landroid/app/AlertDialog;)V

    .line 135
    return-void
.end method

.method private static chooseButtonSize(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 7

    .line 68
    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->panel(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 69
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 72
    const/16 v3, 0x3c

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 73
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->buttonSize(Landroid/content/Context;)I

    move-result v3

    add-int/lit8 v3, v3, -0x4b

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 74
    const-string v3, "\u77ed\u7247\u6309\u94ae\u5927\u5c0f"

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 75
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->seconds(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v4}, Lcom/ache/replay/QuickClipButton;->sample(Landroid/content/Context;I)Landroid/widget/TextView;

    move-result-object v4

    .line 77
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 78
    const/4 v6, 0x1

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 79
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v5, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda1;

    invoke-direct {v5, v2, v1, v4}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda1;-><init>(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 85
    new-instance v1, Lcom/ache/replay/UnifiedBallSettings$1;

    invoke-direct {v1, v5}, Lcom/ache/replay/UnifiedBallSettings$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 90
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 91
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, v2, p0}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda2;-><init>(Landroid/content/SharedPreferences;Landroid/widget/SeekBar;Landroid/app/Activity;)V

    .line 92
    const-string p0, "\u786e\u5b9a"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 91
    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->show(Landroid/app/AlertDialog;)V

    .line 96
    return-void
.end method

.method private static chooseSeconds(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 6

    .line 33
    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->panel(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 34
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 35
    const-string v2, "按住悬浮窗不拖动，点出现的按钮即可另存短片。短片不打断回录；缓冲不足或遇到关键帧对齐时，成片可能更短。"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 37
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 38
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 39
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 40
    new-array v3, v2, [Landroid/text/InputFilter;

    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    const/4 v5, 0x4

    invoke-direct {v4, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 41
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->seconds(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 43
    const-string v2, "\u77ed\u7247\u65f6\u957f\uff0c\u79d2"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 44
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u77ed\u7247\u65f6\u957f\uff08\u79d2\uff09"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 46
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u786e\u5b9a"

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 47
    invoke-static {v0}, Lcom/ache/replay/UnifiedBallSettings;->show(Landroid/app/AlertDialog;)V

    .line 48
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1, p1, v0, p0}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;-><init>(Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/AlertDialog;Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    return-void
.end method

.method static synthetic lambda$add$0(Landroid/content/SharedPreferences;Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 12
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

    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    move-object p2, p1
    if-eqz v0, :single_tap
    const-string p1, "双击"
    goto :gesture_ready
    :single_tap
    const-string p1, "单击"
    :gesture_ready
    const-string p0, "保存回放手势"
    invoke-static {p2, p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->updateValue(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$add$1(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/view/View;)V
    .locals 3

    .line 12
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u4fdd\u5b58\u56de\u653e\u624b\u52bf"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u5355\u51fb"

    const-string v1, "\u53cc\u51fb"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "save_double_tap"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    new-instance v2, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p0}, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {p2, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/ache/replay/UnifiedBallSettings;->show(Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic lambda$addClipOptions$2(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/view/View;)V
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->chooseSeconds(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic lambda$addClipOptions$3(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/view/View;)V
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->chooseButtonSize(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic lambda$addClipOptions$4(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/view/View;)V
    .locals 0

    .line 21
    invoke-static {p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->chooseBubble(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic lambda$chooseBubble$10(Landroid/content/SharedPreferences;Landroid/widget/Switch;Landroid/widget/SeekBar;Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 131
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p4, "saving_speech_enabled"

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    invoke-interface {p0, p4, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 132
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0x50

    const-string p2, "saving_speech_size"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 133
    invoke-static {p3}, Lcom/ache/replay/ReplayOverlayOptions;->bubbleEnabled(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :bubble_off
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string p0, "%"
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const-string p0, "开启 · "
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    goto :bubble_ready
    :bubble_off
    const-string p1, "关闭"
    :bubble_ready
    const-string p0, "保存气泡"
    invoke-static {p3, p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->updateValue(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method static synthetic lambda$chooseBubble$8(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V
    .locals 3

    .line 116
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, 0x50

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6c14\u6ce1\u5927\u5c0f \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    invoke-virtual {p3}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    invoke-virtual {p3}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 120
    invoke-static {p2, v0}, Lcom/ache/replay/SaveBubble;->resize(Landroid/widget/TextView;I)V

    .line 121
    return-void
.end method

.method static synthetic lambda$chooseBubble$9(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 122
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$chooseButtonSize$6(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 2

    .line 81
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p0

    add-int/lit8 p0, p0, 0x4b

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5927\u5c0f \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-static {p2, p0}, Lcom/ache/replay/QuickClipButton;->resize(Landroid/widget/TextView;I)V

    .line 84
    return-void
.end method

.method static synthetic lambda$chooseButtonSize$7(Landroid/content/SharedPreferences;Landroid/widget/SeekBar;Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 93
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0x4b

    const-string p3, "quick_clip_button_size"

    invoke-interface {p0, p3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 94
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string p0, "%"
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const-string p0, "短片按钮大小"
    invoke-static {p2, p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->updateValue(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    return-void
.end method

.method static synthetic lambda$chooseSeconds$5(Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 49
    const-string p4, "\u8bf7\u8f93\u5165 5\u20131800 \u79d2"

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 52
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    nop

    .line 57
    const/4 v1, 0x5

    if-lt v0, v1, :cond_1

    const/16 v1, 0x708

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "quick_clip_seconds"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 63
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string p0, " 秒"
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const-string p0, "长按保存短片"
    invoke-static {p3, p0, p1}, Lcom/ache/replay/UnifiedBallSettings;->updateValue(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    return-void

    .line 58
    :cond_1
    :goto_0
    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 59
    return-void

    .line 53
    :catch_0
    move-exception p1

    .line 54
    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 55
    return-void
.end method

.method private static panel(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 2

    .line 25
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 26
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 27
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 28
    div-int/lit8 v1, p0, 0x2

    invoke-virtual {v0, p0, v1, p0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 29
    return-object v0
.end method

.method private static row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 8
    :try_start_0
    const-string v0, "com.ache.replay.Hos4"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "actionRow"

    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/view/View$OnClickListener;

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object v6, p1

    filled-new-array {p0, p1, p2, v1, p3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;
    const/4 v1, 0x1
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual {v1, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static show(Landroid/app/AlertDialog;)V
    .locals 3

    .line 9
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    :try_start_0
    const-string v0, "com.ache.replay.Hos4"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "styleGlassDialog"

    const-class v2, Landroid/app/AlertDialog;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static updateValue(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method
