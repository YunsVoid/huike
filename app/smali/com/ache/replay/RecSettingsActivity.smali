.class public Lcom/ache/replay/RecSettingsActivity;
.super Landroid/app/Activity;
.source "RecSettingsActivity.java"


# static fields
.field private static sWantedSeconds:I


# instance fields
.field private audioBox:Landroid/widget/LinearLayout;

.field private audioBuilt:Z

.field private audioSeg:Lcom/ache/replay/Hos4$Segmented;

.field private audioTip:Landroid/widget/TextView;

.field private capSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private durAutoClamped:I

.field private durBox:Landroid/widget/LinearLayout;

.field private durBuilt:Z

.field private durSeg:Lcom/ache/replay/Hos4$Segmented;

.field private durSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private durTip:Landroid/widget/TextView;

.field private fpsSeg:Lcom/ache/replay/Hos4$Segmented;

.field private hlBox:Landroid/widget/LinearLayout;

.field private hlBuilt:Z

.field private hlCapSeg:Lcom/ache/replay/Hos4$Segmented;

.field private hlLenSeg:Lcom/ache/replay/Hos4$Segmented;

.field private hlOpts:Landroid/widget/LinearLayout;

.field private hlSeg:Lcom/ache/replay/Hos4$Segmented;

.field private hlSensSeg:Lcom/ache/replay/Hos4$Segmented;

.field private hlTip:Landroid/widget/TextView;

.field private modeSeg:Lcom/ache/replay/Hos4$Segmented;

.field private modeTip:Landroid/widget/TextView;

.field private qualityBox:Landroid/widget/LinearLayout;

.field private qualityBuilt:Z

.field private qualityTip:Landroid/widget/TextView;

.field private resSeg:Lcom/ache/replay/Hos4$Segmented;

.field private scopeBox:Landroid/widget/LinearLayout;

.field private storageBox:Landroid/widget/LinearLayout;

.field private storageBuilt:Z

.field private storageSeg:Lcom/ache/replay/Hos4$Segmented;

.field private storageTip:Landroid/widget/TextView;

.field private tierSeg:Lcom/ache/replay/Hos4$Segmented;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const/4 v0, -0x1

    sput v0, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    return-void
.end method

.method static synthetic access$002(Lcom/ache/replay/RecSettingsActivity;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    return p1
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 15
    sput p0, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    return p0
.end method

.method static synthetic access$200(Lcom/ache/replay/RecSettingsActivity;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->buildScope()V

    return-void
.end method

.method private buildQuality()V
    .locals 8

    .line 175
    iget-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->qualityBuilt:Z

    if-nez v0, :cond_3

    .line 176
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->qualityBuilt:Z

    .line 177
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 178
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 179
    const-string v2, "\u9884\u8bbe"

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 181
    new-instance v3, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v3, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 182
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    sget-object v5, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    array-length v5, v5

    if-ge v4, v5, :cond_0

    .line 183
    nop

    .line 184
    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v6, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    aget-object v6, v6, v4

    iget-object v6, v6, Lcom/ache/replay/Settings$Tier;->name:Ljava/lang/String;

    invoke-static {p0, v2, v4}, Lcom/ache/replay/Settings;->tierParams(Landroid/content/Context;Landroid/util/DisplayMetrics;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/ache/replay/Hos4;->twoLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    new-instance v7, Lcom/ache/replay/RecSettingsActivity$2;

    invoke-direct {v7, p0, v4}, Lcom/ache/replay/RecSettingsActivity$2;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v5, v6, v7}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 182
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 192
    :cond_0
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 193
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    const-string v2, "\u5206\u8fa8\u7387"

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v2, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v2, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 196
    move v2, v3

    :goto_1
    sget-object v4, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    array-length v4, v4

    if-ge v2, v4, :cond_1

    .line 197
    nop

    .line 198
    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v5, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/ache/replay/Settings$Res;->name:Ljava/lang/String;

    new-instance v6, Lcom/ache/replay/RecSettingsActivity$3;

    invoke-direct {v6, p0, v2}, Lcom/ache/replay/RecSettingsActivity$3;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v4, v5, v6}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 196
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 206
    :cond_1
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 207
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    const-string v2, "\u5e27\u7387"

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    new-instance v2, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v2, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 210
    nop

    :goto_2
    sget-object v2, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v2, v2

    if-ge v3, v2, :cond_2

    .line 211
    nop

    .line 212
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v4, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/ache/replay/RecSettingsActivity$4;

    invoke-direct {v5, p0, v3}, Lcom/ache/replay/RecSettingsActivity$4;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v2, v4, v5}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 210
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 220
    :cond_2
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 221
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 223
    iput-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    .line 224
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 225
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    const v4, -0x655e56

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 226
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 227
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 229
    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 230
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    :cond_3
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->refreshQuality()V

    .line 234
    return-void
