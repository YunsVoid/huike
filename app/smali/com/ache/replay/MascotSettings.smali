.class public final Lcom/ache/replay/MascotSettings;
.super Ljava/lang/Object;
.source "MascotSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 14
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 15
    const-string v1, "\u6614\u6d9f\u60ac\u6d6e\u7a97\u8bbe\u7f6e"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 16
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 17
    new-instance p1, Lcom/ache/replay/MascotSettings$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/ache/replay/MascotSettings$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 18
    return-void
.end method

.method static synthetic lambda$add$0(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/ache/replay/MascotSettings;->show(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$toggle$1(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 38
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static show(Landroid/app/Activity;)V
    .locals 10

    .line 20
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 21
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 22
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 23
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 24
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 25
    const-string v2, "\u52a8\u6001\u63a2\u5934\uff08\u9ed8\u8ba4\u5173\u95ed\uff09"

    const-string v3, "mascot_dynamic_peek"

    invoke-static {p0, v1, v0, v2, v3}, Lcom/ache/replay/MascotSettings;->toggle(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v2, "\u7701\u7535\uff1a\u9759\u6b62\u5f85\u673a\uff0c\u4fdd\u7559\u4fdd\u5b58\u53cd\u9988"

    const-string v3, "mascot_power_save"

    invoke-static {p0, v1, v0, v2, v3}, Lcom/ache/replay/MascotSettings;->toggle(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const/16 v8, 0xa0

    const/16 v9, 0x48

    const-string v5, "\u5927\u5c0f dp"

    const-string v6, "ball_size_dp"

    const/16 v7, 0x20

    move-object v2, p0

    move-object v3, v1

    move-object v4, v0

    invoke-static/range {v2 .. v9}, Lcom/ache/replay/MascotSettings;->slider(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;III)V

    .line 28
    const/16 v8, 0x64

    const/16 v9, 0x64

    const-string v5, "\u6d3b\u52a8\u4e0d\u900f\u660e\u5ea6 %"

    const-string v6, "ball_active"

    const/16 v7, 0xa

    invoke-static/range {v2 .. v9}, Lcom/ache/replay/MascotSettings;->slider(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;III)V

    .line 29
    const/16 v9, 0x50

    const-string v5, "\u5f85\u673a\u4e0d\u900f\u660e\u5ea6 %"

    const-string v6, "ball_idle"

    invoke-static/range {v2 .. v9}, Lcom/ache/replay/MascotSettings;->slider(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;III)V

    .line 30
    const/16 v8, 0x78

    const/16 v9, 0xf

    const-string v5, "\u968f\u673a\u52a8\u4f5c\u6700\u77ed\u95f4\u9694\uff08\u6700\u957f\u4e3a\u4e24\u500d\uff09\u79d2"

    const-string v6, "mascot_random_seconds"

    const/4 v7, 0x5

    invoke-static/range {v2 .. v9}, Lcom/ache/replay/MascotSettings;->slider(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;III)V

    .line 31
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 32
    const-string v2, "\u9760\u8fb9\u7a7a\u95f2 3 \u79d2\u6536\u8d77\uff1b\u4e2d\u95f4\u4e0d\u9690\u85cf\u3002\u4fdd\u5b58\u53ca\u7ed3\u679c\u64ad\u653e\u671f\u95f4\u4e0d\u6536\u8d77\u3002\u7cfb\u7edf\u7701\u7535\u6a21\u5f0f\u81ea\u52a8\u9759\u6b62\u5f85\u673a\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6614\u6d9f\u60ac\u6d6e\u7a97"

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u5b8c\u6210"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 35
    return-void
.end method

.method private static slider(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 8

    .line 42
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/SeekBar;

    invoke-direct {v7, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-interface {p2, p4, p7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p6, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 44
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p7

    const-string v0, "\uff1a"

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p7

    invoke-virtual {p7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p7

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p7

    invoke-virtual {v6, p7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sub-int/2addr p6, p5

    invoke-virtual {v7, p6}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr p0, p5

    invoke-virtual {v7, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 45
    new-instance p0, Lcom/ache/replay/MascotSettings$1;

    move-object v0, p0

    move-object v1, v6

    move-object v2, p3

    move v3, p5

    move-object v4, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ache/replay/MascotSettings$1;-><init>(Landroid/widget/TextView;Ljava/lang/String;ILandroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 50
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    return-void
.end method

.method private static toggle(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 37
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    invoke-interface {p2, p4, p0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 38
    new-instance p0, Lcom/ache/replay/MascotSettings$$ExternalSyntheticLambda0;

    invoke-direct {p0, p2, p4}, Lcom/ache/replay/MascotSettings$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 39
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    return-void
.end method
