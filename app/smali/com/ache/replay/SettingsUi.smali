.class public final Lcom/ache/replay/SettingsUi;
.super Ljava/lang/Object;
.source "SettingsUi.java"


# static fields
.field private static final HEADINGS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MODE_ROW:Ljava/lang/String; = "\u73bb\u7483\u8d28\u611f \u00b7 "

.field private static accent:I

.field private static surface:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 28
    const-string v5, "\u80cc\u666f\u8bbe\u7f6e"

    const-string v6, "\u5173\u4e8e"

    const-string v0, "\u914d\u8272\u4e0e\u80cc\u666f"

    const-string v1, "\u6e38\u620f\u63d0\u9192\uff08\u81ea\u52a8\u5f00\u5f55\uff09"

    const-string v2, "\u60ac\u6d6e\u7403"

    const-string v3, "\u8f6c\u5c4f"

    const-string v4, "\u6e38\u620f\u8bc6\u522b"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/SettingsUi;->HEADINGS:Ljava/util/List;

    .line 32
    const v0, -0xd8dece

    sput v0, Lcom/ache/replay/SettingsUi;->surface:I

    .line 33
    const/16 v0, -0x4729

    sput v0, Lcom/ache/replay/SettingsUi;->accent:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 193
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 194
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 196
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 248
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static flattenRows(Landroid/view/ViewGroup;)V
    .locals 9

    .line 80
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 81
    nop

    .line 82
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 83
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 84
    invoke-static {v4}, Lcom/ache/replay/SettingsUi;->isActionRow(Landroid/view/View;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 85
    if-eqz v3, :cond_0

    instance-of v3, p0, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_0

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 86
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v3

    if-ne v3, v6, :cond_0

    .line 87
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 88
    const v5, 0x25ffebfa

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 89
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-static {v0, v7}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 90
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v0, v7}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 91
    add-int/lit8 v7, v2, 0x1

    invoke-virtual {p0, v3, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    move v2, v7

    .line 93
    :cond_0
    invoke-static {v4}, Lcom/ache/replay/SettingsUi;->styleRow(Landroid/view/View;)V

    .line 94
    move v3, v6

    goto :goto_1

    .line 96
    :cond_1
    instance-of v3, v4, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    check-cast v4, Landroid/view/ViewGroup;

    invoke-static {v4}, Lcom/ache/replay/SettingsUi;->flattenRows(Landroid/view/ViewGroup;)V

    .line 97
    :cond_2
    move v3, v1

    .line 82
    :goto_1
    add-int/2addr v2, v6

    goto :goto_0

    .line 100
    :cond_3
    return-void
.end method

.method private static glassChoice(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/SharedPreferences;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 13

    .line 202
    move/from16 v0, p7

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 203
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 205
    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v1, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v1, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    const/high16 v3, 0x42500000    # 52.0f

    invoke-static {v1, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 207
    const v3, 0xffffff

    if-eqz v0, :cond_0

    sget v4, Lcom/ache/replay/SettingsUi;->accent:I

    and-int/2addr v4, v3

    const/high16 v5, 0x25000000

    or-int/2addr v4, v5

    goto :goto_0

    :cond_0
    const v4, 0xdffffff

    :goto_0
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v1, v4, v5}, Lcom/ache/replay/SettingsUi;->shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 208
    const/4 v5, 0x1

    if-eqz v0, :cond_1

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-static {v1, v6}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    sget v7, Lcom/ache/replay/SettingsUi;->accent:I

    and-int/2addr v3, v7

    const/high16 v7, -0x80000000

    or-int/2addr v3, v7

    invoke-virtual {v4, v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 209
    :cond_1
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcom/ache/replay/SettingsUi;->pressTint(Landroid/content/Context;I)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 211
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 212
    new-instance v3, Landroid/widget/RadioButton;

    invoke-direct {v3, v1}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 213
    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 214
    if-eqz v0, :cond_2

    sget v0, Lcom/ache/replay/SettingsUi;->accent:I

    goto :goto_1

    :cond_2
    const v0, -0x202e21

    :goto_1
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 215
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setClickable(Z)V

    .line 216
    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setFocusable(Z)V

    .line 217
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setImportantForAccessibility(I)V

    .line 218
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 221
    const/16 v4, 0xf

    const/16 v5, -0xa05

    move-object/from16 v11, p4

    invoke-static {v1, v11, v4, v5}, Lcom/ache/replay/SettingsUi;->dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    const/16 v4, 0xc

    const v5, -0x1d2c1d

    move-object/from16 v7, p5

    invoke-static {v1, v7, v4, v5}, Lcom/ache/replay/SettingsUi;->dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;

    move-object v7, v0

    move-object v8, p2

    move/from16 v9, p6

    move-object/from16 v10, p3

    move-object v12, p1

    invoke-direct/range {v7 .. v12}, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;-><init>(Landroid/content/SharedPreferences;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/app/Dialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v1, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 231
    move-object v1, p0

    invoke-virtual {p0, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    return-void
.end method

.method public static install(Landroid/view/View;Landroid/widget/LinearLayout;)V
    .locals 10

    .line 41
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 43
    const/4 v2, 0x0

    .line 44
    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 45
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 46
    instance-of v4, v2, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    sget-object v4, Lcom/ache/replay/SettingsUi;->HEADINGS:Ljava/util/List;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 47
    goto/16 :goto_3

    .line 49
    :cond_0
    nop

    .line 50
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 51
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 52
    const v5, -0x9160b

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v0, v6}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const v7, -0x2ae5ebde

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v6, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 54
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v0, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v0, v7}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-static {v0, v9}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v2, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 57
    const-string v6, "\u914d\u8272\u4e0e\u80cc\u666f"

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 58
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 60
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v6}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v6}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v0, v8}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v2, v7, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    :goto_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_2

    .line 62
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 63
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_1

    sget-object v6, Lcom/ache/replay/SettingsUi;->HEADINGS:Ljava/util/List;

    move-object v7, v5

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_2

    .line 64
    :cond_1
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 65
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    goto :goto_1

    .line 67
    :cond_2
    :goto_2
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 69
    :cond_3
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 70
    instance-of v5, v2, Landroid/view/ViewGroup;

    if-nez v5, :cond_4

    goto :goto_3

    .line 71
    :cond_4
    sget v5, Lcom/ache/replay/SettingsUi;->surface:I

    invoke-static {v0, v5, v4}, Lcom/ache/replay/SettingsUi;->shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/ache/replay/SettingsUi;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    .line 72
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2}, Lcom/ache/replay/SettingsUi;->flattenRows(Landroid/view/ViewGroup;)V

    .line 74
    add-int/lit8 v2, v3, 0x1

    .line 75
    goto/16 :goto_0

    .line 44
    :cond_5
    :goto_3
    move v2, v3

    goto/16 :goto_0

    .line 76
    :cond_6
    invoke-static {p0, v1}, Lcom/ache/replay/GlassUi;->install(Landroid/view/View;Ljava/util/List;)V

    .line 77
    return-void