.end method

.method private buildScope()V
    .locals 7

    .line 482
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->scopeBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 483
    return-void

    .line 485
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 486
    invoke-static {p0}, Lcom/ache/replay/Settings;->getScope(Landroid/content/Context;)I

    move-result v0

    .line 488
    new-instance v1, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v1, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    .line 489
    const-string v2, "\u6574\u4e2a\u5c4f\u5e55"

    const-string v3, "\u5355\u4e2a\u5e94\u7528"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 490
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 491
    nop

    .line 492
    aget-object v5, v2, v4

    new-instance v6, Lcom/ache/replay/RecSettingsActivity$8;

    invoke-direct {v6, p0, v4}, Lcom/ache/replay/RecSettingsActivity$8;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v1, v5, v6}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 490
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 503
    :cond_1
    invoke-virtual {v1}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 504
    invoke-virtual {v1, v0, v3}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 505
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->scopeBox:Landroid/widget/LinearLayout;

    iget-object v1, v1, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 508
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 509
    const v3, -0x655e56

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 510
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 511
    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    .line 512
    const-string v0, "下次开始回录时，在系统弹窗中选择「单个应用」，再选要录的应用。离开该应用或打开通知栏时，录制画面会变黑。没有此选项的系统会使用整屏录制。"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 516
    :cond_2
    const-string v0, "录制整个屏幕，包括切换应用和打开通知栏时的画面。"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    :goto_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 519
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 520
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->scopeBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    return-void
.end method

