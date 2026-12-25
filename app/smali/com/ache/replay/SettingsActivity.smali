.class public Lcom/ache/replay/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# instance fields
.field private alphaSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private bgBuilt:Z

.field private bgCountBuilt:Z

.field private bgCountSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private bgCountTip:Landroid/widget/TextView;

.field private bgHueLabel:Landroid/widget/TextView;

.field private bgHueSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private bgIntensitySlide:Lcom/ache/replay/Hos4$SlideBar;

.field private bgSpeedSlide:Lcom/ache/replay/Hos4$SlideBar;

.field private bgSpeedTip:Landroid/widget/TextView;

.field private final bgThemeChips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private bgThemeTip:Landroid/widget/TextView;

.field private fontSeg:Lcom/ache/replay/Hos4$Segmented;

.field private gwBox:Landroid/widget/LinearLayout;

.field private gwBuilt:Z

.field private gwSeg:Lcom/ache/replay/Hos4$Segmented;

.field private gwTip:Landroid/widget/TextView;

.field private final mCircles:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final mPicked:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mPickedLabel:Landroid/widget/TextView;

.field private mSessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ache/replay/ErrorLog$Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgThemeChips:Ljava/util/List;

    .line 798
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    .line 799
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/SettingsActivity;->mCircles:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/SettingsActivity;)Ljava/util/List;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/SettingsActivity;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->refreshPickUi()V

    return-void
.end method

