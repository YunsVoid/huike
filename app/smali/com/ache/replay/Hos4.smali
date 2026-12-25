.class public final Lcom/ache/replay/Hos4;
.super Ljava/lang/Object;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/Hos4$GlowView;,
        Lcom/ache/replay/Hos4$GlowBlob;,
        Lcom/ache/replay/Hos4$GlowLayer;,
        Lcom/ache/replay/Hos4$Spring;,
        Lcom/ache/replay/Hos4$RingDot;,
        Lcom/ache/replay/Hos4$SlideBar;,
        Lcom/ache/replay/Hos4$Segmented;,
        Lcom/ache/replay/Hos4$DragPick;
    }
.end annotation


# static fields
.field public static ACCENT:I

.field public static final BG:I = -0xd5e0e6

.field public static final BG_2:I = -0xc5d3dc

.field public static final COOLAPK_URL:Ljava/lang/String; = "https://qm.qq.com/q/uchzisa2iI"

.field public static final CREDIT:Ljava/lang/String; = "\u514d\u8d39\u8f6f\u4ef6\uff0c\u7981\u6b62\u8f6c\u8f7d\u6536\u8d39\u55b5"

.field public static final DIVIDER:I = 0x29ffffff

.field public static final GLASS_FILL:I = -0xdcd8d2

.field public static final GLASS_FILL_INNER:I = -0xd1ccc5

.field public static final GLASS_FILL_SOFT:I = -0xe6e3e0

.field public static final GLASS_FILL_STRONG:I = -0xdcd8d2

.field public static final GLASS_STROKE:I = 0x0

.field public static final GLASS_STROKE_INNER:I = 0x0

.field public static final GLASS_STROKE_SOFT:I = 0x0

.field public static final GOLD_DEEP:I = -0x476d53

.field public static final GOLD_LIGHT:I = -0xe1a00

.field public static final GREEN:I = -0x941a58

.field public static final HINT:I = -0x655e56

.field public static final LG_FILL:I = -0xdcd8d2

.field public static final LG_FILL_ACTIVE:I = 0x2effe3b8

.field public static final LG_FILL_SOFT:I = 0xfffffff

.field public static final LG_FILL_STRONG:I = 0x1cffffff

.field public static final LG_RIM_BOTTOM:I = 0x0

.field public static final LG_RIM_BOT_GOLD:I = 0x2ee8c889

.field public static final LG_RIM_TOP:I = 0x0

.field public static final LG_RIM_TOP_GOLD:I = -0x39173777

.field public static final ON_GOLD:I = -0xd5deec

.field public static final PURPLE:I = -0x859c38

.field public static final RED:I = -0x848e

.field public static final SPRING_DRAG:Landroid/view/animation/Interpolator;

.field public static final SPRING_MOVE:Landroid/view/animation/Interpolator;

.field public static final SPRING_PEAK_OVER:F = 0.247f

.field public static final SPRING_POP:Landroid/view/animation/Interpolator;

.field public static final SUB:I = -0x655e56

.field public static final TXT:I = -0x1

.field public static TXT_ACCENT:I

.field public static final WARN:I = -0x3695


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 64
    sget v0, Lcom/ache/replay/M3;->primary:I

    sput v0, Lcom/ache/replay/Hos4;->ACCENT:I

    .line 87
    sget v0, Lcom/ache/replay/M3;->primary:I

    sput v0, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    .line 89
    new-instance v0, Lcom/ache/replay/Hos4$Spring;

    const v1, 0x40866666    # 4.2f

    const v2, 0x4116cbe4

    invoke-direct {v0, v1, v2}, Lcom/ache/replay/Hos4$Spring;-><init>(FF)V

    sput-object v0, Lcom/ache/replay/Hos4;->SPRING_MOVE:Landroid/view/animation/Interpolator;

    .line 90
    new-instance v0, Lcom/ache/replay/Hos4$Spring;

    const v1, 0x40c66666    # 6.2f

    const v2, 0x40fb53d1

    invoke-direct {v0, v1, v2}, Lcom/ache/replay/Hos4$Spring;-><init>(FF)V

    sput-object v0, Lcom/ache/replay/Hos4;->SPRING_DRAG:Landroid/view/animation/Interpolator;

    .line 91
    new-instance v0, Lcom/ache/replay/Hos4$Spring;

    const v1, 0x4111c518

    const/4 v2, 0x1

    const v3, 0x40933333    # 4.6f

    invoke-direct {v0, v3, v1, v2}, Lcom/ache/replay/Hos4$Spring;-><init>(FFZ)V

    sput-object v0, Lcom/ache/replay/Hos4;->SPRING_POP:Landroid/view/animation/Interpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 2236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2237
    return-void