.method private buildStorage()V
    .locals 5

    .line 705
    iget-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageBuilt:Z

    if-nez v0, :cond_1

    .line 706
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageBuilt:Z

    .line 707
    new-instance v1, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v1, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 708
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/ache/replay/Settings;->STORAGE_LABEL:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 709
    nop

    .line 710
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v3, Lcom/ache/replay/Settings;->STORAGE_LABEL:[Ljava/lang/String;

    aget-object v3, v3, v1

    new-instance v4, Lcom/ache/replay/RecSettingsActivity$14;

    invoke-direct {v4, p0, v1}, Lcom/ache/replay/RecSettingsActivity$14;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v2, v3, v4}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 708
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 719
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v1}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 720
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    const-string v2, "\u81ea\u5b9a\u4e49"

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 722
    new-instance v1, Lcom/ache/replay/Hos4$SlideBar;

    const/16 v2, 0xc8

    invoke-direct {v1, p0, v0, v2}, Lcom/ache/replay/Hos4$SlideBar;-><init>(Landroid/content/Context;II)V

    .line 723
    iput-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->capSlide:Lcom/ache/replay/Hos4$SlideBar;

    .line 724
    const-string v0, " GB"

    invoke-virtual {v1, v0}, Lcom/ache/replay/Hos4$SlideBar;->setSuffix(Ljava/lang/String;)V

    .line 725
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->capSlide:Lcom/ache/replay/Hos4$SlideBar;

    new-instance v1, Lcom/ache/replay/RecSettingsActivity$15;

    invoke-direct {v1, p0}, Lcom/ache/replay/RecSettingsActivity$15;-><init>(Lcom/ache/replay/RecSettingsActivity;)V

    invoke-virtual {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->setOnSlide(Lcom/ache/replay/Hos4$SlideBar$OnSlide;)V

    .line 735
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->capSlide:Lcom/ache/replay/Hos4$SlideBar;

    iget-object v1, v1, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 736
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 737
    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    .line 738
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 739
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    const v2, -0x655e56

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 740
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 741
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 742
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 743
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 745
    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->refreshStorage()V

    .line 746
    return-void
.end method

.method private fmtSize(J)Ljava/lang/String;
    .locals 6

    .line 769
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 770
    const-string p1, "0"

    return-object p1

    .line 772
    :cond_0
    const-wide/32 v0, 0x40000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_2

    .line 773
    long-to-double p1, p1

    const-wide/high16 v0, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p1, v0

    .line 774
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 775
    long-to-double v2, v0

    sub-double v2, p1, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3fa999999999999aL    # 0.05

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " GB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f GB"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 777
    :cond_2
    const-wide/32 v0, 0x100000

    cmp-long v2, p1, v0

    if-ltz v2, :cond_3

    .line 778
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr p1, v0

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " MB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 780
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x400

    div-long/2addr p1, v1

    const-wide/16 v1, 0x1

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " KB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private lpWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 784
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private syncDurSlider()V
    .locals 3

    .line 443
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    if-nez v0, :cond_0

    .line 444
    return-void

    .line 446
    :cond_0
    const/4 v1, 0x5

    invoke-static {p0}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/Hos4$SlideBar;->setRange(II)V

    .line 447
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$SlideBar;->isDragging()Z

    move-result v0

    if-nez v0, :cond_1

    .line 448
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->setValue(I)V

    .line 450
    :cond_1
    return-void
.end method


# virtual methods
.method public buildAudio()V
    .locals 5

    .line 525
    iget-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioBuilt:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 526
    iput-boolean v1, p0, Lcom/ache/replay/RecSettingsActivity;->audioBuilt:Z

    .line 527
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 528
    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/ache/replay/Settings;->AUDIO_LABEL:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 529
    nop

    .line 530
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->audioSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v3, Lcom/ache/replay/Settings;->AUDIO_LABEL:[Ljava/lang/String;

    aget-object v3, v3, v0

    new-instance v4, Lcom/ache/replay/RecSettingsActivity$9;

    invoke-direct {v4, p0, v0}, Lcom/ache/replay/RecSettingsActivity$9;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v2, v3, v4}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 528
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 541
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 542
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->audioSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 543
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 544
    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    .line 545
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 546
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    const v3, -0x655e56

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 547
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 548
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 549
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->audioBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    :cond_1
    invoke-static {p0}, Lcom/ache/replay/Settings;->getAudioMode(Landroid/content/Context;)I

    move-result v0

    .line 552
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->audioSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2, v0, v1}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 553
    if-nez v0, :cond_2

    .line 554
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    const-string v1, "只录游戏声音，不使用麦克风。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 555
    :cond_2
    if-ne v0, v1, :cond_3

    .line 556
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    const-string v1, "只录麦克风，适合录解说。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 558
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->audioTip:Landroid/widget/TextView;

    const-string v1, "同时录游戏和麦克风。若游戏禁止内录，只保留麦克风声音。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    :goto_1
    return-void
.end method