.method static synthetic access$300(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/ache/replay/SettingsActivity;->showLogEntry(Ljava/lang/String;)V

    return-void
.end method

.method private buildAboutCard()Landroid/widget/LinearLayout;
    .locals 16

    .line 1071
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1072
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1073
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1074
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "回刻 · v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n隐私说明"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1084
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1085
    const v4, -0x655e56

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1086
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v2, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1087
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1089
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/LogEntryRow;->create(Lcom/ache/replay/SettingsActivity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1090
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1091
    const-string v6, "\u5bfc\u51fa\u9519\u8bef\u65e5\u5fd7"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1092
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1093
    sget v8, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1094
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1095
    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v2, v12, v10, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1096
    sget v10, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    sget v11, Lcom/ache/replay/M3;->primaryContainer:I

    invoke-static {v0, v11, v10, v7}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1097
    invoke-static {v2, v3}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 1098
    new-instance v10, Lcom/ache/replay/SettingsActivity$25;

    invoke-direct {v10, v0}, Lcom/ache/replay/SettingsActivity$25;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1104
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1105
    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v0, v15}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1106
    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1121
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1122
    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1123
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1130
    const/high16 v5, 0x40c00000    # 6.0f

    .line 1153
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1154
    const-string v11, "问题反馈 · QQ 3580711327"

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1155
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1156
    sget v11, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1157
    invoke-static {v0, v15}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v12, v11, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1158
    invoke-static {v2, v5}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 1159
    new-instance v5, Lcom/ache/replay/SettingsActivity$29;

    invoke-direct {v5, v0}, Lcom/ache/replay/SettingsActivity$29;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1170
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1171
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1172
    const-string v5, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1173
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1174
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1175
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1176
    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v12, v5, v12, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1177
    const v5, -0xe6e3e0

    invoke-static {v0, v5, v12, v7}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1178
    invoke-static {v2, v3}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 1179
    new-instance v5, Lcom/ache/replay/SettingsActivity$30;

    invoke-direct {v5, v0}, Lcom/ache/replay/SettingsActivity$30;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1185
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1186
    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1187
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1188
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1190
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1191
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1192
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1193
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/SettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1194
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1195
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1196
    return-object v1
.end method

.method private buildBall(Landroid/widget/LinearLayout;)V
    .locals 0
    invoke-static {p0, p1}, Lcom/ache/replay/BallSettings;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private legacyBuildBall(Landroid/widget/LinearLayout;)V
    .locals 6

    .line 534
    const-string v0, "\u5927\u5c0f"

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 535
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    .line 536
    const-string v1, "\u4e2d"

    const-string v2, "\u5927"

    const-string v3, "\u5c0f"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 537
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_0

    .line 538
    nop

    .line 539
    aget-object v4, v1, v3

    new-instance v5, Lcom/ache/replay/SettingsActivity$9;

    invoke-direct {v5, p0, v3, v0}, Lcom/ache/replay/SettingsActivity$9;-><init>(Lcom/ache/replay/SettingsActivity;ILcom/ache/replay/Hos4$Segmented;)V

    invoke-virtual {v0, v4, v5}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 537
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 547
    :cond_0
    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 548
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBallSize(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 549
    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 551
    const-string v0, "\u5f55\u5236\u4e2d\u4e0d\u900f\u660e\u5ea6\uff08\u8d8a\u4f4e\u8d8a\u4e0d\u6321\u89c6\u7ebf\uff09"

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    new-instance v0, Lcom/ache/replay/Hos4$SlideBar;

    const/4 v1, 0x2

    const/16 v2, 0xa

    invoke-direct {v0, p0, v1, v2}, Lcom/ache/replay/Hos4$SlideBar;-><init>(Landroid/content/Context;II)V

    .line 553
    const-string v1, "0%"

    invoke-virtual {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->setSuffix(Ljava/lang/String;)V

    .line 554
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBallAlpha(Landroid/content/Context;)I

    move-result v1

    div-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->setValue(I)V

    .line 555
    new-instance v1, Lcom/ache/replay/SettingsActivity$10;

    invoke-direct {v1, p0}, Lcom/ache/replay/SettingsActivity$10;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v0, v1}, Lcom/ache/replay/Hos4$SlideBar;->setOnSlide(Lcom/ache/replay/Hos4$SlideBar$OnSlide;)V

    .line 561
    iget-object v0, v0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 562
    const-string v0, "\u677e\u624b\u4f1a\u81ea\u52a8\u5438\u5230\u6700\u8fd1\u7684\u5c4f\u5e55\u8fb9\u7f18"

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 563
    return-void
.end method

.method private buildDonate()Landroid/widget/LinearLayout;
    .locals 8

    .line 461
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 462
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 463
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 464
    const-string v3, "回刻免费使用"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 465
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 466
    const v3, -0x655e56

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 468
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 470
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 471
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 472
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 473
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 474
    const v1, 0x7f010002

    const-string v6, "\u5fae\u4fe1"

    invoke-direct {p0, v1, v6}, Lcom/ache/replay/SettingsActivity;->qrCol(ILjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-direct {p0, v4}, Lcom/ache/replay/SettingsActivity;->qrLp(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    const v1, 0x7f010001

    const-string v4, "\u652f\u4ed8\u5b9d"

    invoke-direct {p0, v1, v4}, Lcom/ache/replay/SettingsActivity;->qrCol(ILjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-direct {p0, v3}, Lcom/ache/replay/SettingsActivity;->qrLp(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    return-object v0
.end method

.method private buildGameTagCard()Landroid/widget/LinearLayout;
    .locals 6

    .line 763
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 764
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 765
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 766
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "内置识别规则："

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/ache/replay/GameTag;->builtinCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 款游戏。\n开启「使用情况访问」后，回刻会在保存片段时尝试识别最近使用的游戏，并在回放库中按名称分类。\n可在下方添加自定义名称；无法识别的片段归入「未分类」。"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 769
    const v3, -0x655e56

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 770
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 771
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 772
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 773
    const-string v3, "管理分类名称"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 774
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 775
    sget v3, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 776
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 777
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 778
    sget v2, Lcom/ache/replay/M3;->primaryContainer:I

    sget v3, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-static {p0, v2, v3, v4}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 779
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 780
    new-instance v2, Lcom/ache/replay/SettingsActivity$18;

    invoke-direct {v2, p0}, Lcom/ache/replay/SettingsActivity$18;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 790
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 791
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    return-object v0
.end method

.method private buildGameWatch()V
    .locals 5

    .line 369
    iget-boolean v0, p0, Lcom/ache/replay/SettingsActivity;->gwBuilt:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 370
    iput-boolean v1, p0, Lcom/ache/replay/SettingsActivity;->gwBuilt:Z

    .line 371
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwSeg:Lcom/ache/replay/Hos4$Segmented;

    .line 372
    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/ache/replay/Settings;->GW_LABEL:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 373
    nop

    .line 374
    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->gwSeg:Lcom/ache/replay/Hos4$Segmented;

    sget-object v3, Lcom/ache/replay/Settings;->GW_LABEL:[Ljava/lang/String;

    aget-object v3, v3, v0

    new-instance v4, Lcom/ache/replay/SettingsActivity$7;

    invoke-direct {v4, p0, v0}, Lcom/ache/replay/SettingsActivity$7;-><init>(Lcom/ache/replay/SettingsActivity;I)V

    invoke-virtual {v2, v3, v4}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 372
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 384
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 385
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->gwSeg:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 386
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    iput-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    .line 388
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 389
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 390
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 391
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 392
    iget-object v3, p0, Lcom/ache/replay/SettingsActivity;->gwBox:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 394
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    new-instance v2, Lcom/ache/replay/SettingsActivity$8;

    invoke-direct {v2, p0}, Lcom/ache/replay/SettingsActivity$8;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    :cond_1
    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result v0

    .line 412
    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->gwSeg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2, v0, v1}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 413
    invoke-static {p0}, Lcom/ache/replay/GameTag;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v1

    .line 414
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v2

    .line 415
    const v3, -0x655e56

    if-nez v0, :cond_2

    .line 416
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const-string v1, "识别游戏启动后，按所选方式提醒或打开录屏授权。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 418
    return-void

    .line 420
    :cond_2
    const/16 v4, -0x3695

    if-nez v1, :cond_3

    .line 421
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const-string v1, "请允许「使用情况访问」，以识别当前游戏。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 423
    return-void

    .line 425
    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    if-nez v2, :cond_4

    .line 426
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const-string v1, "请允许「显示在其他应用上层」，以使用悬浮窗。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 427
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 428
    :cond_4
    if-ne v0, v1, :cond_5

    .line 429
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const-string v1, "游戏启动时会显示系统录屏授权。确认后开始回录。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 430
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 432
    :cond_5
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    const-string v1, "已开启"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->gwTip:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 435
    :goto_1
    return-void
.end method

.method public buildLogList()Landroid/view/View;
    .locals 17

    .line 822
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/ErrorLog;->parseSessions(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    .line 823
    iget-object v1, v0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->clear()V

    .line 824
    iget-object v1, v0, Lcom/ache/replay/SettingsActivity;->mCircles:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 826
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 827
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 830
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 831
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 832
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 833
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v6, v7, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 835
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/ache/replay/SettingsActivity;->mPickedLabel:Landroid/widget/TextView;

    .line 836
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 837
    iget-object v6, v0, Lcom/ache/replay/SettingsActivity;->mPickedLabel:Landroid/widget/TextView;

    const v9, -0x655e56

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 838
    iget-object v6, v0, Lcom/ache/replay/SettingsActivity;->mPickedLabel:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 840
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 841
    const-string v10, "\u5168\u9009"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 842
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 843
    sget v10, Lcom/ache/replay/M3;->primary:I

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 844
    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v13, v15, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 845
    new-instance v11, Lcom/ache/replay/SettingsActivity$19;

    invoke-direct {v11, v0}, Lcom/ache/replay/SettingsActivity$19;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 861
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 863
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 864
    const-string v11, "\u5bfc\u51fa\u9009\u4e2d"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 866
    sget v7, Lcom/ache/replay/M3;->primary:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 867
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v6, v7, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 868
    new-instance v7, Lcom/ache/replay/SettingsActivity$20;

    invoke-direct {v7, v0}, Lcom/ache/replay/SettingsActivity$20;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 874
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 875
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 877
    iget-object v3, v0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 878
    iget-object v2, v0, Lcom/ache/replay/SettingsActivity;->mPickedLabel:Landroid/widget/TextView;

    const-string v3, "\u9519\u8bef\u65e5\u5fd7 \u00b7 \u6682\u65e0\u8bb0\u5f55"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 879
    return-object v1

    .line 881
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/SettingsActivity;->refreshPickUi()V

    .line 883
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3List(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 884
    move v6, v4

    :goto_0
    iget-object v7, v0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    const/high16 v11, 0x40e00000    # 7.0f

    const/high16 v12, 0x41300000    # 11.0f

    if-ge v6, v7, :cond_7

    .line 885
    iget-object v7, v0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ache/replay/ErrorLog$Session;

    .line 886
    nop

    .line 888
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 889
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 891
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 892
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 893
    const/16 v15, 0x10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 894
    const/high16 v15, 0x42480000    # 50.0f

    invoke-static {v0, v15}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 895
    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v14, v15, v4, v10, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 896
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 897
    const/4 v10, 0x0

    invoke-static {v14, v10}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 899
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 900
    const-string v15, "\u25cb"

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 901
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 902
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 903
    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v10, v4, v4, v15, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 904
    const/high16 v15, 0x41d00000    # 26.0f

    invoke-static {v0, v15}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 905
    new-instance v15, Lcom/ache/replay/SettingsActivity$21;

    invoke-direct {v15, v0, v6}, Lcom/ache/replay/SettingsActivity$21;-><init>(Lcom/ache/replay/SettingsActivity;I)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 916
    iget-object v15, v0, Lcom/ache/replay/SettingsActivity;->mCircles:Ljava/util/LinkedHashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v15, v5, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 917
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 919
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 920
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 921
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 922
    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v4, v4, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 923
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 925
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 926
    iget-object v11, v7, Lcom/ache/replay/ErrorLog$Session;->label:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 927
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 928
    const v11, -0x26221e

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 929
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v11, v4, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 931
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 932
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Lcom/ache/replay/ErrorLog$Session;->count()I

    move-result v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, " \u6761 \u00b7 "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v15, v7, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1

    const-string v15, "\u8fdb\u884c\u4e2d"

    goto :goto_1

    :cond_1
    iget-object v15, v7, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    :goto_1
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 933
    const/high16 v11, 0x41280000    # 10.5f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 934
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 935
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 937
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 938
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 939
    invoke-virtual {v7}, Lcom/ache/replay/ErrorLog$Session;->count()I

    move-result v11

    const/high16 v15, 0x42300000    # 44.0f

    if-nez v11, :cond_2

    .line 940
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 941
    const-string v8, "本次运行没有日志。"

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 942
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 943
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 944
    invoke-static {v0, v15}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v11, v8, v15, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 945
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 947
    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v7}, Lcom/ache/replay/ErrorLog$Session;->count()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 948
    invoke-virtual {v7, v2}, Lcom/ache/replay/ErrorLog$Session;->at(I)Ljava/lang/String;

    move-result-object v4

    .line 949
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 950
    invoke-virtual {v7, v2}, Lcom/ache/replay/ErrorLog$Session;->titleAt(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 951
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 952
    const v11, -0x655e56

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 953
    const/4 v15, 0x1

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 954
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 955
    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    move-object/from16 v16, v7

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v9, v15, v12, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 956
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 957
    new-instance v7, Lcom/ache/replay/SettingsActivity$22;

    invoke-direct {v7, v0, v4}, Lcom/ache/replay/SettingsActivity$22;-><init>(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 963
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 947
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v7, v16

    const/high16 v12, 0x41300000    # 11.0f

    goto :goto_2

    .line 966
    :cond_3
    const/high16 v11, 0x41200000    # 10.0f

    if-nez v6, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    .line 967
    :goto_3
    if-eqz v2, :cond_5

    const/4 v4, 0x0

    goto :goto_4

    :cond_5
    const/16 v4, 0x8

    :goto_4
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 968
    if-eqz v2, :cond_6

    const-string v2, "\u25be"

    goto :goto_5

    :cond_6
    const-string v2, "\u25b8"

    :goto_5
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 970
    new-instance v2, Lcom/ache/replay/SettingsActivity$23;

    invoke-direct {v2, v0, v10, v5}, Lcom/ache/replay/SettingsActivity$23;-><init>(Lcom/ache/replay/SettingsActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 979
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 980
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 981
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 884
    add-int/lit8 v6, v6, 0x1

    move v10, v11

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v8, 0x41000000    # 8.0f

    const v9, -0x655e56

    goto/16 :goto_0

    .line 983
    :cond_7
    move v2, v11

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 985
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 986
    const-string v4, "勾选要导出的记录。点击组标题展开，点击单条查看详情。"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 987
    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 988
    const v4, -0x655e56

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 989
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 990
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 991
    return-object v1
.end method

.method private buildRotate(Landroid/widget/LinearLayout;)V
    .locals 3

    .line 570
    const-string v0, "转屏前的片段"

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 571
    new-instance v0, Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {v0, p0}, Lcom/ache/replay/Hos4$Segmented;-><init>(Landroid/content/Context;)V

    .line 572
    new-instance v1, Lcom/ache/replay/SettingsActivity$11;

    invoke-direct {v1, p0, v0}, Lcom/ache/replay/SettingsActivity$11;-><init>(Lcom/ache/replay/SettingsActivity;Lcom/ache/replay/Hos4$Segmented;)V

    const-string v2, "\u4e0d\u4fdd\u7559"

    invoke-virtual {v0, v2, v1}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 579
    new-instance v1, Lcom/ache/replay/SettingsActivity$12;

    invoke-direct {v1, p0, v0}, Lcom/ache/replay/SettingsActivity$12;-><init>(Lcom/ache/replay/SettingsActivity;Lcom/ache/replay/Hos4$Segmented;)V

    const-string v2, "\u4fdd\u7559"

    invoke-virtual {v0, v2, v1}, Lcom/ache/replay/Hos4$Segmented;->addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 586
    invoke-virtual {v0}, Lcom/ache/replay/Hos4$Segmented;->build()V

    .line 587
    invoke-static {p0}, Lcom/ache/replay/Settings;->isRotateKeep(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 588
    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 589
    const-string v0, "转屏会开启新的回录缓冲。\n不保留：继续回录，丢弃转屏前的缓冲。\n保留：将转屏前的缓冲另存为片段。"

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->miniLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 590
    return-void
.end method

.method private exportText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1051
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1055
    :cond_0
    invoke-direct {p0, p1}, Lcom/ache/replay/SettingsActivity;->saveLogToDownloads(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1057
    :try_start_0
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/ache/replay/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 1058
    if-eqz v1, :cond_1

    .line 1059
    const-string v2, "回刻 · 错误日志"

    invoke-static {v2, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1062
    :cond_1
    goto :goto_0

    .line 1061
    :catchall_0
    move-exception p1

    .line 1063
    :goto_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1064
    const-string v1, "\u5bfc\u51fa\u5b8c\u6210"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1065
    if-nez v0, :cond_2

    const-string v0, "\uff0c\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uff0c\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f\u5e76\u4fdd\u5b58\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1066
    const-string p2, "\u77e5\u9053\u4e86"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1067
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1068
    return-void

    .line 1052
    :cond_3
    :goto_2
    const-string p1, "\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u5185\u5bb9"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1053
    return-void
.end method

.method private lpWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 523
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private qr(I)Landroid/widget/ImageView;
    .locals 5

    .line 496
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 497
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 498
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 499
    const/4 v2, 0x0

    const v3, 0x22ffffff

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {p0, v4, v2, v3}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 501
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClipToOutline(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 503
    goto :goto_0

    .line 502
    :catchall_0
    move-exception v1

    .line 505
    :goto_0
    :try_start_1
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 507
    goto :goto_1

    .line 506
    :catchall_1
    move-exception p1

    .line 508
    :goto_1
    return-object v0
.end method

.method private qrCol(ILjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 4

    .line 481
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 482
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 483
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 484
    invoke-direct {p0, p1}, Lcom/ache/replay/SettingsActivity;->qr(I)Landroid/widget/ImageView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43160000    # 150.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 486
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 487
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 488
    const p2, -0x655e56

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 489
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 490
    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 491
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 492
    return-object v0
.end method

.method private qrLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 512
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 513
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 514
    if-eqz p1, :cond_0

    .line 515
    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 517
    :cond_0
    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 519
    :goto_0
    return-object v0
.end method

.method private readLog()Ljava/lang/String;
    .locals 1

    .line 1362
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->report(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private refreshPickUi()V
    .locals 5

    .line 805
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->mCircles:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 806
    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 807
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const-string v4, "\u25cf"

    goto :goto_1

    :cond_0
    const-string v4, "\u25cb"

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 808
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    sget v2, Lcom/ache/replay/M3;->primary:I

    goto :goto_2

    :cond_1
    const v2, -0x655e56

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 809
    goto :goto_0

    .line 810
    :cond_2
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->mPickedLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 811
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9009 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b21\u8fd0\u884c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 813
    :cond_3
    return-void
.end method

.method private saveLogToDownloads(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1368
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 1369
    const-string v2, "_display_name"

    const-string v3, "回刻-错误日志.txt"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1370
    const-string v2, "mime_type"

    const-string v3, "text/plain"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1371
    invoke-virtual {p0}, Lcom/ache/replay/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 1373
    if-nez v1, :cond_0

    .line 1374
    return-object v0

    .line 1376
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    .line 1377
    if-nez v1, :cond_1

    .line 1378
    return-object v0

    .line 1380
    :cond_1
    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 1381
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 1382
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 1383
    const-string p1, "下载/回刻-错误日志.txt"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1384
    :catchall_0
    move-exception p1

    .line 1385
    return-object v0
.end method

.method private showLogEntry(Ljava/lang/String;)V
    .locals 4

    .line 1017
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1018
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1020
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1021
    const v1, -0x26221e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1022
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1023
    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1024
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1025
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1027
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1028
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1030
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1031
    const-string v2, "\u65e5\u5fd7\u8be6\u60c5"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1032
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/SettingsActivity$24;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/SettingsActivity$24;-><init>(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V

    .line 1033
    const-string p1, "\u590d\u5236"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1045
    const-string v0, "\u5173\u95ed"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1046
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1047
    return-void
.end method


# virtual methods
.method public applyGameWatch(I)V
    .locals 2

    .line 439
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->setGameWatchMode(Landroid/content/Context;I)V

    .line 441
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/GameWatchService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 442
    if-eqz p1, :cond_0

    .line 443
    const-string p1, "com.ache.replay.WATCH_START"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 444
    invoke-virtual {p0, v0}, Lcom/ache/replay/SettingsActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 445
    invoke-static {p0}, Lcom/ache/replay/GameTag;->hasUsageAccess(Landroid/content/Context;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p1, :cond_1

    .line 447
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ache/replay/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 448
    :catchall_0
    move-exception p1

    .line 449
    :goto_0
    goto :goto_1

    .line 452
    :cond_0
    :try_start_2
    const-string p1, "com.ache.replay.WATCH_STOP"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 453
    invoke-virtual {p0, v0}, Lcom/ache/replay/SettingsActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 456
    :cond_1
    :goto_1
    goto :goto_2

    .line 455
    :catchall_1
    move-exception p1

    .line 457
    :goto_2
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->buildGameWatch()V

    .line 458
    return-void
.end method

.method public exportErrorLog()V
    .locals 6

    .line 1201
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->readLog()Ljava/lang/String;

    move-result-object v0

    .line 1202
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 1206
    :cond_0
    invoke-direct {p0, v0}, Lcom/ache/replay/SettingsActivity;->saveLogToDownloads(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1208
    :try_start_0
    const-string v3, "clipboard"

    .line 1209
    invoke-virtual {p0, v3}, Lcom/ache/replay/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ClipboardManager;

    .line 1210
    if-eqz v3, :cond_1

    .line 1211
    const-string v4, "回刻 · 错误日志"

    invoke-static {v4, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1214
    :cond_1
    goto :goto_0

    .line 1213
    :catchall_0
    move-exception v3

    .line 1215
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x4b0

    if-le v3, v4, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u2026\uff08\u540e\u9762\u8fd8\u6709\uff0c\u5168\u6587\u5df2\u590d\u5236\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1217
    :cond_2
    :try_start_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u9519\u8bef\u65e5\u5fd7"

    .line 1218
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1219
    if-nez v2, :cond_3

    const-string v2, "\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    goto :goto_1

    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f\uff0c\u5e76\u4fdd\u5b58\u5230 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u77e5\u9053\u4e86"

    .line 1221
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6e05\u7a7a\u65e5\u5fd7"

    new-instance v2, Lcom/ache/replay/SettingsActivity$31;

    invoke-direct {v2, p0}, Lcom/ache/replay/SettingsActivity$31;-><init>(Lcom/ache/replay/SettingsActivity;)V

    .line 1222
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1229
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1231
    goto :goto_2

    .line 1230
    :catchall_1
    move-exception v0

    .line 1232
    :goto_2
    return-void

    .line 1203
    :cond_4
    :goto_3
    const-string v0, "暂无错误日志"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1204
    return-void
.end method

.method public exportSelected()V
    .locals 6

    .line 996
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 1000
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1001
    const-string v2, "回刻 · 错误日志\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/ache/replay/ErrorLog;->summary()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1002
    const-string v3, "\n\u7248\u672c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1003
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/ache/replay/SettingsActivity;->mPicked:Ljava/util/LinkedHashSet;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1004
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1005
    nop

    .line 1006
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1007
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ltz v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 1008
    iget-object v4, p0, Lcom/ache/replay/SettingsActivity;->mSessions:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ache/replay/ErrorLog$Session;

    invoke-virtual {v3}, Lcom/ache/replay/ErrorLog$Session;->rawText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1009
    add-int/lit8 v1, v1, 0x1

    .line 1011
    :cond_1
    goto :goto_0

    .line 1012
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5bfc\u51fa\u9009\u4e2d\u7684 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b21\u8fd0\u884c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/SettingsActivity;->exportText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1013
    return-void

    .line 997
    :cond_3
    :goto_1
    const-string v0, "请先勾选要导出的记录"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 998
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2, p3}, Lcom/ache/replay/BgPicker;->handleResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    invoke-static {p0, p1, p2, p3}, Lcom/ache/replay/BallSettings;->result(Landroid/app/Activity;IILandroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-static {p0}, Lcom/ache/replay/Hos4;->glowBackground(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 50
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 51
    invoke-static {p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v2

    .line 52
    const/16 v3, 0x190

    const/16 v4, 0x10

    if-ge v2, v3, :cond_0

    .line 53
    move v2, v4

    goto :goto_0

    .line 55
    :cond_0
    const/16 v3, 0x258

    if-ge v2, v3, :cond_1

    const/16 v2, 0x18

    goto :goto_0

    :cond_1
    const/16 v2, 0x28

    .line 57
    :goto_0
    invoke-static {p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    .line 58
    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/16 v4, 0x1e

    .line 59
    :goto_1
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    int-to-float v6, v2

    .line 62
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

    .line 63
    if-eqz v3, :cond_3

    const/16 v3, 0x2f8

    goto :goto_2

    :cond_3
    const/16 v3, 0x230

    :goto_2
    invoke-static {p0, v3, v2}, Lcom/ache/replay/Hos4;->contentWidth(Landroid/content/Context;II)I

    move-result v2

    .line 64
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    const-string v4, "\u5916\u89c2\u4e0e\u63d0\u9192"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    const-string v4, "管理主题、背景、悬浮窗和游戏提醒"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 68
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 69
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 70
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    invoke-static {p0, v3}, Lcom/ache/replay/Appearance;->addControls(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    invoke-static {p0, v3}, Lcom/ache/replay/GlassUi;->addSetting(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    const-string v4, "\u6e38\u620f\u63d0\u9192\uff08\u81ea\u52a8\u5f00\u5f55\uff09"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 73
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

    .line 74
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    iput-object v8, p0, Lcom/ache/replay/SettingsActivity;->gwBox:Landroid/widget/LinearLayout;

    .line 76
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v8, p0, Lcom/ache/replay/SettingsActivity;->gwBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->buildGameWatch()V

    .line 80
    const-string v4, "\u60ac\u6d6e\u7403"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 82
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 83
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    invoke-direct {p0, v8}, Lcom/ache/replay/SettingsActivity;->buildBall(Landroid/widget/LinearLayout;)V

    .line 89
    const-string v4, "\u8f6c\u5c4f"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 91
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 93
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 94
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    invoke-direct {p0, v8}, Lcom/ache/replay/SettingsActivity;->buildRotate(Landroid/widget/LinearLayout;)V

    .line 98
    const-string v4, "\u6e38\u620f\u8bc6\u522b"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->buildGameTagCard()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "\u80cc\u666f\u8bbe\u7f6e"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "选择应用背景。也会用于启动页。"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const v9, -0x655e56

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v8, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "选择背景图"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    sget v10, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v10, 0x0

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {p0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41500000    # 13.0f

    invoke-static {p0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v8, 0x0

    invoke-virtual {v9, v10, v11, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    sget v10, Lcom/ache/replay/M3;->primaryContainer:I

    sget v11, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {p0, v10, v11, v12}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    new-instance v10, Lcom/ache/replay/SettingsActivity$34;

    invoke-direct {v10, p0}, Lcom/ache/replay/SettingsActivity$34;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {p0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v4, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    const-string v4, "\u5173\u4e8e"

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    invoke-direct {p0}, Lcom/ache/replay/SettingsActivity;->buildAboutCard()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 149
    const-string v8, "\u5b8c\u6210"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 151
    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    const/16 v9, 0x11

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 153
    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v10, 0x0

    invoke-virtual {v4, v10, v9, v10, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 154
    invoke-static {p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 155
    const v6, 0x4479c000    # 999.0f

    invoke-static {v4, v6}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 156
    new-instance v6, Lcom/ache/replay/SettingsActivity$1;

    invoke-direct {v6, p0}, Lcom/ache/replay/SettingsActivity$1;-><init>(Lcom/ache/replay/SettingsActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    const/high16 v10, 0x41f00000    # 30.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 164
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    invoke-static {p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    .line 166
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 167
    const/high16 v10, 0x41b00000    # 22.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 168
    invoke-static {p0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 169
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 172
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 175
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 176
    invoke-virtual {p0, p1}, Lcom/ache/replay/SettingsActivity;->setContentView(Landroid/view/View;)V
    invoke-static {p1, v3}, Lcom/ache/replay/SettingsUi;->install(Landroid/view/View;Landroid/widget/LinearLayout;)V
    invoke-static {p0, p1}, Lcom/ache/replay/PageMotion;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 177
    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 178
    invoke-static {p0}, Lcom/ache/replay/Hos4;->requestMaxRefreshRate(Landroid/app/Activity;)V

    .line 179
    const/16 p1, 0x3c

    const/16 v0, 0x37


    .line 180
    return-void
.end method

.method public refreshBgTheme()V
    .locals 7

    .line 286
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgTheme(Landroid/content/Context;)I

    move-result v0

    .line 287
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/ache/replay/SettingsActivity;->bgThemeChips:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 288
    if-ne v2, v0, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v1

    .line 289
    :goto_1
    iget-object v4, p0, Lcom/ache/replay/SettingsActivity;->bgThemeChips:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 290
    if-eqz v3, :cond_1

    const/4 v5, -0x1

    goto :goto_2

    :cond_1
    const v5, -0x655e56

    :goto_2
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    nop

    .line 292
    if-eqz v3, :cond_2

    const v5, -0xdcd8d2

    goto :goto_3

    :cond_2
    const v5, -0xe6e3e0

    .line 293
    :goto_3
    if-eqz v3, :cond_3

    sget v3, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    goto :goto_4

    :cond_3
    move v3, v1

    .line 291
    :goto_4
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p0, v5, v3, v6}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 287
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 295
    :cond_4
    iget-object v2, p0, Lcom/ache/replay/SettingsActivity;->bgThemeTip:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    .line 296
    sget-object v3, Lcom/ache/replay/Settings;->BG_THEME_TIP:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    :cond_5
    const/4 v2, 0x5

    if-ne v0, v2, :cond_6

    goto :goto_5

    :cond_6
    const/16 v1, 0x8

    .line 299
    :goto_5
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgHueLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 300
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 302
    :cond_7
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgHueSlide:Lcom/ache/replay/Hos4$SlideBar;

    if-eqz v0, :cond_8

    .line 303
    iget-object v0, v0, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 305
    :cond_8
    return-void
.end method

.method public updateBgCountTip()V
    .locals 3

    .line 338
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgCountTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 339
    return-void

    .line 341
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgCount(Landroid/content/Context;)I

    move-result v0

    .line 342
    if-nez v0, :cond_1

    .line 343
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgCountTip:Landroid/widget/TextView;

    const-string v1, "0 \u4e2a \u00b7 \u7eaf\u9ed1\u80cc\u666f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    return-void

    .line 346
    :cond_1
    const/16 v1, 0x96

    if-le v0, v1, :cond_2

    .line 347
    iget-object v1, p0, Lcom/ache/replay/SettingsActivity;->bgCountTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a \u00b7 \u989c\u8272\u968f\u673a\u3001\u5927\u5c0f\u4e0d\u7b49 \u00b7 \u6570\u91cf\u504f\u591a\uff0c\u754c\u9762\u53ef\u80fd\u4e0d\u591f\u8ddf\u624b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 348
    :cond_2
    const/16 v1, 0x50

    if-le v0, v1, :cond_3

    .line 349
    iget-object v1, p0, Lcom/ache/replay/SettingsActivity;->bgCountTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a \u00b7 \u989c\u8272\u968f\u673a\u3001\u5927\u5c0f\u4e0d\u7b49 \u00b7 \u5df2\u81ea\u52a8\u964d\u5e27"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 351
    :cond_3
    iget-object v1, p0, Lcom/ache/replay/SettingsActivity;->bgCountTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a \u00b7 \u989c\u8272\u968f\u673a\u3001\u5927\u5c0f\u4e0d\u7b49"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    :goto_0
    return-void
.end method

.method public updateBgTip()V
    .locals 4

    .line 357
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgSpeedTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 358
    return-void

    .line 360
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgSpeed(Landroid/content/Context;)I

    move-result v0

    .line 361
    if-nez v0, :cond_1

    .line 362
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity;->bgSpeedTip:Landroid/widget/TextView;

    const-string v1, "\u9759\u6b62 \u00b7 \u80cc\u666f\u4e0d\u52a8\uff08\u6700\u7701\u7535\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 364
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/SettingsActivity;->bgSpeedTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u901f\u5ea6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / 10 \u00b7 \u7ea6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/high16 v3, 0x42040000    # 33.0f

    int-to-float v0, v0

    div-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79d2\u8f6c\u4e00\u5708"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0
    invoke-static {p0}, Lcom/ache/replay/PageMotion;->close(Landroid/app/Activity;)V
    return-void
.end method