.end method

.method static synthetic access$300(Landroid/view/View;FF)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2}, Lcom/ache/replay/Hos4;->touchGlass(Landroid/view/View;FF)V

    return-void
.end method

.method public static actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 7

    .line 2061
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2062
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2063
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2064
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2065
    sget v3, Lcom/ache/replay/Appearance;->card:I

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {p0, v3, v1, v4}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2066
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2067
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2068
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2069
    const/4 p1, -0x1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2070
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {p1, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2071
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 2072
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2073
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2074
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2075
    sget p2, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2076
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2078
    :cond_0
    if-eqz p3, :cond_1

    .line 2079
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2080
    const-string p2, "\u203a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2081
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2082
    const p2, 0xffd8ccd2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2083
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2084
    const/high16 p3, 0x41200000    # 10.0f

    invoke-static {p0, p3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2085
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2087
    :cond_1
    if-eqz p4, :cond_2

    .line 2088
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2090
    :cond_2
    return-object v0
.end method

.method public static actionRowLiquid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 6

    .line 637
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 638
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 639
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 640
    const/high16 v2, 0x42800000    # 64.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 641
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 642
    const v3, -0xe6e3e0

    invoke-static {p0, v2, v3}, Lcom/ache/replay/Hos4;->m3Filled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 643
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 644
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 645
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 646
    const p1, -0x26221e

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 647
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {p1, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 649
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 650
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 652
    sget p2, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    :cond_0
    if-eqz p3, :cond_1

    .line 656
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 657
    const-string p2, "\u203a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 658
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 659
    const p2, 0xffd8ccd2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 660
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 661
    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {p0, p3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 662
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 664
    :cond_1
    if-eqz p4, :cond_2

    .line 665
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 667
    :cond_2
    return-object v0
.end method

.method public static alive(Landroid/view/View;)V
    .locals 1

    .line 1219
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 1220
    instance-of v0, p0, Lcom/ache/replay/LiquidGlassDrawable;

    if-eqz v0, :cond_0

    .line 1221
    check-cast p0, Lcom/ache/replay/LiquidGlassDrawable;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/LiquidGlassDrawable;->setAlive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1224
    :cond_0
    goto :goto_0

    .line 1223
    :catchall_0
    move-exception p0

    .line 1225
    :goto_0
    return-void
.end method

.method public static animateChip(Landroid/widget/TextView;ZF)V
    .locals 3

    .line 1292
    if-nez p0, :cond_0

    .line 1293
    return-void

    .line 1295
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 1296
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 1297
    sget v1, Lcom/ache/replay/Hos4;->ACCENT:I

    const/4 v2, 0x0

    invoke-static {p2, v1, v0, v2}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_0

    .line 1299
    :cond_1
    sget v1, Lcom/ache/replay/Appearance;->card:I

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {p2, v1, v0, v2}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 1301
    :goto_0
    const/16 v0, 0xdc

    invoke-static {p0, p2, v0}, Lcom/ache/replay/Hos4;->morphBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V

    .line 1302
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p2

    .line 1304
    const/4 v0, -0x1

    if-eq p2, v0, :cond_2

    .line 1305
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1306
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1307
    new-instance v1, Lcom/ache/replay/Hos4$9;

    invoke-direct {v1, p0, p2}, Lcom/ache/replay/Hos4$9;-><init>(Landroid/widget/TextView;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1315
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1317
    :cond_2
    if-eqz p1, :cond_3

    .line 1318
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1319
    const p1, 0x3f6e147b    # 0.93f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1320
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1321
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0x154

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const/high16 p2, 0x40400000    # 3.0f

    invoke-direct {p1, p2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1323
    :cond_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static animateChipGroup(Ljava/util/List;[IIF)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;[IIF)V"
        }
    .end annotation

    .line 1989
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    .line 1992
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1993
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 1994
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    aget v4, p1, v2

    if-ne v4, p2, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-static {v3, v4, p3}, Lcom/ache/replay/Hos4;->animateChip(Landroid/widget/TextView;ZF)V

    .line 1993
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1996
    :cond_2
    return-void

    .line 1990
    :cond_3
    :goto_2
    return-void
.end method

.method public static animateChipGroup(Ljava/util/List;[ZZF)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;[ZZF)V"
        }
    .end annotation

    .line 1999
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    .line 2002
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2003
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 2004
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    aget-boolean v4, p1, v2

    if-ne v4, p2, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-static {v3, v4, p3}, Lcom/ache/replay/Hos4;->animateChip(Landroid/widget/TextView;ZF)V

    .line 2003
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2006
    :cond_2
    return-void

    .line 2000
    :cond_3
    :goto_2
    return-void
.end method

.method public static animateTextColor(Landroid/widget/TextView;I)V
    .locals 4

    .line 1327
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 1330
    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 1331
    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1332
    new-instance v2, Lcom/ache/replay/Hos4$10;

    invoke-direct {v2, p0, v0, p1}, Lcom/ache/replay/Hos4$10;-><init>(Landroid/widget/TextView;II)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1340
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 1341
    return-void

    .line 1328
    :cond_1
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static anticipate(FFFF)F
    .locals 3

    .line 1109
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p2, v0

    if-gtz v1, :cond_0

    .line 1110
    return p0

    .line 1112
    :cond_0
    const p0, 0x3e051eb8    # 0.13f

    cmpg-float v1, p1, p0

    if-gez v1, :cond_1

    .line 1113
    div-float/2addr p3, p2

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    neg-float p2, p2

    div-float/2addr p1, p0

    float-to-double p0, p1

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    mul-float/2addr p2, p0

    return p2

    .line 1115
    :cond_1
    sub-float/2addr p1, p0

    const p0, 0x3f5eb852    # 0.87f

    div-float/2addr p1, p0

    float-to-double p0, p1

    .line 1116
    const-wide p2, -0x3fef333333333333L    # -4.2

    mul-double/2addr p2, p0

    invoke-static {p2, p3}, Ljava/lang/Math;->exp(D)D

    move-result-wide p2

    const-wide v1, 0x4022d97c7f3321d2L    # 9.42477796076938

    mul-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    mul-double/2addr p2, p0

    double-to-float p0, p2

    sub-float/2addr v0, p0

    return v0
.end method

.method public static blur(Landroid/view/View;F)V
    .locals 2

    .line 747
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    .line 748
    return-void

    .line 751
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 752
    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p1, p1, v0}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 754
    goto :goto_0

    .line 753
    :catchall_0
    move-exception p0

    .line 755
    :goto_0
    return-void
.end method

.method private static boostAlpha(IF)I
    .locals 2

    .line 499
    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 500
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static breathe(Landroid/view/View;I)V
    .locals 3

    .line 1246
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "alpha"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1247
    int-to-long v1, p1

    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1248
    invoke-virtual {p0, v0}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1249
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1250
    new-instance p1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1251
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1252
    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static cappedOvershoot(FFF)F
    .locals 3

    .line 1139
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, p0, v0

    .line 1140
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p2, p0

    const p0, 0x3e7ced91    # 0.247f

    div-float/2addr p2, p0

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    mul-float/2addr v1, p0

    add-float p0, v1, v0

    :goto_0
    return p0
.end method

.method public static card(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 2

    .line 2104
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2105
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2106
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->m3Glass(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2107
    return-object v0
.end method

.method public static cascade(Landroid/view/ViewGroup;II)V
    .locals 1

    .line 1261
    new-instance v0, Lcom/ache/replay/Hos4$8;

    invoke-direct {v0, p0, p1, p2}, Lcom/ache/replay/Hos4$8;-><init>(Landroid/view/ViewGroup;II)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 1276
    return-void
.end method

.method public static contentWidth(Landroid/content/Context;II)I
    .locals 1

    .line 1005
    invoke-static {p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v0

    mul-int/lit8 p2, p2, 0x2

    sub-int/2addr v0, p2

    if-le v0, p1, :cond_0

    .line 1006
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0

    .line 1008
    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static credit(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 1

    .line 868
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 869
    const-string p0, "回刻 · 免费使用"

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 870
    const/high16 p0, 0x41300000    # 11.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 871
    const p0, 0xffd8ccd2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 872
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 873
    const p0, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 874
    return-object v0
.end method

.method public static decorGlow(Landroid/content/Context;IIF)Landroid/view/View;
    .locals 1

    .line 758
    new-instance v0, Lcom/ache/replay/Hos4$GlowBlob;

    int-to-float p2, p2

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-direct {v0, p0, p1, p2}, Lcom/ache/replay/Hos4$GlowBlob;-><init>(Landroid/content/Context;II)V

    .line 759
    invoke-static {v0, p3}, Lcom/ache/replay/Hos4;->blur(Landroid/view/View;F)V

    .line 760
    return-object v0
.end method

.method public static divider(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    .line 2094
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2095
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2096
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2097
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2098
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2099
    const p0, 0x29ffffff

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2100
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 1

    .line 94
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V
    .locals 4

    .line 1012
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 1013
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 1014
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 1015
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 1016
    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    goto :goto_0

    .line 1018
    :cond_0
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x700

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1020
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    .line 1022
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1023
    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 1024
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1026
    goto :goto_1

    .line 1025
    :catchall_0
    move-exception p0

    .line 1028
    :cond_1
    :goto_1
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    .line 1029
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 1030
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    .line 1031
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    .line 1032
    new-instance v3, Lcom/ache/replay/Hos4$3;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/ache/replay/Hos4$3;-><init>(IIII)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 1049
    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    .line 1050
    return-void
.end method

.method public static enter(Landroid/view/View;I)V
    .locals 3

    .line 1255
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1256
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 1257
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1258
    return-void
.end method

.method public static expand(Landroid/view/View;ZI)V
    .locals 2

    .line 2009
    if-nez p0, :cond_0

    .line 2010
    return-void

    .line 2012
    :cond_0
    const/high16 v0, 0x41000000    # 8.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 2013
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2014
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2015
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 2016
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    int-to-long p1, p2

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2017
    return-void

    .line 2019
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/ache/replay/Hos4$11;

    invoke-direct {p2, p0}, Lcom/ache/replay/Hos4$11;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2024
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2025
    return-void
.end method

.method private static fadeAlpha(IF)I
    .locals 1

    .line 504
    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    const/16 v0, 0x8

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 505
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static flash(Landroid/view/View;)V
    .locals 3

    .line 1144
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1145
    new-instance v0, Lcom/ache/replay/Hos4$5;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$5;-><init>(Landroid/view/View;)V

    const-wide/16 v1, 0xa0

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1151
    return-void
.end method

.method public static glass(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 466
    sget v0, Lcom/ache/replay/Appearance;->card:I

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 471
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    .line 472
    const p1, 0x3fc66666    # 1.55f

    invoke-static {p3, p1}, Lcom/ache/replay/Hos4;->boostAlpha(IF)I

    move-result v3

    const p1, 0x3e99999a    # 0.3f

    invoke-static {p3, p1}, Lcom/ache/replay/Hos4;->fadeAlpha(IF)I

    move-result v4

    .line 473
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    move v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 471
    return-object v7
.end method

.method public static glassSelected(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 477
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    sget v2, Lcom/ache/replay/M3;->primaryContainer:I

    sget v3, Lcom/ache/replay/M3;->primary:I

    const/4 v4, 0x0

    .line 478
    const p1, 0x3f99999a    # 1.2f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 477
    return-object v7
.end method

.method public static glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
.locals 1
    invoke-static {p0}, Lcom/ache/replay/Hos4;->styleGlassDialog(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    move-result-object v0
    return-object v0
.end method

.method private static clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V
    .locals 3
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "android"
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :done
    return-void
.end method

# Invalidate only: drawable roles refresh on draw, including layers/ripples.
.method public static refreshGlass(Landroid/view/View;)V
    .locals 3
    if-eqz p0, :done
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :done
    check-cast p0, Landroid/view/ViewGroup;
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static {v2}, Lcom/ache/replay/Hos4;->refreshGlass(Landroid/view/View;)V
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

.method private static styleGlassDialog(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 4

    .line 706
    if-nez p0, :cond_0

    .line 707
    const/4 p0, 0x0

    return-object p0

    .line 710
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 711
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 712
    if-eqz v1, :cond_1

    .line 713
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->liquidPanel(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x3e99999a
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V
    const-string v2, "parentPanel"
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V
    const-string v2, "topPanel"
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V
    const-string v2, "contentPanel"
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V
    const-string v2, "buttonPanel"
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V
    const-string v2, "customPanel"
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->clearDialogPanel(Landroid/app/AlertDialog;Ljava/lang/String;)V

    .line 714
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 715
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 718
    :cond_1
    const v1, 0x102000b

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 719
    const v2, 0xffd8ccd2

    if-eqz v1, :cond_2

    .line 720
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 721
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 723
    :cond_2
    const v0, 0x1020016

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 724
    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 725
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 726
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 729
    :cond_3
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 730
    if-eqz v0, :cond_4

    .line 731
    sget v1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 733
    :cond_4
    const/4 v0, -0x2

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 734
    if-eqz v0, :cond_5

    .line 735
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 737
    :cond_5
    const/4 v0, -0x3

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 738
    if-eqz v0, :cond_6

    .line 739
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 742
    :cond_6
    goto :goto_0

    .line 741
    :catchall_0
    move-exception v0

    .line 743
    :goto_0
    return-object p0
.end method

.method public static glowBackground(Landroid/content/Context;)Landroid/view/View;
    .locals 5

    invoke-static {p0}, Lcom/ache/replay/Appearance;->init(Landroid/content/Context;)V
    new-instance v0, Lcom/ache/replay/BackgroundView;
    invoke-direct {v0, p0}, Lcom/ache/replay/BackgroundView;-><init>(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/ache/replay/Appearance;->darken(Landroid/widget/ImageView;)V
    return-object v0
.end method

.method private static legacyBackground(Landroid/content/Context;)Landroid/view/View;
    .locals 5

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgImageUri(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bg"

    const-string p0, "drawable"

    invoke-virtual {v2, v4, p0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object v0

    :cond_0
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    return-object v0
.end method

.method public static glowCardContent(Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 4

    .line 2162
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2163
    return-object v1

    .line 2165
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 2166
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 2167
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2168
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_1

    .line 2169
    check-cast v2, Landroid/widget/LinearLayout;

    return-object v2

    .line 2166
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2172
    :cond_2
    return-object v1
.end method

.method public static goldButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1
    const v0, 0x4479c000
    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->liquidGold(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method private static legacyGoldButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 678
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xe1a00

    const v3, -0x476d53

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 680
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 681
    const v1, 0x4479c000    # 999.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 682
    return-object v0
.end method

.method public static groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 2049
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2050
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2053
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2054
    const p1, 0xffd8ccd2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2055
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2056
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2057
    return-object v0
.end method

.method public static isLandscape(Landroid/content/Context;)Z
    .locals 1

    .line 860
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isTablet(Landroid/content/Context;)Z
    .locals 1

    .line 791
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p0, p0, 0xf

    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isTwoPane(Landroid/content/Context;)Z
    .locals 1

    .line 796
    invoke-static {p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x258

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static jelly(FFFF)F
    .locals 3

    .line 1098
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    .line 1099
    const/4 p0, 0x0

    return p0

    .line 1101
    :cond_0
    const v1, 0x3df5c28f    # 0.12f

    cmpl-float v2, p0, v1

    if-ltz v2, :cond_1

    .line 1102
    sub-float/2addr p0, v1

    const p1, 0x3f6147ae    # 0.88f

    div-float/2addr p0, p1

    sub-float/2addr p0, v0

    .line 1103
    add-float p1, p3, v0

    mul-float/2addr p1, p0

    mul-float/2addr p1, p0

    mul-float/2addr p1, p0

    add-float/2addr p1, v0

    mul-float/2addr p3, p0

    mul-float/2addr p3, p0

    add-float/2addr p1, p3

    return p1

    .line 1105
    :cond_1
    div-float/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    neg-float p1, p1

    div-float/2addr p0, v1

    float-to-double p2, p0

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    double-to-float p0, p2

    mul-float/2addr p1, p0

    return p1
.end method

.method public static lightUp(Landroid/view/View;Z)V
    .locals 4

    .line 1229
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 1230
    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_4

    .line 1231
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 1232
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/16 v1, 0xff

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    aput v3, v0, v2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    const/4 v2, 0x1

    aput v1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1233
    if-eqz p1, :cond_2

    const-wide/16 v1, 0x78

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0x230

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1234
    if-eqz p1, :cond_3

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    goto :goto_3

    :cond_3
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    const v1, 0x4019999a    # 2.4f

    invoke-direct {p1, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    :goto_3
    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1235
    new-instance p1, Lcom/ache/replay/Hos4$7;

    invoke-direct {p1, p0}, Lcom/ache/replay/Hos4$7;-><init>(Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1241
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1243
    :cond_4
    return-void
.end method

.method public static liquid(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 559
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    sget v2, Lcom/ache/replay/Appearance;->card:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 560
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 559
    return-object v7
.end method

.method public static liquid(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 564
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 565
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    move v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 564
    return-object v7
.end method

.method public static liquidGold(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 672
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    sget v2, Lcom/ache/replay/M3;->primaryContainer:I

    sget v3, Lcom/ache/replay/M3;->primary:I

    const/4 v4, 0x0

    .line 673
    const p1, 0x3f99999a    # 1.2f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 672
    return-object v7
.end method

.method public static liquidLifted(Landroid/content/Context;FF)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 570
    sget v0, Lcom/ache/replay/Appearance;->card:I

    invoke-static {p0, p1, p2, v0}, Lcom/ache/replay/Hos4;->liquidLifted(Landroid/content/Context;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static liquidLifted(Landroid/content/Context;FFI)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 574
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 575
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float v6, p0

    move-object v0, v7

    move v2, p3

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 574
    return-object v7
.end method

.method public static liquidLiftedGold(Landroid/content/Context;FF)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 580
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    sget v2, Lcom/ache/replay/M3;->primaryContainer:I

    sget v3, Lcom/ache/replay/M3;->primary:I

    const/4 v4, 0x0

    .line 581
    const p1, 0x3f99999a    # 1.2f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float v6, p0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 580
    return-object v7
.end method

.method public static liquidPanel(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 691
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v1, p1

    sget v2, Lcom/ache/replay/Appearance;->surface:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 692
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 691
    return-object v7
.end method

.method public static m3Filled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 1
    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result p1
    int-to-float p1, p1
    new-instance v0, Lcom/ache/replay/GlassDrawable;
    invoke-direct {v0, p1, p2}, Lcom/ache/replay/GlassDrawable;-><init>(FI)V
    return-object v0
.end method

.method private static legacyFilled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 551
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 552
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 553
    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 554
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 555
    return-object v0
.end method

.method public static m3Glass(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 542
    sget v0, Lcom/ache/replay/Appearance;->card:I

    invoke-static {p0, p1, v0}, Lcom/ache/replay/Hos4;->m3Filled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static m3Glass(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 547
    invoke-static {p0, p1, p2}, Lcom/ache/replay/Hos4;->m3Filled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static m3List(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 3

    .line 593
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 594
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 595
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->m3Glass(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 596
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 597
    return-object v0
.end method

.method public static m3NavRail(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 14

    .line 805
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 806
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 807
    const v2, -0xe6e3e0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 809
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 811
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 812
    sget v3, Lcom/ache/replay/R$string;->app_name:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 813
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 814
    const v4, -0x26221e

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 815
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 816
    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v2, v6, v8, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 819
    const-string v2, "\u9996\u9875"

    const-string v6, "com.ache.replay.MainActivity"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v2

    const-string v6, "\u5f55\u5236\u8bbe\u7f6e"

    const-string v7, "com.ache.replay.RecSettingsActivity"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "回放库"

    const-string v9, "com.ache.replay.GalleryActivity"

    filled-new-array {v7, v9}, [Ljava/lang/String;

    move-result-object v7

    const-string v9, "\u5916\u89c2\u4e0e\u63d0\u9192"

    const-string v10, "com.ache.replay.SettingsActivity"

    filled-new-array {v9, v10}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array {v2, v6, v7, v9}, [[Ljava/lang/String;

    move-result-object v2

    .line 825
    move v6, v8

    :goto_0
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    .line 826
    aget-object v7, v2, v6

    aget-object v9, v7, v1

    .line 827
    aget-object v7, v7, v8

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 828
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 829
    aget-object v11, v2, v6

    aget-object v11, v11, v8

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 831
    if-eqz v7, :cond_0

    move v11, v4

    goto :goto_1

    :cond_0
    const v11, 0xffd8ccd2

    :goto_1
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 832
    const/16 v11, 0x13

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 833
    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {p0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v12, v8, v11, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 834
    if-eqz v7, :cond_1

    .line 837
    const v11, 0x4479c000    # 999.0f

    sget v12, Lcom/ache/replay/M3;->primaryContainer:I

    invoke-static {p0, v11, v12}, Lcom/ache/replay/Hos4;->m3Filled(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 838
    const v11, -0xf1ebe6

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 839
    invoke-virtual {v10, v5, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 841
    :cond_1
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42300000    # 44.0f

    invoke-static {p0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 842
    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {p0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 843
    invoke-virtual {v0, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 844
    if-nez v7, :cond_2

    .line 845
    new-instance v7, Lcom/ache/replay/Hos4$2;

    invoke-direct {v7, p0, v9}, Lcom/ache/replay/Hos4$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 825
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 856
    :cond_3
    return-object v0
.end method

.method public static m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 605
    new-instance v0, Lcom/ache/replay/Hos4$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$1;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 993
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 994
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 995
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 996
    const p1, 0xffd8ccd2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 997
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 998
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 999
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1000
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1001
    return-object v0
.end method

.method public static morphBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
    .locals 2

    .line 1279
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1280
    if-nez v0, :cond_0

    .line 1281
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1282
    return-void

    .line 1284
    :cond_0
    new-instance v1, Landroid/graphics/drawable/TransitionDrawable;

    filled-new-array {v0, p1}, [Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 1285
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/TransitionDrawable;->setCrossFadeEnabled(Z)V

    .line 1286
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1287
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    .line 1288
    return-void
.end method

.method public static pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 486
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    const v1, 0x4479c000    # 999.0f

    goto :cond_0

    .line 487
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 488
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 489
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 490
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p2, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 491
    return-object p2

    .line 493
    :cond_0
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v1, v0

    .line 494
    const v0, 0x3fd9999a    # 1.7f

    invoke-static {p2, v0}, Lcom/ache/replay/Hos4;->boostAlpha(IF)I

    move-result v3

    const/high16 v0, 0x3e800000    # 0.25f

    invoke-static {p2, v0}, Lcom/ache/replay/Hos4;->fadeAlpha(IF)I

    move-result v4

    .line 495
    invoke-static {p0, p3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    move v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 493
    return-object v7
.end method

.method public static pop(Landroid/view/View;FZ)V
    .locals 3

    .line 1120
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 1121
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 1122
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1123
    const-wide/16 v1, 0x21c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1124
    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_POP:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1125
    new-instance v1, Lcom/ache/replay/Hos4$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/ache/replay/Hos4$4;-><init>(Landroid/view/View;FZ)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1135
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1136
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static press(Landroid/view/View;)V
    .locals 0
    invoke-static {p0}, Lcom/ache/replay/PageMotion;->press(Landroid/view/View;)V
    return-void
.end method

.method public static primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 513
    new-instance v7, Lcom/ache/replay/LiquidGlassDrawable;

    const v0, 0x4479c000    # 999.0f

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v1, v0

    sget v2, Lcom/ache/replay/M3;->primaryContainer:I

    sget v3, Lcom/ache/replay/M3;->primary:I

    const/4 v4, 0x0

    .line 514
    const v0, 0x3f99999a    # 1.2f

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/ache/replay/LiquidGlassDrawable;-><init>(FIIIFF)V

    .line 513
    return-object v7
.end method

.method public static requestMaxRefreshRate(Landroid/app/Activity;)V
    .locals 7

    .line 2217
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 2218
    invoke-virtual {p0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 2219
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    .line 2220
    if-eqz v1, :cond_2

    array-length v2, v1

    if-eqz v2, :cond_2

    .line 2221
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v0

    .line 2222
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 2223
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_0

    .line 2224
    move-object v0, v4

    .line 2222
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2227
    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 2228
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 2229
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 2230
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2233
    :cond_2
    goto :goto_1

    .line 2232
    :catchall_0
    move-exception p0

    .line 2234
    :goto_1
    return-void
.end method

.method public static ripple(Landroid/view/View;F)V
    .locals 7

    .line 1059
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1060
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1061
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1062
    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1063
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1064
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1065
    const v4, 0xffffff

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1066
    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1067
    const p1, 0x3fb33333    # 1.4f

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v4, -0x918

    invoke-virtual {v2, p1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1068
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 1069
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/graphics/drawable/Drawable;

    aput-object v2, v4, v3

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const v5, 0x3dffffff    # 0.12499999f

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    aput-object v3, v4, v0

    invoke-direct {p1, v4}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1070
    invoke-virtual {p0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1072
    goto :goto_0

    .line 1071
    :catchall_0
    move-exception p0

    .line 1073
    :goto_0
    return-void
.end method

.method public static screenWidthDp(Landroid/content/Context;)I
    .locals 0

    .line 864
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->screenWidthDp:I

    return p0
.end method

.method public static subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 2040
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2041
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2042
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2043
    const p1, 0xffd8ccd2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2044
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2045
    return-object v0
.end method

.method public static tappable(Landroid/view/View;F)V
    .locals 0

    .line 1053
    invoke-static {p0, p1}, Lcom/ache/replay/PressHighlight;->install(Landroid/view/View;F)V

    .line 1054
    invoke-static {p0}, Lcom/ache/replay/Hos4;->press(Landroid/view/View;)V

    .line 1055
    return-void
.end method

.method public static title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 2028
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2029
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2031
    const/high16 p1, 0x41d80000    # 27.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2032
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2035
    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2036
    return-object v0
.end method

.method private static touchGlass(Landroid/view/View;FF)V
    .locals 2

    .line 1205
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1206
    instance-of v1, v0, Lcom/ache/replay/LiquidGlassDrawable;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_0

    .line 1207
    check-cast v0, Lcom/ache/replay/LiquidGlassDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    invoke-virtual {v0, p1, p2}, Lcom/ache/replay/LiquidGlassDrawable;->setTouch(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1210
    :cond_0
    goto :goto_0

    .line 1209
    :catchall_0
    move-exception p0

    .line 1211
    :goto_0
    return-void
.end method

.method public static twoLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 3

    .line 984
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 987
    :cond_0
    new-instance v0, Landroid/text/SpannableString;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 988
    new-instance p1, Landroid/text/style/RelativeSizeSpan;

    const v1, 0x3f47ae14    # 0.78f

    invoke-direct {p1, v1}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v1

    const/16 v2, 0x21

    invoke-virtual {v0, p1, p0, v1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 989
    return-object v0

    .line 985
    :cond_1
    :goto_0
    return-object p0
.end method