.method public buildDurations()V
    .locals 9

    .line 331
    iget-boolean v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBuilt:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 332
    iput-boolean v2, p0, Lcom/ache/replay/RecSettingsActivity;->durBuilt:Z

    .line 334
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    const-string v3, "缓冲存放位置"

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 336
    move v0, v1

    :goto_0
    sget-object v3, Lcom/ache/replay/Settings;->SM_LABEL:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    .line 337
    nop

    .line 338
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v4, Lcom/ache/replay/Settings;->SM_LABEL:[Ljava/lang/String;

    aget-object v4, v4, v0

    new-instance v5, Lcom/ache/replay/RecSettingsActivity$5;

    invoke-direct {v5, p0, v0}, Lcom/ache/replay/RecSettingsActivity$5;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v3, v4, v5}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 336
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 351
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 352
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v3, v3, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 354
    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->modeTip:Landroid/widget/TextView;

    .line 355
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->modeTip:Landroid/widget/TextView;

    const v4, -0x655e56

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 357
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->modeTip:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v0, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 358
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 359
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 360
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 361
    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/ache/replay/RecSettingsActivity;->modeTip:Landroid/widget/TextView;

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 364
    move v0, v1

    :goto_1
    sget-object v5, Lcom/ache/replay/Settings;->DURATIONS:[I

    array-length v5, v5

    if-ge v0, v5, :cond_1

    .line 365
    sget-object v5, Lcom/ache/replay/Settings;->DURATIONS:[I

    aget v5, v5, v0

    .line 366
    iget-object v6, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "s"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/ache/replay/RecSettingsActivity$6;

    invoke-direct {v8, p0, v5}, Lcom/ache/replay/RecSettingsActivity$6;-><init>(Lcom/ache/replay/RecSettingsActivity;I)V

    invoke-virtual {v6, v7, v8}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 364
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 390
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 391
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v5, v5, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    const-string v5, "\u81ea\u5b9a\u4e49"

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    new-instance v0, Lcom/ache/replay/Hos4$SlideBar;

    const/4 v5, 0x5

    const/4 v6, 0x6

    invoke-direct {v0, p0, v5, v6}, Lcom/ache/replay/Hos4$SlideBar;-><init>(Landroid/content/Context;II)V

    .line 394
    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    .line 395
    const-string v5, " \u79d2"

    invoke-virtual {v0, v5}, Lcom/ache/replay/Hos4$SlideBar;->setSuffix(Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    new-instance v5, Lcom/ache/replay/RecSettingsActivity$7;

    invoke-direct {v5, p0}, Lcom/ache/replay/RecSettingsActivity$7;-><init>(Lcom/ache/replay/RecSettingsActivity;)V

    invoke-virtual {v0, v5}, Lcom/ache/replay/Hos4$SlideBar;->setOnSlide(Lcom/ache/replay/Hos4$SlideBar$OnSlide;)V

    .line 405
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->durSlide:Lcom/ache/replay/Hos4$SlideBar;

    iget-object v5, v5, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 406
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 407
    iput-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    .line 408
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 409
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 410
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 411
    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 412
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    :cond_2
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v0

    .line 415
    invoke-static {p0}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result v3

    .line 416
    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    if-eqz v4, :cond_3

    .line 417
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result v4

    .line 418
    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->modeSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v5, v4, v2}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 419
    iget-object v5, p0, Lcom/ache/replay/RecSettingsActivity;->modeTip:Landroid/widget/TextView;

    sget-object v6, Lcom/ache/replay/Settings;->SM_TIP:[Ljava/lang/String;

    aget-object v4, v6, v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    :cond_3
    move v4, v1

    .line 423
    :goto_2
    sget-object v5, Lcom/ache/replay/Settings;->DURATIONS:[I

    array-length v5, v5

    if-lt v4, v5, :cond_4

    .line 424
    nop

    .line 425
    const/4 v4, -0x1

    goto :goto_3

    .line 426
    :cond_4
    sget-object v5, Lcom/ache/replay/Settings;->DURATIONS:[I

    aget v5, v5, v4

    if-ne v5, v0, :cond_8

    .line 427
    nop

    .line 432
    :goto_3
    if-ltz v4, :cond_5

    .line 433
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0, v4, v2}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 435
    :cond_5
    move v0, v1

    :goto_4
    sget-object v4, Lcom/ache/replay/Settings;->DURATIONS:[I

    array-length v4, v4

    if-ge v0, v4, :cond_7

    .line 436
    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v5, Lcom/ache/replay/Settings;->DURATIONS:[I

    aget v5, v5, v0

    if-le v5, v3, :cond_6

    move v5, v2

    goto :goto_5

    :cond_6
    move v5, v1

    :goto_5
    invoke-virtual {v4, v0, v5}, Lcom/ache/replay/Hos4$Segmented;->setItemDimmed(IZ)V

    .line 435
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 438
    :cond_7
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->syncDurSlider()V

    .line 439
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->updateDurTip()V

    .line 440
    return-void

    .line 429
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 54
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-static {p0}, Lcom/ache/replay/Hos4;->glowBackground(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 57
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 58
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 59
    invoke-static {p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v2

    .line 60
    const/16 v3, 0x190

    const/16 v4, 0x10

    if-ge v2, v3, :cond_0

    .line 61
    move v2, v4

    goto :goto_0

    .line 63
    :cond_0
    const/16 v3, 0x258

    if-ge v2, v3, :cond_1

    const/16 v2, 0x18

    goto :goto_0

    :cond_1
    const/16 v2, 0x28

    .line 65
    :goto_0
    invoke-static {p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    .line 66
    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/16 v4, 0x1e

    .line 67
    :goto_1
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 69
    int-to-float v6, v2

    .line 70
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v8, v4

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    add-int/lit8 v4, v4, 0x6

    int-to-float v4, v4

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v5, v7, v8, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 71
    if-eqz v3, :cond_3

    const/16 v3, 0x2f8

    goto :goto_2

    :cond_3
    const/16 v3, 0x230

    :goto_2
    invoke-static {p0, v3, v2}, Lcom/ache/replay/Hos4;->contentWidth(Landroid/content/Context;II)I

    move-result v2

    .line 72
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    const-string v4, "\u5f55\u5236\u8bbe\u7f6e"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    const-string v4, "设置将在下次开始回录时生效"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 76
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 77
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 78
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    const-string v4, "\u753b\u8d28"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    iput-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->qualityBox:Landroid/widget/LinearLayout;

    .line 82
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->buildQuality()V

    .line 85
    const-string v4, "\u56de\u5f55\u65f6\u957f"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 87
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 88
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    iput-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    .line 90
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    iget-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->durBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    .line 94
    const-string v4, "\u5f55\u5236\u8303\u56f4"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 96
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 98
    iput-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->scopeBox:Landroid/widget/LinearLayout;

    .line 99
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 100
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->buildScope()V

    .line 103
    const-string v4, "\u97f3\u9891\u6765\u6e90"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 105
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 106
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    iput-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->audioBox:Landroid/widget/LinearLayout;

    .line 108
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    iget-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->buildAudio()V

    .line 112
    const-string v4, "\u5b58\u50a8\u4e0a\u9650"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 114
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    iput-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    .line 117
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 118
    iget-object v8, p0, Lcom/ache/replay/RecSettingsActivity;->storageBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->buildStorage()V

    .line 130
    .line 140
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    const-string v8, "\u5b8c\u6210"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    const/16 v9, 0x11

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 145
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v10, 0x0

    invoke-virtual {v4, v10, v9, v10, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 146
    invoke-static {p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    const v6, 0x4479c000    # 999.0f

    invoke-static {v4, v6}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 148
    new-instance v6, Lcom/ache/replay/RecSettingsActivity$1;

    invoke-direct {v6, p0}, Lcom/ache/replay/RecSettingsActivity$1;-><init>(Lcom/ache/replay/RecSettingsActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 155
    const/high16 v10, 0x41f00000    # 30.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 156
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-static {p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    .line 158
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 159
    const/high16 v10, 0x41b00000    # 22.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 160
    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 161
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 164
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 167
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 168
    invoke-virtual {p0, p1}, Lcom/ache/replay/RecSettingsActivity;->setContentView(Landroid/view/View;)V
    invoke-static {p1}, Lcom/ache/replay/GlassUi;->install(Landroid/view/View;)V
    invoke-static {p0, p1}, Lcom/ache/replay/PageMotion;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 169
    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 170
    invoke-static {p0}, Lcom/ache/replay/Hos4;->requestMaxRefreshRate(Landroid/app/Activity;)V

    .line 171
    const/16 p1, 0x3c

    const/16 v0, 0x37


    .line 172
    return-void
.end method

.method public refreshQuality()V
    .locals 12

    .line 241
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 242
    return-void

    .line 244
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 245
    invoke-static {p0}, Lcom/ache/replay/Settings;->getResIndex(Landroid/content/Context;)I

    move-result v1

    .line 246
    invoke-static {p0}, Lcom/ache/replay/Settings;->getFps(Landroid/content/Context;)I

    move-result v2

    .line 247
    invoke-static {p0}, Lcom/ache/replay/Settings;->matchTier(Landroid/content/Context;)I

    move-result v3

    .line 248
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    sget-object v6, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    array-length v6, v6

    if-ge v5, v6, :cond_1

    .line 249
    iget-object v6, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v7, Lcom/ache/replay/Settings;->TIERS:[Lcom/ache/replay/Settings$Tier;

    aget-object v7, v7, v5

    iget-object v7, v7, Lcom/ache/replay/Settings$Tier;->name:Ljava/lang/String;

    invoke-static {p0, v0, v5}, Lcom/ache/replay/Settings;->tierParams(Landroid/content/Context;Landroid/util/DisplayMetrics;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ache/replay/Hos4;->twoLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lcom/ache/replay/Hos4$Segmented;->setItemLabel(ILjava/lang/CharSequence;)V

    .line 248
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 251
    :cond_1
    const/4 v5, 0x1

    if-gez v3, :cond_2

    .line 252
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v3}, Lcom/ache/replay/Hos4$Segmented;->clearSelection()V

    goto :goto_1

    .line 254
    :cond_2
    iget-object v6, p0, Lcom/ache/replay/RecSettingsActivity;->tierSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v6, v3, v5}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 256
    :goto_1
    move v3, v4

    :goto_2
    sget-object v6, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    array-length v6, v6

    if-ge v3, v6, :cond_5

    .line 257
    invoke-static {v0, v3}, Lcom/ache/replay/Settings;->resFitsScreen(Landroid/util/DisplayMetrics;I)Z

    move-result v6

    if-eqz v6, :cond_4

    sget-object v6, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v6, v6, v4

    invoke-static {p0, v0, v3, v6}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_3

    .line 260
    :cond_3
    move v6, v5

    goto :goto_4

    .line 258
    :cond_4
    :goto_3
    move v6, v4

    .line 262
    :goto_4
    iget-object v7, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v7, v3, v6}, Lcom/ache/replay/Hos4$Segmented;->setItemVisible(IZ)V

    .line 256
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 264
    :cond_5
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->resSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v3, v1, v5}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 265
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMaxHz(Landroid/content/Context;)I

    move-result v3

    .line 266
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Settings;->resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v6

    .line 267
    if-ne v6, v2, :cond_6

    .line 268
    move v7, v4

    goto :goto_5

    .line 270
    :cond_6
    move v7, v5

    .line 272
    :goto_5
    if-eqz v7, :cond_7

    .line 273
    invoke-static {p0, v6}, Lcom/ache/replay/Settings;->setFps(Landroid/content/Context;I)V

    .line 274
    move v2, v6

    .line 276
    :cond_7
    nop

    .line 277
    move v6, v4

    move v8, v6

    :goto_6
    sget-object v9, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v9, v9

    if-ge v6, v9, :cond_b

    .line 278
    sget-object v9, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v9, v9, v6

    .line 279
    if-gt v9, v3, :cond_9

    invoke-static {p0, v0, v1, v9}, Lcom/ache/replay/Settings$EncoderCapability;->supported(Landroid/content/Context;Landroid/util/DisplayMetrics;II)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_7

    .line 282
    :cond_8
    move v10, v5

    goto :goto_8

    .line 280
    :cond_9
    :goto_7
    move v10, v4

    .line 284
    :goto_8
    iget-object v11, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v11, v6, v10}, Lcom/ache/replay/Hos4$Segmented;->setItemVisible(IZ)V

    .line 285
    if-ne v9, v2, :cond_a

    .line 286
    move v8, v6

    .line 277
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 289
    :cond_b
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->fpsSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v3, v8, v5}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 290
    invoke-static {v0, v1}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 291
    aget v1, v0, v4

    aget v3, v0, v5

    invoke-static {v1, v3, v2}, Lcom/ache/replay/Settings;->computeBitrate(III)I

    move-result v1

    .line 292
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 293
    invoke-static {p0}, Lcom/ache/replay/Settings;->matchTier(Landroid/content/Context;)I

    move-result v6

    const/4 v8, -0x1

    if-ne v6, v8, :cond_c

    .line 294
    const-string v6, "\u81ea\u5b9a\u4e49 \u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    :cond_c
    const-string v6, "\u5b9e\u9645\u5f55\u5236 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v9, v0, v4

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "\u00d7"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v0, v0, v5

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u00b7 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "fps"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u00b7 \u6bcf\u5206\u949f\u7ea6 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/ache/replay/Settings;->mbPerMinute(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    if-eqz v7, :cond_d

    .line 298
    const-string v0, "\n\u5df2\u6309\u672c\u673a\u7f16\u7801\u80fd\u529b\u81ea\u52a8\u964d\u5230 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 299
    :cond_d
    const/16 v0, 0x3c

    if-le v2, v0, :cond_e

    .line 300
    const-string v0, "\n\u9ad8\u5e27\u7387\u7247\u6bb5\u4f53\u79ef\u504f\u5927\uff0c\u7559\u610f\u5b58\u50a8\u4e0a\u9650"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    :cond_e
    :goto_9
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->qualityTip:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    invoke-static {p0}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result v0

    .line 304
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v1

    if-le v1, v0, :cond_f

    .line 305
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v1

    sput v1, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    .line 306
    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 307
    iput v0, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    .line 308
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    if-eqz v0, :cond_10

    .line 309
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    goto :goto_a

    .line 312
    :cond_f
    sget v1, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    .line 313
    if-gt v1, v0, :cond_10

    if-lez v1, :cond_10

    .line 314
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v0

    .line 315
    sget v1, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    .line 316
    if-ge v0, v1, :cond_10

    .line 317
    invoke-static {p0, v1}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 318
    iput v4, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    .line 319
    sput v8, Lcom/ache/replay/RecSettingsActivity;->sWantedSeconds:I

    .line 320
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durSeg:Lcom/ache/replay/Hos4$Segmented;

    if-eqz v0, :cond_10

    .line 321
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    .line 326
    :cond_10
    :goto_a
    invoke-virtual {p0}, Lcom/ache/replay/RecSettingsActivity;->updateDurTip()V

    .line 327
    return-void
.end method

.method public refreshStorage()V
    .locals 8

    .line 750
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 751
    return-void

    .line 753
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->getMaxMb(Landroid/content/Context;)I

    move-result v0

    .line 754
    invoke-static {v0}, Lcom/ache/replay/Settings;->storageIndex(I)I

    move-result v1

    .line 755
    if-gez v1, :cond_1

    .line 756
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v1}, Lcom/ache/replay/Hos4$Segmented;->clearSelection()V

    goto :goto_0

    .line 758
    :cond_1
    iget-object v2, p0, Lcom/ache/replay/RecSettingsActivity;->storageSeg:Lcom/ache/replay/Hos4$Segmented;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 760
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->capSlide:Lcom/ache/replay/Hos4$SlideBar;

    .line 761
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/ache/replay/Hos4$SlideBar;->isDragging()Z

    move-result v1

    if-nez v1, :cond_2

    .line 762
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->capSlide:Lcom/ache/replay/Hos4$SlideBar;

    div-int/lit16 v2, v0, 0x400

    invoke-virtual {v1, v2}, Lcom/ache/replay/Hos4$SlideBar;->setValue(I)V

    .line 764
    :cond_2
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->dirUsageBytes(Landroid/content/Context;)J

    move-result-wide v1

    .line 765
    iget-object v3, p0, Lcom/ache/replay/RecSettingsActivity;->storageTip:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v5, 0x0

    cmp-long v5, v1, v5

    if-gtz v5, :cond_3

    const-string v1, "暂无已保存的回放"

    goto :goto_1

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5f53\u524d\u5df2\u7528 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {p0, v1, v2}, Lcom/ache/replay/RecSettingsActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u8d85\u8fc7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v4, v0

    const-wide/16 v6, 0x400

    mul-long/2addr v4, v6

    mul-long/2addr v4, v6

    invoke-direct {p0, v4, v5}, Lcom/ache/replay/RecSettingsActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u540e\uff0c\u81ea\u52a8\u4ece\u6700\u65e7\u7684\u7247\u6bb5\u5f00\u59cb\u5220"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 766
    return-void
.end method

.method public updateDurTip()V
    .locals 8

    .line 454
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 455
    return-void

    .line 457
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/RecSettingsActivity;->syncDurSlider()V

    .line 458
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 459
    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I

    move-result v1

    .line 460
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Settings;->resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v2

    .line 461
    invoke-static {v0, v1}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 462
    const/4 v1, 0x0

    aget v3, v0, v1

    const/4 v4, 0x1

    aget v0, v0, v4

    invoke-static {p0, v3, v0, v2}, Lcom/ache/replay/Settings;->maxSecondsFor(Landroid/content/Context;III)I

    move-result v0

    .line 463
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v2

    .line 464
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result v3

    if-nez v3, :cond_1

    move v1, v4

    .line 465
    :cond_1
    if-eqz v1, :cond_2

    const-string v3, "\u5185\u5b58"

    goto :goto_0

    :cond_2
    const-string v3, "\u5b58\u50a8\u4e0a\u9650"

    .line 466
    :goto_0
    if-eqz v1, :cond_3

    const-string v1, "降低分辨率或帧率，或改用存储缓冲，可延长回录时长。"

    goto :goto_1

    .line 467
    :cond_3
    const-string v1, "提高存储上限，可延长回录时长。"

    .line 468
    :goto_1
    iget v4, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    const/16 v5, -0x3695

    if-lez v4, :cond_4

    .line 469
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u6309\u5f53\u524d\u753b\u8d28\u628a\u56de\u5f55\u65f6\u957f\u8c03\u6574\u4e3a "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/ache/replay/RecSettingsActivity;->durAutoClamped:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u79d2\uff08\u518d\u591a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u88c5\u4e0d\u4e0b\uff09\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 471
    :cond_4
    if-le v2, v0, :cond_5

    .line 472
    iget-object v4, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u26a0 \u8bbe\u4e86 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " \u79d2\uff0c\u4f46\u6309\u5f53\u524d\u753b\u8d28"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u53ea\u88c5\u5f97\u4e0b\u7ea6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79d2\n\u8d85\u51fa\u7684\u90e8\u5206\u4f1a\u81ea\u52a8\u4e22\u6389 \u2014\u2014 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 475
    :cond_5
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5f53\u524d\uff1a\u56de\u770b\u6700\u8fd1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u79d2\uff08\u53ef\u8bbe 5~"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79d2\uff09 \u00b7 \u4e0a\u9650\u7531"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u51b3\u5b9a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 476
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity;->durTip:Landroid/widget/TextView;

    const v1, -0x655e56

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 478
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 0
    invoke-static {p0}, Lcom/ache/replay/PageMotion;->close(Landroid/app/Activity;)V
    return-void
.end method