.end method

.method private static isActionRow(Landroid/view/View;)Z
    .locals 4

    .line 103
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 104
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v2, Landroid/widget/TextView;

    if-ne v0, v2, :cond_1

    .line 105
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u73bb\u7483\u8d28\u611f \u00b7 "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 107
    :cond_1
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    return v1

    .line 108
    :cond_2
    check-cast p0, Landroid/widget/LinearLayout;

    .line 109
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_3

    goto :goto_1

    .line 110
    :cond_3
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_5

    .line 111
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroid/widget/TextView;

    if-eq v2, v3, :cond_4

    return v1

    .line 110
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 113
    :cond_5
    const/4 p0, 0x1

    return p0

    .line 109
    :cond_6
    :goto_1
    return v1
.end method

.method static synthetic lambda$glassChoice$2(Landroid/content/SharedPreferences;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 225
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p5, "huike_glass_clear"

    invoke-interface {p0, p5, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 226
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u73bb\u7483\u8d28\u611f \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V

    .line 228
    return-void
.end method

.method static synthetic lambda$showGlassMode$1(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 170
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$styleRow$0(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 129
    invoke-static {p0}, Lcom/ache/replay/SettingsUi;->showGlassMode(Landroid/widget/TextView;)V

    return-void
.end method

.method public static palette(II)V
    .locals 0

    .line 36
    sput p0, Lcom/ache/replay/SettingsUi;->surface:I

    .line 37
    sput p1, Lcom/ache/replay/SettingsUi;->accent:I

    .line 38
    return-void
.end method

.method private static pressTint(Landroid/content/Context;I)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 135
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 136
    const v1, 0x101009e

    const v2, 0x10100a7

    filled-new-array {v1, v2}, [I

    move-result-object v1

    int-to-float p1, p1

    .line 137
    const v2, 0x28ffeffb

    invoke-static {p0, v2, p1}, Lcom/ache/replay/SettingsUi;->shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 136
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 138
    const/4 v1, 0x0

    new-array v2, v1, [I

    invoke-static {p0, v1, p1}, Lcom/ache/replay/SettingsUi;->shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 139
    return-object v0
.end method

.method private static setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 4

    .line 242
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 243
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 245
    return-void
.end method

.method private static shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 235
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 236
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 237
    invoke-static {p0, p2}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 238
    return-object v0
.end method

.method private static showGlassMode(Landroid/widget/TextView;)V
    .locals 18

    .line 143
    invoke-virtual/range {p0 .. p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 144
    const-string v1, "appearance_102"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 145
    const-string v3, "huike_glass_clear"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 146
    new-instance v12, Landroid/app/Dialog;

    invoke-direct {v12, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 147
    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 149
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    const/high16 v3, 0x41880000    # 17.0f

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 152
    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v0, v4}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v14, v3, v3, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 153
    sget v3, Lcom/ache/replay/SettingsUi;->surface:I

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v0, v3, v4}, Lcom/ache/replay/SettingsUi;->shape(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    .line 154
    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, 0x60f7d9f7

    invoke-virtual {v15, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 156
    const/16 v3, 0x12

    const/16 v4, -0xa05

    const-string v5, "\u73bb\u7483\u8d28\u611f"

    invoke-static {v0, v5, v3, v4}, Lcom/ache/replay/SettingsUi;->dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 157
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 158
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_0

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    .line 159
    :cond_0
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v9, -0x2

    invoke-direct {v4, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    const/16 v3, 0xd

    const v4, -0x1d2c1d

    const-string v5, "\u8c03\u8282\u5361\u7247\u900f\u51fa\u80cc\u666f\u7684\u7a0b\u5ea6"

    invoke-static {v0, v5, v3, v4}, Lcom/ache/replay/SettingsUi;->dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 161
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v0, v4}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v0, v5}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    xor-int/lit8 v16, v11, 0x1

    const-string v7, "\u8f7b\u73bb\u7483"

    const-string v8, "\u5bf9\u6bd4\u66f4\u6e05\u695a"

    const/16 v17, 0x0

    move-object v3, v14

    move-object v4, v12

    move-object v5, v1

    move-object/from16 v6, p0

    move v13, v9

    move/from16 v9, v17

    move/from16 v10, v16

    invoke-static/range {v3 .. v10}, Lcom/ache/replay/SettingsUi;->glassChoice(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/SharedPreferences;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 164
    const-string v8, "\u4fdd\u7559\u66f4\u591a\u80cc\u666f\u7ec6\u8282"

    const/4 v9, 0x1

    const-string v7, "\u901a\u900f\u73bb\u7483"

    move v10, v11

    invoke-static/range {v3 .. v10}, Lcom/ache/replay/SettingsUi;->glassChoice(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/SharedPreferences;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 166
    const/16 v1, 0xe

    sget v3, Lcom/ache/replay/SettingsUi;->accent:I

    const-string v4, "\u53d6\u6d88"

    invoke-static {v0, v4, v1, v3}, Lcom/ache/replay/SettingsUi;->dialogText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 167
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 168
    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v4, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 169
    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 170
    new-instance v3, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda1;

    invoke-direct {v3, v12}, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    const/16 v3, 0x9

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->pressTint(Landroid/content/Context;I)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    const v4, 0x800005

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 174
    invoke-virtual {v14, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 177
    invoke-virtual {v1, v15}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 178
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    .line 179
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v14, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-virtual {v12, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 181
    invoke-virtual {v12}, Landroid/app/Dialog;->show()V

    .line 182
    invoke-virtual {v12, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 183
    invoke-virtual {v12}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 184
    if-nez v1, :cond_1

    return-void

    .line 185
    :cond_1
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 186
    const v2, 0x3eeb851f    # 0.46f

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    .line 187
    invoke-virtual/range {p0 .. p0}, Landroid/widget/TextView;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 188
    if-gtz v2, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 189
    :cond_2
    const/high16 v3, 0x43af0000    # 350.0f

    invoke-static {v0, v3}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {v0, v4}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v0, v13}, Landroid/view/Window;->setLayout(II)V

    .line 190
    return-void
.end method

.method private static styleRow(Landroid/view/View;)V
    .locals 5

    .line 117
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 119
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, 0x15fff4ff

    const v4, 0x4ffd8fb

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 121
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v0, v2}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 122
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v2}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 124
    invoke-virtual {p0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 125
    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v0, v1}, Lcom/ache/replay/SettingsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 126
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 127
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    .line 128
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 129
    new-instance v2, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    :cond_0
    const/4 v1, 0x7

    invoke-static {v0, v1}, Lcom/ache/replay/SettingsUi;->pressTint(Landroid/content/Context;I)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    return-void
.end method
