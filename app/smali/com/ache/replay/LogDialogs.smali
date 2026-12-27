.class public final Lcom/ache/replay/LogDialogs;
.super Ljava/lang/Object;
.source "LogDialogs.java"


# instance fields
.field private final a:Landroid/app/Activity;

.field private final accent:I

.field private final actions:Landroid/widget/LinearLayout;

.field private final dialog:Landroid/app/Dialog;

.field private final panel:Landroid/widget/LinearLayout;

.field private final width:I


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 6

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    .line 33
    sget p1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    .line 34
    invoke-static {p1}, Landroid/graphics/Color;->luminance(I)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3fd851eb851eb852L    # 0.38

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x73

    div-int/lit16 v0, v0, 0xff

    add-int/lit16 v0, v0, 0x8c

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x73

    div-int/lit16 v1, v1, 0xff

    add-int/lit16 v1, v1, 0x8c

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x73

    div-int/lit16 p1, p1, 0xff

    add-int/lit16 p1, p1, 0x8c

    invoke-static {v0, v1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :cond_0
    iput p1, p0, Lcom/ache/replay/LogDialogs;->accent:I

    .line 35
    new-instance p1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 36
    invoke-direct {p0, v0}, Lcom/ache/replay/LogDialogs;->box(Z)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v1

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v5

    invoke-virtual {p1, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 37
    sget p1, Lcom/ache/replay/Appearance;->surface:I

    const/high16 v1, -0x1000000

    or-int/2addr p1, v1

    const/16 v1, 0x16

    invoke-direct {p0, p1, v1}, Lcom/ache/replay/LogDialogs;->shape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 38
    invoke-direct {p0, v0}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v2, 0x37ffffff

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 39
    const/16 p1, -0x804

    invoke-direct {p0, p2, v3, p1}, Lcom/ache/replay/LogDialogs;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 40
    const/4 p2, 0x3

    invoke-direct {p0, p2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p2

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p2, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    invoke-direct {p0, v2}, Lcom/ache/replay/LogDialogs;->box(Z)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    const p2, 0x800005

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p2

    invoke-virtual {p1, v2, p2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 42
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    .line 43
    if-gtz p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 44
    :cond_1
    const/16 p2, 0x1e0

    invoke-direct {p0, p2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p2

    const/16 v1, 0x20

    invoke-direct {p0, v1}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v1

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/LogDialogs;->width:I

    .line 45
    return-void
.end method

.method private action(Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V
    .locals 6

    .line 47
    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 48
    :goto_0
    if-eqz v2, :cond_1

    const v3, -0xdce7d9

    goto :goto_1

    :cond_1
    const v3, -0xe1b12

    :goto_1
    const/16 v4, 0xe

    invoke-direct {p0, p1, v4, v3}, Lcom/ache/replay/LogDialogs;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 49
    const/16 v3, 0x11

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    invoke-virtual {p1, v4, v0, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 50
    if-eqz v2, :cond_2

    iget v2, p0, Lcom/ache/replay/LogDialogs;->accent:I

    goto :goto_2

    :cond_2
    const v2, 0x15ffffff

    :goto_2
    const/16 v3, 0x10

    invoke-direct {p0, v2, v3}, Lcom/ache/replay/LogDialogs;->shape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 51
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x32ffffff

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {p0, v1, v3}, Lcom/ache/replay/LogDialogs;->shape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-direct {v2, v4, v5, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 52
    new-instance v1, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3, p2}, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/LogDialogs;Landroid/content/DialogInterface$OnClickListener;I)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 54
    iget-object p3, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lez p3, :cond_3

    const/16 p3, 0xa

    invoke-direct {p0, p3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 55
    :cond_3
    iget-object p3, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    return-void
.end method

.method private box(Z)Landroid/widget/LinearLayout;
    .locals 2

    .line 20
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 22
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 18
    int-to-float p1, p1

    iget-object v0, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public static message(Landroid/app/Activity;Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V
    .locals 10

    .line 123
    new-instance v0, Lcom/ache/replay/LogDialogs;

    const/4 v1, 0x1

    if-nez p2, :cond_0

    const-string v2, "\u9519\u8bef\u65e5\u5fd7"

    goto :goto_0

    :cond_0
    if-ne p2, v1, :cond_1

    const-string v2, "\u65e5\u5fd7\u8be6\u60c5"

    goto :goto_0

    :cond_1
    const-string v2, "\u5bfc\u51fa\u5b8c\u6210"

    :goto_0
    invoke-direct {v0, p0, v2}, Lcom/ache/replay/LogDialogs;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 124
    invoke-direct {v0, v1}, Lcom/ache/replay/LogDialogs;->box(Z)Landroid/widget/LinearLayout;

    move-result-object p0

    const/16 v2, 0xe

    invoke-direct {v0, v2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v7

    invoke-virtual {p0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    const-string v3, "\n\n"

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 126
    const/4 v6, 0x2

    const/4 v7, 0x0

    if-nez p2, :cond_2

    if-lez v5, :cond_2

    .line 127
    invoke-virtual {p1, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    iget v9, v0, Lcom/ache/replay/LogDialogs;->accent:I

    invoke-direct {v0, v8, v2, v9}, Lcom/ache/replay/LogDialogs;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {v0, v4}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v4

    invoke-virtual {v8, v7, v7, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    add-int/2addr v5, v6

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v4, "(?m)^[\u2550\u2501=\u2500-]{5,}\\s*$"

    const-string v5, ""

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v4, "\n{3,}"

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 130
    :cond_2
    if-ne p2, v6, :cond_3

    goto :goto_1

    :cond_3
    const/16 v2, 0xd

    :goto_1
    const v3, -0xe150a

    invoke-direct {v0, p1, v2, v3}, Lcom/ache/replay/LogDialogs;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 131
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setBreakStrategy(I)V

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setHyphenationFrequency(I)V

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {p0, p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 132
    if-nez p2, :cond_4

    const-string p1, "\u6e05\u7a7a\u65e5\u5fd7"

    const/4 v4, -0x3

    invoke-direct {v0, p1, v4, p3}, Lcom/ache/replay/LogDialogs;->action(Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V

    .line 133
    :cond_4
    const/4 p1, 0x0

    if-ne p2, v1, :cond_5

    const-string v4, "\u5173\u95ed"

    invoke-direct {v0, v4, v3, p1}, Lcom/ache/replay/LogDialogs;->action(Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V

    .line 134
    :cond_5
    if-ne p2, v1, :cond_6

    const-string v3, "\u590d\u5236"

    goto :goto_2

    :cond_6
    const-string v3, "\u77e5\u9053\u4e86"

    :goto_2
    if-ne p2, v1, :cond_7

    goto :goto_3

    :cond_7
    move-object p3, p1

    :goto_3
    invoke-direct {v0, v3, v2, p3}, Lcom/ache/replay/LogDialogs;->action(Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-direct {v0, p0}, Lcom/ache/replay/LogDialogs;->show(Landroid/view/View;)V

    .line 135
    return-void
.end method

.method public static reports(Landroid/app/Activity;Landroid/view/View;)V
    .locals 17

    .line 77
    new-instance v0, Lcom/ache/replay/LogDialogs;

    const-string v1, "\u9519\u8bef\u62a5\u544a \u00b7 \u8fd1 7 \u5929"

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Lcom/ache/replay/LogDialogs;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 78
    move-object/from16 v1, p1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 79
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 80
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v6

    invoke-virtual {v4, v3, v3, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, 0x0

    const/16 v8, 0x11

    const/4 v9, -0x1

    const/16 v10, 0xe

    if-nez v6, :cond_0

    .line 82
    const-string v2, "\u8fd1 7 \u5929\u6682\u65e0\u8fd0\u884c\u8bb0\u5f55"

    const v3, -0x192016

    invoke-direct {v0, v2, v10, v3}, Lcom/ache/replay/LogDialogs;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 83
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x58

    invoke-direct {v0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    goto/16 :goto_6

    .line 85
    :cond_0
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v11, -0x212c1a

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    const/4 v12, 0x1

    :goto_0
    const/4 v13, 0x3

    const/4 v14, 0x2

    const/16 v15, 0x30

    if-ge v12, v13, :cond_2

    .line 87
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    invoke-direct {v0, v15}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-direct {v0, v15}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 88
    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v15

    invoke-virtual {v13, v11, v3, v15, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setGravity(I)V

    iget v11, v0, Lcom/ache/replay/LogDialogs;->accent:I

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    if-ne v12, v14, :cond_1

    const v11, 0x19ffffff

    invoke-direct {v0, v11, v10}, Lcom/ache/replay/LogDialogs;->shape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 86
    :cond_1
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 91
    :cond_2
    iget v11, v0, Lcom/ache/replay/LogDialogs;->width:I

    const/16 v12, 0x140

    invoke-direct {v0, v12}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v12

    const/16 v10, 0x1b8

    if-lt v11, v12, :cond_4

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    iget v11, v11, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v12, 0x3fa00000    # 1.25f

    cmpl-float v11, v11, v12

    if-gtz v11, :cond_4

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    iget v11, v11, Landroid/content/res/Configuration;->screenHeightDp:I

    if-ge v11, v10, :cond_3

    goto :goto_1

    :cond_3
    move v11, v3

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v11, 0x1

    .line 92
    :goto_2
    const/16 v12, 0xc

    const/16 v8, 0xa

    const/4 v15, -0x2

    if-eqz v11, :cond_5

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {v1, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    invoke-direct {v0, v12}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v12

    invoke-virtual {v6, v11, v12, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    :cond_5
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    if-ge v2, v10, :cond_6

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_3

    .line 94
    :cond_6
    iget-object v2, v0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 95
    :goto_3
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 96
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    move v4, v3

    :goto_4
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/high16 v10, 0x41400000    # 12.0f

    if-ge v4, v6, :cond_8

    .line 98
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 99
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    .line 100
    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v8

    invoke-virtual {v11, v3, v12, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v7, 0x18ffffff

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 101
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const/4 v8, 0x1

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 102
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Landroid/widget/TextView;

    .line 103
    invoke-virtual {v7, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v14, 0x30

    invoke-direct {v0, v14}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-direct {v0, v14}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v13, 0x11

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v14, 0x41980000    # 19.0f

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u9009\u62e9\u8fd0\u884c\u8bb0\u5f55 "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 105
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 106
    const/4 v7, 0x1

    invoke-direct {v0, v7}, Lcom/ache/replay/LogDialogs;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v13

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const v7, -0x273421

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 107
    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v7

    invoke-virtual {v5, v3, v7, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v8, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {v13, v5, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 108
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextSize(F)V

    iget v5, v0, Lcom/ache/replay/LogDialogs;->accent:I

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    const/4 v5, 0x1

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 110
    move v5, v3

    :goto_5
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    if-ge v5, v8, :cond_7

    .line 111
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v11, 0x3

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 112
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const v10, -0x11190d

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v12, 0x30

    invoke-direct {v0, v12}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 113
    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v13

    const/16 v14, 0xa

    invoke-direct {v0, v14}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v11

    invoke-direct {v0, v14}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v10

    invoke-virtual {v8, v13, v3, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v3, 0x2

    invoke-direct {v0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 110
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x0

    goto :goto_5

    .line 97
    :cond_7
    const/4 v3, 0x2

    const/16 v12, 0x30

    const/16 v14, 0xa

    add-int/lit8 v4, v4, 0x1

    move v8, v14

    const/4 v5, 0x6

    const/4 v7, 0x0

    const/4 v13, 0x3

    move v14, v3

    const/4 v3, 0x0

    goto/16 :goto_4

    .line 116
    :cond_8
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 117
    const-string v3, "\u70b9\u65e5\u671f\u5c55\u5f00\uff0c\u70b9\u65e5\u5fd7\u67e5\u770b\u8be6\u60c5\u3002\u52fe\u9009\u540e\u53ef\u5bfc\u51fa\u3002"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, -0x2d3724

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    const/16 v3, 0xe

    invoke-direct {v0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 120
    :goto_6
    const-string v2, "\u5173\u95ed"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v9, v3}, Lcom/ache/replay/LogDialogs;->action(Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-direct {v0, v1}, Lcom/ache/replay/LogDialogs;->show(Landroid/view/View;)V

    .line 121
    return-void
.end method

.method private shape(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 25
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, p2}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private show(Landroid/view/View;)V
    .locals 6

    .line 58
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x30000000

    const/16 v2, 0xe

    invoke-direct {p0, v1, v2}, Lcom/ache/replay/LogDialogs;->shape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 59
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {v0, p1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;II)V

    .line 60
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ache/replay/LogDialogs;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 62
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 63
    if-gtz p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 64
    :cond_0
    const/16 v0, 0x2c6

    invoke-direct {p0, v0}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result v0

    int-to-float p1, p1

    const v4, 0x3f51eb85    # 0.82f

    mul-float/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 65
    new-instance v0, Lcom/ache/replay/LogDialogs$1;

    iget-object v4, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-direct {v0, p0, v4, p1}, Lcom/ache/replay/LogDialogs$1;-><init>(Lcom/ache/replay/LogDialogs;Landroid/content/Context;I)V

    .line 71
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 72
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 73
    const v0, 0x3ef5c28f    # 0.48f

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDimAmount(F)V

    iget v0, p0, Lcom/ache/replay/LogDialogs;->width:I

    invoke-virtual {p1, v0, v3}, Landroid/view/Window;->setLayout(II)V

    .line 74
    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object p1, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 75
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 28
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/LogDialogs;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 29
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/ache/replay/LogDialogs;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$action$0$com-ache-replay-LogDialogs(Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V
    .locals 0

    .line 52
    iget-object p3, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    if-eqz p1, :cond_0

    iget-object p3, p0, Lcom/ache/replay/LogDialogs;->dialog:Landroid/app/Dialog;

    invoke-interface {p1, p3, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
