.class final Lcom/ache/replay/Changelog;
.super Ljava/lang/Object;
.source "Changelog.java"


# static fields
.field static final ALL:[[[Ljava/lang/String; = null

.field static final SEC_ADD:Ljava/lang/String; = "\u65b0\u589e"

.field static final SEC_DEL:Ljava/lang/String; = "\u5220\u9664"

.field static final SEC_FIX:Ljava/lang/String; = "\u4fee\u590d"

.field static final SEC_IMPROVE:Ljava/lang/String; = "\u6539\u8fdb"


# direct methods
.method static constructor <clinit>()V
    .locals 16

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    return-void
.end method

.method private static appendCount(Landroid/text/SpannableStringBuilder;Ljava/lang/String;II)V
    .locals 2

    .line 421
    if-gtz p2, :cond_0

    .line 422
    return-void

    .line 424
    :cond_0
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 425
    const-string v1, "\u3000"

    invoke-virtual {p0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 426
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p1, p3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 427
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    .line 426
    const/16 p3, 0x21

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 428
    return-void
.end method

.method private static countOf([[Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 431
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    array-length v2, p0

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    .line 432
    aget-object v2, p0, v1

    .line 433
    if-eqz v2, :cond_0

    array-length v4, v2

    if-le v4, v0, :cond_0

    aget-object v3, v2, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 434
    array-length p0, v2

    sub-int/2addr p0, v0

    return p0

    .line 431
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 437
    :cond_1
    return v3
.end method

.method private static item(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    .line 524
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 525
    new-instance v1, Landroid/text/SpannableString;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 526
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p1, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 p2, 0x1

    const/16 v2, 0x21

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, p2, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 528
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 530
    const p1, -0x655e56

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 531
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 532
    return-object v0
.end method

.method private static itemParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 517
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 518
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 519
    return-object v0
.end method

.method private static renderVersion(Landroid/app/Activity;Landroid/widget/LinearLayout;[[Ljava/lang/String;Z)V
    .locals 7

    .line 317
    if-eqz p2, :cond_6

    array-length v0, p2

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    aget-object v1, p2, v0

    if-eqz v1, :cond_6

    array-length v1, v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_5

    .line 323
    :cond_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 324
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, p2, v0

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u3000\u00b7\u3000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, p2, v0

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 326
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 327
    const v2, 0x3ca3d70a    # 0.02f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 328
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 329
    if-eqz p3, :cond_1

    const/high16 p3, 0x41400000    # 12.0f

    goto :goto_0

    :cond_1
    const/high16 p3, 0x41d00000    # 26.0f

    :goto_0
    invoke-static {p0, p3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 330
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    move p3, v4

    :goto_1
    array-length v1, p2

    if-ge p3, v1, :cond_5

    .line 334
    aget-object v1, p2, p3

    .line 336
    if-eqz v1, :cond_4

    array-length v2, v1

    if-gt v2, v4, :cond_2

    .line 337
    goto :goto_4

    .line 339
    :cond_2
    aget-object v2, v1, v0

    invoke-static {v2}, Lcom/ache/replay/Changelog;->sectionColor(Ljava/lang/String;)I

    move-result v2

    .line 340
    aget-object v3, v1, v0

    array-length v5, v1

    sub-int/2addr v5, v4

    .line 341
    invoke-static {p0, v3, v5, v2}, Lcom/ache/replay/Changelog;->sectionHeader(Landroid/app/Activity;Ljava/lang/String;II)Landroid/view/View;

    move-result-object v3

    if-ne p3, v4, :cond_3

    move v5, v4

    goto :goto_2

    :cond_3
    move v5, v0

    .line 342
    :goto_2
    invoke-static {p0, v5}, Lcom/ache/replay/Changelog;->sectionParams(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 340
    invoke-virtual {p1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    move v3, v4

    :goto_3
    array-length v5, v1

    if-ge v3, v5, :cond_4

    .line 344
    aget-object v5, v1, v3

    invoke-static {p0, v5, v2}, Lcom/ache/replay/Changelog;->item(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {p0}, Lcom/ache/replay/Changelog;->itemParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 333
    :cond_4
    :goto_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 347
    :cond_5
    return-void

    .line 319
    :cond_6
    :goto_5
    return-void
.end method

.method private static scrollHeight(Landroid/app/Activity;)I
    .locals 2

    .line 537
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 538
    const/high16 v1, 0x43be0000    # 380.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float v0, v0

    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static sectionColor(Ljava/lang/String;)I
    .locals 1

    .line 446
    const-string v0, "\u65b0\u589e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 447
    sget p0, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    return p0

    .line 449
    :cond_0
    const-string v0, "\u4fee\u590d"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 450
    const p0, -0x941a58

    return p0

    .line 452
    :cond_1
    const-string v0, "\u5220\u9664"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 453
    const p0, -0x848e

    return p0

    .line 455
    :cond_2
    const p0, -0x655e56

    return p0
.end method

.method private static sectionHeader(Landroid/app/Activity;Ljava/lang/String;II)Landroid/view/View;
    .locals 6

    .line 464
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 465
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 469
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 470
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 471
    invoke-virtual {v2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 472
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 473
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 474
    invoke-virtual {v5, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 475
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 478
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 481
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 482
    const p1, 0x3dcccccd    # 0.1f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 483
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 484
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 485
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 488
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 489
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 491
    const/16 v5, 0x66

    invoke-static {p3, v5}, Lcom/ache/replay/Changelog;->withAlpha(II)I

    move-result v5

    invoke-static {p3, v1}, Lcom/ache/replay/Changelog;->withAlpha(II)I

    move-result p3

    filled-new-array {v5, p3}, [I

    move-result-object p3

    invoke-direct {v2, v4, p3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 492
    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    .line 494
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {p3, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 495
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 496
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 497
    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 501
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " \u6761"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    const/high16 p0, 0x41300000    # 11.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 503
    const p0, -0x655e56

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 504
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 506
    return-object v0
.end method

.method private static sectionParams(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 511
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 512
    if-eqz p1, :cond_0

    const/high16 p1, 0x41600000    # 14.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41b00000    # 22.0f

    :goto_0
    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 513
    return-object v0
.end method

.method static showHistory(Landroid/app/Activity;)V
    .locals 11

    .line 204
    if-nez p0, :cond_0

    .line 205
    return-void

    .line 208
    :cond_0
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 211
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 210
    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 217
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 218
    const-string v5, "\u5386\u53f2\u7248\u672c"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 220
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v3, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 223
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5171 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/ache/replay/Changelog;->ALL:[[[Ljava/lang/String;

    array-length v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u4e2a\u7248\u672c"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 225
    const v6, -0x655e56

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 226
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 227
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 230
    const-string v4, "\u70b9\u4efb\u610f\u4e00\u7248\uff0c\u770b\u5b83\u5f53\u65f6\u6539\u4e86\u4ec0\u4e48"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 232
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 234
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 235
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 239
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 240
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    move v6, v3

    :goto_0
    sget-object v7, Lcom/ache/replay/Changelog;->ALL:[[[Ljava/lang/String;

    array-length v9, v7

    if-ge v6, v9, :cond_5

    .line 242
    aget-object v7, v7, v6

    .line 243
    if-eqz v7, :cond_4

    array-length v9, v7

    if-eqz v9, :cond_4

    aget-object v9, v7, v3

    if-eqz v9, :cond_4

    array-length v9, v9

    const/4 v10, 0x2

    if-ge v9, v10, :cond_1

    .line 245
    goto :goto_3

    .line 247
    :cond_1
    nop

    .line 248
    if-nez v6, :cond_2

    move v9, v1

    goto :goto_1

    :cond_2
    move v9, v3

    :goto_1
    invoke-static {p0, v7, v9}, Lcom/ache/replay/Changelog;->versionRow(Landroid/app/Activity;[[Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 249
    new-instance v9, Lcom/ache/replay/Changelog$1;

    invoke-direct {v9, p0, v6}, Lcom/ache/replay/Changelog$1;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 256
    if-nez v6, :cond_3

    const/high16 v10, 0x41800000    # 16.0f

    goto :goto_2

    :cond_3
    const/high16 v10, 0x41200000    # 10.0f

    :goto_2
    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 257
    invoke-virtual {v4, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    :cond_4
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 259
    :cond_5
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 260
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0}, Lcom/ache/replay/Changelog;->scrollHeight(Landroid/app/Activity;)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 263
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u5173\u95ed"

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    .line 264
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 265
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 266
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 267
    invoke-static {p0}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    goto :goto_4

    .line 268
    :catchall_0
    move-exception p0

    .line 270
    :goto_4
    return-void
.end method

.method static showIfUpdated(Landroid/app/Activity;)V
    .locals 2

    .line 178
    if-nez p0, :cond_0

    .line 179
    return-void

    .line 182
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersionCode(Landroid/content/Context;)I

    move-result v0

    .line 183
    if-lez v0, :cond_2

    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeenVersion(Landroid/content/Context;)I

    move-result v1

    if-ne v1, v0, :cond_1

    goto :goto_0

    .line 186
    :cond_1
    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->setSeenVersion(Landroid/content/Context;I)V

    .line 188
    invoke-static {p0}, Lcom/ache/replay/Changelog;->showLatest(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_1

    .line 184
    :cond_2
    :goto_0
    return-void

    .line 189
    :catchall_0
    move-exception p0

    .line 191
    :goto_1
    return-void
.end method

.method static showLatest(Landroid/app/Activity;)V
    .locals 2

    .line 169
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/ache/replay/Changelog;->showRange(Landroid/app/Activity;II)V

    .line 170
    return-void
.end method

.method private static showRange(Landroid/app/Activity;II)V
    .locals 9

    .line 275
    if-eqz p0, :cond_3

    if-ltz p1, :cond_3

    sget-object v0, Lcom/ache/replay/Changelog;->ALL:[[[Ljava/lang/String;

    array-length v1, v0

    if-lt p1, v1, :cond_0

    goto/16 :goto_3

    .line 279
    :cond_0
    :try_start_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 280
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 281
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 282
    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 281
    invoke-virtual {v1, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 284
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 285
    const-string v4, "\u66f4\u65b0\u516c\u544a"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 287
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 291
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 294
    array-length v0, v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 295
    move v0, p1

    :goto_0
    if-ge v0, p2, :cond_2

    .line 296
    sget-object v7, Lcom/ache/replay/Changelog;->ALL:[[[Ljava/lang/String;

    aget-object v7, v7, v0

    if-ne v0, p1, :cond_1

    move v8, v2

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    invoke-static {p0, v5, v7, v8}, Lcom/ache/replay/Changelog;->renderVersion(Landroid/app/Activity;Landroid/widget/LinearLayout;[[Ljava/lang/String;Z)V

    .line 295
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 298
    :cond_2
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 299
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 300
    invoke-static {p0}, Lcom/ache/replay/Changelog;->scrollHeight(Landroid/app/Activity;)I

    move-result p2

    invoke-direct {p1, v4, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 301
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 302
    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 305
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u77e5\u9053\u4e86"

    const/4 p2, 0x0

    move-object v0, p2

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 306
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 307
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 309
    invoke-static {p0}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    goto :goto_2

    .line 310
    :catchall_0
    move-exception p0

    .line 312
    :goto_2
    return-void

    .line 276
    :cond_3
    :goto_3
    return-void
.end method

.method static showVersion(Landroid/app/Activity;I)V
    .locals 1

    .line 195
    add-int/lit8 v0, p1, 0x1

    invoke-static {p0, p1, v0}, Lcom/ache/replay/Changelog;->showRange(Landroid/app/Activity;II)V

    .line 196
    return-void
.end method

.method private static versionRow(Landroid/app/Activity;[[Ljava/lang/String;Z)Landroid/widget/LinearLayout;
    .locals 11

    .line 352
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 354
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 355
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 356
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 355
    invoke-virtual {v0, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 357
    const v4, 0xfffffff

    invoke-static {p0, v3, v4}, Lcom/ache/replay/Hos4;->liquid(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 359
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 360
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 365
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 366
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 367
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "v"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, p1, v1

    aget-object v7, v7, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 369
    const/4 v6, -0x1

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 370
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 371
    const/4 v2, -0x2

    if-eqz p2, :cond_0

    .line 372
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 373
    const-string v6, "\u5f53\u524d"

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    const/high16 v6, 0x41280000    # 10.5f

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 375
    sget v6, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 376
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 377
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 376
    invoke-virtual {p2, v7, v9, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 378
    const v7, -0x39173777

    const v8, 0x3f19999a    # 0.6f

    const v9, 0x2effe3b8

    invoke-static {p0, v9, v7, v8}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {p2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 380
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 381
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 382
    invoke-virtual {v5, p2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    :cond_0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 387
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 388
    invoke-static {p0, p1}, Lcom/ache/replay/Changelog;->versionSummary(Landroid/app/Activity;[[Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 390
    const p1, -0x655e56

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 391
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 392
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 393
    invoke-virtual {v4, p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 398
    const-string v1, "\u203a"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 400
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 403
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 406
    return-object v0
.end method

.method private static versionSummary(Landroid/app/Activity;[[Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 3

    .line 411
    new-instance p0, Landroid/text/SpannableStringBuilder;

    invoke-direct {p0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 412
    const/4 v0, 0x0

    aget-object v0, p1, v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 413
    const-string v0, "\u65b0\u589e"

    invoke-static {p1, v0}, Lcom/ache/replay/Changelog;->countOf([[Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sget v2, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-static {p0, v0, v1, v2}, Lcom/ache/replay/Changelog;->appendCount(Landroid/text/SpannableStringBuilder;Ljava/lang/String;II)V

    .line 414
    const-string v0, "\u4fee\u590d"

    invoke-static {p1, v0}, Lcom/ache/replay/Changelog;->countOf([[Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const v2, -0x941a58

    invoke-static {p0, v0, v1, v2}, Lcom/ache/replay/Changelog;->appendCount(Landroid/text/SpannableStringBuilder;Ljava/lang/String;II)V

    .line 415
    const-string v0, "\u5220\u9664"

    invoke-static {p1, v0}, Lcom/ache/replay/Changelog;->countOf([[Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const v1, -0x848e

    invoke-static {p0, v0, p1, v1}, Lcom/ache/replay/Changelog;->appendCount(Landroid/text/SpannableStringBuilder;Ljava/lang/String;II)V

    .line 416
    return-object p0
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 459
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
