.class public final Lcom/ache/replay/GlassUi;
.super Ljava/lang/Object;
.source "GlassUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/GlassUi$Wallpaper;,
        Lcom/ache/replay/GlassUi$Panel;
    }
.end annotation


# static fields
.field static final MODE:Ljava/lang/String; = "huike_glass_clear"

.field private static accent:I

.field private static surface:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const v0, -0xd8dece

    sput v0, Lcom/ache/replay/GlassUi;->surface:I

    .line 35
    const/16 v0, -0x4729

    sput v0, Lcom/ache/replay/GlassUi;->accent:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/graphics/Bitmap;I)V
    .locals 0

    .line 32
    invoke-static {p0, p1}, Lcom/ache/replay/GlassUi;->blur(Landroid/graphics/Bitmap;I)V

    return-void
.end method

.method static synthetic access$100()I
    .locals 1

    .line 32
    sget v0, Lcom/ache/replay/GlassUi;->surface:I

    return v0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 32
    sget v0, Lcom/ache/replay/GlassUi;->accent:I

    return v0
.end method

.method private static addPanel(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;Landroid/graphics/drawable/Drawable;FZ)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/ache/replay/GlassUi$Wallpaper;",
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GlassUi$Panel;",
            ">;",
            "Landroid/graphics/drawable/Drawable;",
            "FZ)V"
        }
    .end annotation

    .line 138
    move-object v6, p0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v10

    .line 139
    new-instance v11, Lcom/ache/replay/GlassUi$Panel;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/ache/replay/GlassUi$Panel;-><init>(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Landroid/graphics/drawable/Drawable;FZ)V

    .line 140
    invoke-virtual {p0, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 141
    invoke-virtual {p0, v7, v8, v9, v10}, Landroid/view/View;->setPadding(IIII)V

    .line 142
    move-object v0, p2

    invoke-virtual {p2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    return-void
.end method

.method public static addSetting(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 4

    .line 47
    invoke-static {p0}, Lcom/ache/replay/GlassUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 48
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    const/16 v2, -0xc06

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 51
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 52
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 53
    const-string v2, "huike_glass_clear"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/ache/replay/GlassUi;->updateLabel(Landroid/widget/TextView;Z)V

    .line 54
    new-instance v2, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, v1}, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    invoke-static {v1}, Lcom/ache/replay/GlassUi;->markSetting(Landroid/view/View;)V

    .line 66
    return-void
.end method

.method private static blur(Landroid/graphics/Bitmap;I)V
    .locals 12

    .line 193
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 194
    mul-int v0, v8, v9

    new-array v10, v0, [I

    .line 195
    new-array v11, v0, [I

    .line 196
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 197
    const/4 v0, 0x0

    move v7, v0

    :goto_0
    const/4 v0, 0x2

    if-ge v7, v0, :cond_0

    .line 198
    const/4 v4, 0x1

    move-object v0, v10

    move-object v1, v11

    move v2, v8

    move v3, v9

    move v5, v8

    move v6, p1

    invoke-static/range {v0 .. v6}, Lcom/ache/replay/GlassUi;->blurLines([I[IIIIII)V

    .line 199
    const/4 v5, 0x1

    move-object v0, v11

    move-object v1, v10

    move v2, v9

    move v3, v8

    move v4, v8

    invoke-static/range {v0 .. v6}, Lcom/ache/replay/GlassUi;->blurLines([I[IIIIII)V

    .line 197
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 201
    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 202
    return-void
.end method

.method private static blurLines([I[IIIIII)V
    .locals 16

    .line 206
    move/from16 v0, p2

    move/from16 v1, p6

    add-int/lit8 v2, v0, -0x1

    .line 207
    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x1

    .line 208
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    move/from16 v6, p3

    if-ge v5, v6, :cond_2

    .line 209
    mul-int v7, v5, p5

    .line 210
    nop

    .line 211
    neg-int v8, v1

    move v9, v4

    move v10, v9

    move v11, v10

    :goto_1
    if-gt v8, v1, :cond_0

    .line 212
    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v12, v12, p4

    add-int/2addr v12, v7

    aget v12, p0, v12

    .line 213
    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v9, v13

    .line 214
    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v10, v13

    .line 215
    and-int/lit16 v12, v12, 0xff

    add-int/2addr v11, v12

    .line 211
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 217
    :cond_0
    move v8, v4

    :goto_2
    if-ge v8, v0, :cond_1

    .line 218
    mul-int v12, v8, p4

    add-int/2addr v12, v7

    div-int v13, v9, v3

    shl-int/lit8 v13, v13, 0x10

    const/high16 v14, -0x1000000

    or-int/2addr v13, v14

    div-int v14, v10, v3

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v13, v14

    div-int v14, v11, v3

    or-int/2addr v13, v14

    aput v13, p1, v12

    .line 219
    add-int v12, v8, v1

    add-int/lit8 v12, v12, 0x1

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v12, v12, p4

    add-int/2addr v12, v7

    aget v12, p0, v12

    .line 220
    sub-int v13, v8, v1

    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    mul-int v13, v13, p4

    add-int/2addr v13, v7

    aget v13, p0, v13

    .line 221
    shr-int/lit8 v14, v12, 0x10

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v13, 0x10

    and-int/lit16 v15, v15, 0xff

    sub-int/2addr v14, v15

    add-int/2addr v9, v14

    .line 222
    shr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v13, 0x8

    and-int/lit16 v15, v15, 0xff

    sub-int/2addr v14, v15

    add-int/2addr v10, v14

    .line 223
    and-int/lit16 v12, v12, 0xff

    and-int/lit16 v13, v13, 0xff

    sub-int/2addr v12, v13

    add-int/2addr v11, v12

    .line 217
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 208
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 226
    :cond_2
    return-void
.end method

.method private static decorate(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;FZ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/ache/replay/GlassUi$Wallpaper;",
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GlassUi$Panel;",
            ">;FZ)V"
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 119
    if-nez v3, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 120
    :goto_0
    const-string v1, "com.ache.replay.GlassDrawable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v1, :cond_2

    .line 121
    const-string v1, "com.ache.replay.LiquidGlassDrawable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v6

    goto :goto_2

    :cond_2
    :goto_1
    move v0, v7

    .line 122
    :goto_2
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u73bb\u7483\u8d28\u611f \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v7

    goto :goto_3

    :cond_3
    move v1, v6

    .line 123
    :goto_3
    instance-of v2, v3, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 124
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_4

    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_4

    move v2, v7

    goto :goto_4

    :cond_4
    move v2, v6

    .line 125
    :goto_4
    if-nez p4, :cond_6

    if-nez v0, :cond_5

    if-nez v2, :cond_5

    if-eqz v1, :cond_6

    .line 126
    :cond_5
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/GlassUi;->addPanel(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;Landroid/graphics/drawable/Drawable;FZ)V

    .line 127
    move p4, v7

    .line 129
    :cond_6
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_7

    return-void

    .line 130
    :cond_7
    check-cast p0, Landroid/view/ViewGroup;

    .line 131
    nop

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v6, v0, :cond_8

    .line 132
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lcom/ache/replay/GlassUi;->decorate(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;FZ)V

    .line 131
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 134
    :cond_8
    return-void
.end method

.method public static install(Landroid/view/View;)V
    .locals 1

    .line 83
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/ache/replay/GlassUi;->install(Landroid/view/View;Ljava/util/List;)V

    .line 84
    return-void
.end method

.method static install(Landroid/view/View;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 87
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 89
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 90
    instance-of v2, v1, Landroid/widget/ImageView;

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    goto :goto_2

    .line 91
    :cond_1
    check-cast v1, Landroid/widget/ImageView;

    .line 92
    new-instance v8, Lcom/ache/replay/GlassUi$Wallpaper;

    invoke-direct {v8, v1}, Lcom/ache/replay/GlassUi$Wallpaper;-><init>(Landroid/widget/ImageView;)V

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 94
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v9, v2, Landroid/util/DisplayMetrics;->density:F

    .line 95
    if-nez p1, :cond_2

    .line 96
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_3

    .line 97
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v8, v1, v9, v0}, Lcom/ache/replay/GlassUi;->decorate(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;FZ)V

    .line 96
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 100
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    .line 101
    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/4 v7, 0x1

    move-object v3, v8

    move-object v4, v1

    move v6, v9

    invoke-static/range {v2 .. v7}, Lcom/ache/replay/GlassUi;->addPanel(Landroid/view/View;Lcom/ache/replay/GlassUi$Wallpaper;Ljava/util/ArrayList;Landroid/graphics/drawable/Drawable;FZ)V

    .line 102
    goto :goto_1

    .line 104
    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 106
    :cond_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/ache/replay/GlassUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 107
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v2, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;

    invoke-direct {v2, v8, p1, v1, p0}, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/GlassUi$Wallpaper;Landroid/content/SharedPreferences;Ljava/util/ArrayList;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 114
    return-void

    .line 90
    :cond_5
    :goto_2
    return-void
.end method

.method static synthetic lambda$addSetting$0(Landroid/content/SharedPreferences;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .locals 4

    .line 58
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    const-string v3, "huike_glass_clear"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 59
    if-ne p3, v1, :cond_1

    move v0, v1

    :cond_1
    invoke-static {p1, v0}, Lcom/ache/replay/GlassUi;->updateLabel(Landroid/widget/TextView;Z)V

    .line 60
    invoke-virtual {p1}, Landroid/widget/TextView;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 61
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 62
    return-void
.end method

.method static synthetic lambda$addSetting$1(Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 54
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 55
    const-string p0, "\u73bb\u7483\u8d28\u611f"

    invoke-virtual {p3, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p3, "\u8f7b\u73bb\u7483"

    const-string v0, "\u901a\u900f\u73bb\u7483"

    filled-new-array {p3, v0}, [Ljava/lang/String;

    move-result-object p3

    .line 56
    const-string v0, "huike_glass_clear"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;-><init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;)V

    invoke-virtual {p0, p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 63
    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 54
    return-void
.end method

.method static synthetic lambda$install$2(Lcom/ache/replay/GlassUi$Wallpaper;Landroid/content/SharedPreferences;Ljava/util/ArrayList;Landroid/view/ViewGroup;)Z
    .locals 2

    .line 108
    invoke-virtual {p0}, Lcom/ache/replay/GlassUi$Wallpaper;->update()V

    .line 109
    const-string p0, "huike_glass_clear"

    const/4 v0, 0x0

    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 110
    const-string v0, "card_opacity"

    const/16 v1, 0x55

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 111
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/GlassUi$Panel;

    invoke-virtual {v0, p3, p0, p1}, Lcom/ache/replay/GlassUi$Panel;->update(Landroid/view/ViewGroup;ZI)V

    goto :goto_0

    .line 112
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static markSetting(Landroid/view/View;)V
    .locals 4

    .line 73
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 74
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 75
    const v2, -0xd8dece

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 77
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    .line 79
    const v2, 0x26fff2fc

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1}, Landroid/graphics/drawable/GradientDrawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 78
    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 80
    return-void
.end method

.method public static palette(II)V
    .locals 0

    .line 38
    sput p0, Lcom/ache/replay/GlassUi;->surface:I

    .line 39
    sput p1, Lcom/ache/replay/GlassUi;->accent:I

    .line 40
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 43
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static updateLabel(Landroid/widget/TextView;Z)V
    .locals 0

    .line 69
    if-eqz p1, :cond_0

    const-string p1, "\u73bb\u7483\u8d28\u611f \u00b7 \u901a\u900f\u73bb\u7483"

    goto :goto_0

    :cond_0
    const-string p1, "\u73bb\u7483\u8d28\u611f \u00b7 \u8f7b\u73bb\u7483"

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    return-void
.end method
