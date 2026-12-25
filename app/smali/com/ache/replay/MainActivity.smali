.class public Lcom/ache/replay/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field public static final ACTION_QUICK_START:Ljava/lang/String; = "com.ache.replay.QUICK_START"

.field private static final REQ_CAPTURE:I = 0x3e9

.field private static final REQ_MIC:I = 0x3ea

.field private static final REQ_NOTIF:I = 0x3eb


# instance fields
.field private mAppearanceSignature:Ljava/lang/String;

.field mAnnouncementResumeReady:Z

.field private mHasResumed:Z

.field private mDurValue:Landroid/widget/TextView;

.field private mHelpTxt:Landroid/widget/TextView;

.field private mLastRec:Z

.field private mLastSave:J

.field private mMicAsked:Z

.field private mNotifAsked:Z

.field private mPermValue:Landroid/widget/TextView;

.field private final mRecPoll:Landroid/os/Handler;

.field private final mRecPollTask:Ljava/lang/Runnable;

.field private mStartDesc:Landroid/widget/TextView;

.field private mStartTitle:Landroid/widget/TextView;

.field private mStatCount:Landroid/widget/TextView;

.field private mStatusChip:Landroid/widget/TextView;

.field private mTierValue:Landroid/widget/TextView;

.field private mpm:Landroid/media/projection/MediaProjectionManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/MainActivity;->mMicAsked:Z

    .line 40
    iput-boolean v0, p0, Lcom/ache/replay/MainActivity;->mNotifAsked:Z

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/MainActivity;->mRecPoll:Landroid/os/Handler;

    .line 42
    new-instance v0, Lcom/ache/replay/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/MainActivity$1;-><init>(Lcom/ache/replay/MainActivity;)V

    iput-object v0, p0, Lcom/ache/replay/MainActivity;->mRecPollTask:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/MainActivity;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/ache/replay/MainActivity;->mLastRec:Z

    return p0
.end method

.method static synthetic access$100(Lcom/ache/replay/MainActivity;)J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/ache/replay/MainActivity;->mLastSave:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/ache/replay/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/MainActivity;->mRecPoll:Landroid/os/Handler;

    return-object p0
.end method

.method private countClips()I
    .locals 6

    .line 639
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 640
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 641
    return v1

    .line 643
    :cond_0
    nop

    .line 644
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    aget-object v4, v0, v1

    .line 645
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".mp4"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 646
    add-int/lit8 v3, v3, 0x1

    .line 644
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 649
    :cond_2
    return v3
.end method

.method private currentQuality()[Ljava/lang/String;
    .locals 8

    .line 398
    invoke-static {p0}, Lcom/ache/replay/Settings;->displayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 399
    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I

    move-result v1

    .line 400
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Settings;->resolvedFps(Landroid/content/Context;Landroid/util/DisplayMetrics;I)I

    move-result v2

    .line 401
    invoke-static {v0, v1}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 402
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/ache/replay/Settings;->currentTierName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/ache/replay/Settings;->RESOLUTIONS:[Lcom/ache/replay/Settings$Res;

    aget-object v1, v5, v1

    iget-object v1, v1, Lcom/ache/replay/Settings$Res;->name:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "fps"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    aget v6, v0, v5

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\u00d7"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v6, 0x1

    aget v7, v0, v6

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "fps \u00b7 \u7ea6 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v5

    aget v0, v0, v6

    invoke-static {v4, v0, v2}, Lcom/ache/replay/Settings;->computeBitrate(III)I

    move-result v0

    invoke-static {v0}, Lcom/ache/replay/Settings;->mbPerMinute(I)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "MB/\u5206\u949f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private ensureGameWatch()V
    .locals 2

    .line 281
    invoke-static {p0}, Lcom/ache/replay/Settings;->isGameWatchOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ache/replay/GameWatchService;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 283
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/GameWatchService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 284
    const-string v1, "com.ache.replay.WATCH_START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 285
    invoke-virtual {p0, v0}, Lcom/ache/replay/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    goto :goto_0

    .line 286
    :catchall_0
    move-exception v0

    .line 289
    :cond_0
    :goto_0
    return-void
.end method

.method private hasMicPermission()Z
    .locals 2

    .line 720
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v1}, Lcom/ache/replay/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 721
    :catchall_0
    move-exception v1

    .line 722
    return v0
.end method

.method private hasNotifPermission()Z
    .locals 2

    .line 736
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lcom/ache/replay/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 737
    :catchall_0
    move-exception v1

    .line 738
    return v0
.end method

.method private metricCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 491
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ache/replay/MainActivity;->metricCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private metricCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;
    .locals 7

    .line 495
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 496
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 497
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 499
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->m3Glass(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 501
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 504
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 505
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 507
    const p1, -0x655e56

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 508
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 512
    if-nez p4, :cond_0

    .line 513
    new-instance p4, Landroid/widget/TextView;

    invoke-direct {p4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 515
    :cond_0
    if-eqz p2, :cond_1

    .line 516
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    :cond_1
    const/high16 p2, 0x41c00000    # 24.0f

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 521
    const p2, -0x26221e

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 522
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->wrapParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    .line 523
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 524
    invoke-virtual {v0, p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 526
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 527
    const/high16 p3, 0x41300000    # 11.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 528
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 529
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->wrapParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 530
    const/high16 p3, 0x40800000    # 4.0f

    invoke-static {p0, p3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 531
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    return-object v0
.end method

.method private metricLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 546
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 547
    if-eqz p1, :cond_0

    .line 548
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 550
    :cond_0
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 552
    :goto_0
    if-eqz p1, :cond_1

    .line 553
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 555
    :cond_1
    if-nez p1, :cond_2

    .line 556
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 558
    :cond_2
    return-object v0
.end method

.method private needMic()Z
    .locals 3

    .line 714
    invoke-static {p0}, Lcom/ache/replay/Settings;->getAudioMode(Landroid/content/Context;)I

    move-result v0

    .line 715
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private recentClipsCard()Landroid/view/View;
    .locals 15

    .line 572
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 573
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 574
    const-string v2, ".mp4"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 575
    array-length v4, v0

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v0, v5

    .line 576
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 577
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 575
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 581
    :cond_1
    new-instance v0, Lcom/ache/replay/MainActivity$14;

    invoke-direct {v0, p0}, Lcom/ache/replay/MainActivity$14;-><init>(Lcom/ache/replay/MainActivity;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 588
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, -0x655e56

    if-eqz v0, :cond_2

    .line 589
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 590
    const-string v1, "还没有回放。开启回录后，用悬浮窗保存刚才的画面。"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 591
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 592
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 593
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 594
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 595
    return-object v0

    .line 598
    :cond_2
    invoke-static {p0}, Lcom/ache/replay/Hos4;->m3List(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 599
    const/4 v6, 0x3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 600
    move v7, v3

    :goto_1
    if-ge v7, v6, :cond_5

    .line 601
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 602
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 604
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 605
    const/high16 v10, 0x42500000    # 52.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 606
    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v9, v11, v3, v10, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 607
    invoke-static {p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 610
    const-string v11, "__"

    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    .line 611
    if-ltz v11, :cond_3

    add-int/lit8 v11, v11, 0x2

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_3

    .line 612
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 614
    :cond_3
    invoke-virtual {v10, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 615
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    add-int/lit8 v11, v11, -0x4

    invoke-virtual {v10, v3, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 617
    :cond_4
    const/16 v11, 0x5f

    const/16 v12, 0x20

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    .line 619
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 620
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 621
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 622
    const v10, -0x26221e

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 623
    const/4 v10, 0x1

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 624
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 625
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 628
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v13

    long-to-float v8, v13

    const/high16 v13, 0x49800000    # 1048576.0f

    div-float/2addr v8, v13

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v13, "%.1f M"

    invoke-static {v11, v13, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 630
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 631
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 633
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    .line 635
    :cond_5
    return-object v0
.end method

.method private showPrivacyNoticeIfNeeded()Z
    .locals 4

    .line 361
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "replay_privacy"

    invoke-virtual {p0, v1, v0}, Lcom/ache/replay/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "acked_v1"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 362
    return v0

    .line 364
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u9690\u79c1\u8bf4\u660e"

    .line 365
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "回刻免费使用。请先阅读隐私说明。"

    .line 366
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 374
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u540c\u610f\u5e76\u7ee7\u7eed"

    new-instance v3, Lcom/ache/replay/MainActivity$11;

    invoke-direct {v3, p0}, Lcom/ache/replay/MainActivity$11;-><init>(Lcom/ache/replay/MainActivity;)V

    .line 375
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "退出"

    new-instance v3, Lcom/ache/replay/MainActivity$10;

    invoke-direct {v3, p0}, Lcom/ache/replay/MainActivity$10;-><init>(Lcom/ache/replay/MainActivity;)V

    .line 384
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 390
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    .line 364
    invoke-static {v1}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    const/4 v0, 0x1

    return v0

    .line 392
    :catchall_0
    move-exception v1

    .line 394
    return v0
.end method

.method private space(I)Landroid/view/View;
    .locals 3

    .line 536
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 537
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    return-object v0
.end method

.method private startCard()Landroid/view/View;
    .locals 7

    .line 422
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 423
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 424
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 425
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 428
    const/high16 v2, 0x41a00000    # 20.0f

    sget v3, Lcom/ache/replay/M3;->primaryContainer:I

    invoke-static {p0, v2, v3}, Lcom/ache/replay/Hos4;->m3Glass(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 429
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 430
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 431
    new-instance v3, Lcom/ache/replay/Hos4$RingDot;

    sget v4, Lcom/ache/replay/M3;->onPrimaryContainer:I

    sget v5, Lcom/ache/replay/M3;->onPrimaryContainer:I

    invoke-direct {v3, p0, v4, v5}, Lcom/ache/replay/Hos4$RingDot;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 432
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 434
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 435
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 436
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 437
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 438
    const-string v5, "\u5f00\u59cb\u56de\u5f55"

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    const/high16 v5, 0x41980000    # 19.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 440
    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 441
    const v5, 0x3ca3d70a    # 0.02f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 442
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    iput-object v1, p0, Lcom/ache/replay/MainActivity;->mStartTitle:Landroid/widget/TextView;

    .line 444
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 445
    iput-object v1, p0, Lcom/ache/replay/MainActivity;->mStartDesc:Landroid/widget/TextView;

    .line 446
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->currentQuality()[Ljava/lang/String;

    move-result-object v5

    aget-object v3, v5, v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 447
    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mStartDesc:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 448
    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mStartDesc:Landroid/widget/TextView;

    const v3, -0x655e56

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 449
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->wrapParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 450
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 451
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mStartDesc:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    const v1, 0x4479c000    # 999.0f

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 455
    invoke-static {v0}, Lcom/ache/replay/Hos4;->alive(Landroid/view/View;)V

    .line 456
    new-instance v1, Lcom/ache/replay/MainActivity$12;

    invoke-direct {v1, p0}, Lcom/ache/replay/MainActivity$12;-><init>(Lcom/ache/replay/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    return-object v0
.end method

.method private statusChip()Landroid/view/View;
    .locals 5

    .line 406
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 407
    iput-object v0, p0, Lcom/ache/replay/MainActivity;->mStatusChip:Landroid/widget/TextView;

    .line 408
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v1

    .line 409
    if-eqz v1, :cond_0

    const-string v2, "● 待启动"

    goto :goto_0

    :cond_0
    const-string v2, "● 待授权"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 410
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 411
    if-eqz v1, :cond_1

    const v1, -0x941a58

    goto :goto_1

    :cond_1
    const/16 v1, -0x3695

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 412
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 414
    const v1, 0x4479c000    # 999.0f

    const v2, 0x1cffffff

    invoke-static {p0, v1, v2}, Lcom/ache/replay/Hos4;->liquid(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 415
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 416
    const v2, 0x800003

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 417
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    return-object v1
.end method

.method private wrapParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 542
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public checkOverlay()V
    .locals 4

    .line 654
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 655
    const-string v0, "请允许「显示在其他应用上层」，以使用悬浮窗。"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 657
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 659
    goto :goto_0

    .line 658
    :catch_0
    move-exception v0

    .line 661
    :cond_0
    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 744
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 745
    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_1

    .line 746
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 747
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/ReplayService;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 748
    const-string v1, "com.ache.replay.START"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 749
    const-string v1, "resultCode"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 750
    const-string p2, "data"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 751
    invoke-virtual {p0, p1}, Lcom/ache/replay/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 752
    const-string p1, "回录已开始，可以切到游戏"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 753
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/ache/replay/MainActivity$15;

    invoke-direct {p2, p0}, Lcom/ache/replay/MainActivity$15;-><init>(Lcom/ache/replay/MainActivity;)V

    const-wide/16 v0, 0x384

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 759
    return-void

    .line 761
    :cond_0
    const-string p1, "录屏授权已取消"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 763
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 55
    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    const-string v0, "media_projection"

    invoke-virtual {v1, v0}, Lcom/ache/replay/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    iput-object v0, v1, Lcom/ache/replay/MainActivity;->mpm:Landroid/media/projection/MediaProjectionManager;

    .line 59
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/ErrorLog;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    goto :goto_0

    .line 60
    :catchall_0
    move-exception v0

    .line 63
    :goto_0
    :try_start_1
    nop
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 65
    goto :goto_1

    .line 64
    :catchall_1
    move-exception v0

    :goto_1
    .line 76
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->showPrivacyNoticeIfNeeded()Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    :try_start_3
    const/4 v0, 0x1
    iput-boolean v0, v1, Lcom/ache/replay/MainActivity;->mAnnouncementResumeReady:Z

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/UpdateChecker;->checkOnLaunch(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 80
    goto :goto_3

    .line 79
    :catchall_3
    move-exception v0

    .line 84
    :cond_1
    :goto_3
    .line 102
    :goto_4
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->glowBackground(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 105
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 106
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v4

    .line 107
    const/16 v5, 0x190

    const/16 v6, 0x10

    if-ge v4, v5, :cond_2

    .line 108
    move v4, v6

    goto :goto_5

    .line 110
    :cond_2
    const/16 v5, 0x258

    if-ge v4, v5, :cond_3

    const/16 v4, 0x18

    goto :goto_5

    :cond_3
    const/16 v4, 0x28

    .line 112
    :goto_5
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v5

    .line 113
    if-eqz v5, :cond_4

    goto :goto_6

    :cond_4
    const/16 v6, 0x1e

    .line 114
    :goto_6
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 116
    int-to-float v8, v4

    .line 117
    invoke-static {v1, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v10, v6

    invoke-static {v1, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v1, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    add-int/lit8 v6, v6, 0x6

    int-to-float v6, v6

    invoke-static {v1, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v7, v9, v10, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v6

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isTwoPane(Landroid/content/Context;)Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_5

    const/16 v8, 0xf0

    goto :goto_7

    :cond_5
    move v8, v9

    :goto_7
    sub-int/2addr v6, v8

    .line 121
    nop

    .line 122
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isTwoPane(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v5, 0x384

    goto :goto_8

    :cond_6
    if-eqz v5, :cond_7

    const/16 v5, 0x2f8

    goto :goto_8

    :cond_7
    const/16 v5, 0x230

    :goto_8
    mul-int/lit8 v8, v4, 0x2

    sub-int/2addr v6, v8

    .line 123
    const/16 v8, 0x140

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 122
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 121
    invoke-static {v1, v5, v4}, Lcom/ache/replay/Hos4;->contentWidth(Landroid/content/Context;II)I

    move-result v4

    .line 124
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 130
    sget v8, Lcom/ache/replay/R$string;->app_name:I
    invoke-virtual {v1, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v8

    invoke-static {v1, v8}, Lcom/ache/replay/Hos4;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->statusChip()Landroid/view/View;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    const-string v6, "刚才那一刻，随手存下来"

    invoke-static {v1, v6}, Lcom/ache/replay/Hos4;->subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 134
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->wrapParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 135
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v1, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 136
    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const/16 v6, 0x16

    invoke-direct {v1, v6}, Lcom/ache/replay/MainActivity;->space(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->startCard()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    const/16 v6, 0xe

    invoke-direct {v1, v6}, Lcom/ache/replay/MainActivity;->space(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 143
    iput-object v8, v1, Lcom/ache/replay/MainActivity;->mDurValue:Landroid/widget/TextView;

    .line 147
    const/4 v13, 0x0

    const-string v14, "最多保留最近这段"

    const-string v15, "\u56de\u5f55\u65f6\u957f"

    invoke-direct {v1, v15, v13, v14, v8}, Lcom/ache/replay/MainActivity;->metricCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v8

    .line 148
    invoke-direct {v1, v9}, Lcom/ache/replay/MainActivity;->metricLp(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v6, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    const/high16 v13, 0x41d00000    # 26.0f

    invoke-static {v8, v13}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 150
    new-instance v14, Lcom/ache/replay/MainActivity$4;

    invoke-direct {v14, v1}, Lcom/ache/replay/MainActivity$4;-><init>(Lcom/ache/replay/MainActivity;)V

    invoke-virtual {v8, v14}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/ache/replay/MainActivity;->mStatCount:Landroid/widget/TextView;

    .line 159
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->countClips()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v14, "已保存片段"

    iget-object v15, v1, Lcom/ache/replay/MainActivity;->mStatCount:Landroid/widget/TextView;

    const-string v12, "回放库"

    invoke-direct {v1, v12, v8, v14, v15}, Lcom/ache/replay/MainActivity;->metricCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v8

    .line 160
    invoke-direct {v1, v3}, Lcom/ache/replay/MainActivity;->metricLp(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    invoke-static {v8, v13}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 162
    new-instance v12, Lcom/ache/replay/MainActivity$5;

    invoke-direct {v12, v1}, Lcom/ache/replay/MainActivity$5;-><init>(Lcom/ache/replay/MainActivity;)V

    invoke-virtual {v8, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    const-string v6, "\u8bbe\u7f6e"

    invoke-static {v1, v6}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    new-instance v6, Lcom/ache/replay/MainActivity$6;

    invoke-direct {v6, v1}, Lcom/ache/replay/MainActivity$6;-><init>(Lcom/ache/replay/MainActivity;)V

    const-string v8, "\u5f55\u5236\u8bbe\u7f6e"

    const-string v12, " "

    invoke-static {v1, v8, v12, v3, v6}, Lcom/ache/replay/Hos4;->actionRowLiquid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 180
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v1, Lcom/ache/replay/MainActivity;->mTierValue:Landroid/widget/TextView;

    .line 181
    const v8, 0x4479c000    # 999.0f

    invoke-static {v6, v8}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 184
    new-instance v12, Lcom/ache/replay/MainActivity$7;

    invoke-direct {v12, v1}, Lcom/ache/replay/MainActivity$7;-><init>(Lcom/ache/replay/MainActivity;)V

    const-string v13, "\u5916\u89c2\u4e0e\u63d0\u9192"

    const-string v14, "主题 · 悬浮窗 · 游戏提醒"

    invoke-static {v1, v13, v14, v3, v12}, Lcom/ache/replay/Hos4;->actionRowLiquid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v12

    .line 190
    invoke-static {v12, v8}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 194
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_8

    const-string v13, "\u5df2\u6388\u6743"

    goto :goto_9

    :cond_8
    const-string v13, "\u672a\u6388\u6743"

    :goto_9
    new-instance v14, Lcom/ache/replay/MainActivity$8;

    invoke-direct {v14, v1}, Lcom/ache/replay/MainActivity$8;-><init>(Lcom/ache/replay/MainActivity;)V

    const-string v15, "悬浮窗权限"

    invoke-static {v1, v15, v13, v9, v14}, Lcom/ache/replay/Hos4;->actionRowLiquid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 200
    invoke-static {v13, v8}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 202
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3List(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 203
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 204
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 206
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x1

    invoke-direct {v14, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/ache/replay/MainActivity$AnnouncementClick;
    invoke-direct {v6, v1}, Lcom/ache/replay/MainActivity$AnnouncementClick;-><init>(Landroid/app/Activity;)V
    const-string v12, "\u516c\u544a"
    const-string v14, "\u67e5\u770b\u6700\u65b0\u516c\u544a"
    invoke-static {v1, v12, v14, v3, v6}, Lcom/ache/replay/Hos4;->actionRowLiquid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    move-result-object v6
    invoke-static {v1}, Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v12
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const v12, 0x4479c000
    invoke-static {v6, v12}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v8, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 209
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/ache/replay/MainActivity;->mPermValue:Landroid/widget/TextView;

    .line 214
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v1, Lcom/ache/replay/MainActivity;->mHelpTxt:Landroid/widget/TextView;

    .line 215
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 216
    iget-object v6, v1, Lcom/ache/replay/MainActivity;->mHelpTxt:Landroid/widget/TextView;

    const v8, -0x655e56

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v6

    .line 218
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    const/high16 v12, 0x41e00000    # 28.0f

    invoke-static {v1, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 220
    invoke-static {v1, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 221
    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 224
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 228
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isTwoPane(Landroid/content/Context;)Z

    move-result v3

    const/high16 v4, 0x43700000    # 240.0f

    const-string v6, "\u9996\u9875"

    if-eqz v3, :cond_9

    .line 229
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    invoke-static {v1, v6}, Lcom/ache/replay/Hos4;->m3NavRail(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 232
    invoke-static {v1, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v8, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 235
    goto :goto_a

    .line 237
    :cond_9
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isTwoPane(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 238
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 239
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 240
    invoke-static {v1, v6}, Lcom/ache/replay/Hos4;->m3NavRail(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 241
    invoke-static {v1, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v8, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 240
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 244
    goto :goto_a

    .line 245
    :cond_a
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 248
    :goto_a
    invoke-virtual {v1, v0}, Lcom/ache/replay/MainActivity;->setContentView(Landroid/view/View;)V
    invoke-static {v0}, Lcom/ache/replay/GlassUi;->install(Landroid/view/View;)V

    .line 249
    invoke-static {v1, v7}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 250
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->requestMaxRefreshRate(Landroid/app/Activity;)V

    .line 251
    const/16 v0, 0x46

    const/16 v2, 0x37

    invoke-static {v5, v0, v2}, Lcom/ache/replay/Hos4;->cascade(Landroid/view/ViewGroup;II)V

    .line 252
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.ache.replay.QUICK_START"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 253
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/ache/replay/MainActivity$9;

    invoke-direct {v2, v1}, Lcom/ache/replay/MainActivity$9;-><init>(Lcom/ache/replay/MainActivity;)V

    const-wide/16 v3, 0x190

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 260
    :cond_b
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 768
    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 769
    const-string v0, "\u754c\u9762\u5173\u95ed"

    invoke-static {p0, v0}, Lcom/ache/replay/ErrorLog;->endSession(Landroid/content/Context;Ljava/lang/String;)V

    .line 771
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 772
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 276
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 277
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mRecPoll:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mRecPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 278
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 728
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 729
    const/16 p2, 0x3ea

    if-eq p1, p2, :cond_0

    const/16 p2, 0x3eb

    if-ne p1, p2, :cond_1

    .line 730
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->requestPermission()V

    .line 732
    :cond_1
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 264
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/ache/replay/Appearance;->signature(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mAppearanceSignature:Ljava/lang/String;
    if-eqz v1, :appearance_current
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :appearance_current
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    return-void
    :appearance_current
    iput-object v0, p0, Lcom/ache/replay/MainActivity;->mAppearanceSignature:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/ache/replay/MainActivity;->mHasResumed:Z
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/ache/replay/MainActivity;->mHasResumed:Z
    if-eqz v0, :announcement_resume_done
    iget-boolean v0, p0, Lcom/ache/replay/MainActivity;->mAnnouncementResumeReady:Z
    if-eqz v0, :announcement_resume_done
    const-string v0, "replay_privacy"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "acked_v1"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :announcement_resume_done
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->checkOnLaunch(Landroid/app/Activity;)V
    :announcement_resume_done

    .line 266
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->beginIfNeeded(Landroid/content/Context;)V

    .line 267
    invoke-static {p0}, Lcom/ache/replay/Integrity;->guard(Landroid/app/Activity;)V

    .line 268
    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->refreshDynamic()V

    .line 269
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->ensureGameWatch()V

    .line 270
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mRecPoll:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mRecPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 271
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mRecPoll:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/MainActivity;->mRecPollTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 272
    return-void
.end method

.method public onStartTapped()V
    .locals 3

    .line 467
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v0

    if-nez v0, :cond_0

    .line 468
    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->requestPermission()V

    goto :goto_0

    .line 470
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "停止回录？"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "停止后，未保存的缓冲会清除。已保存的回放会保留。"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    const-string v2, "继续回录"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/MainActivity$13;

    invoke-direct {v1, p0}, Lcom/ache/replay/MainActivity$13;-><init>(Lcom/ache/replay/MainActivity;)V

    const-string v2, "\u505c\u6b62"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 470
    invoke-static {v0}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 488
    :goto_0
    return-void
.end method

.method public open(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 563
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 564
    return-void
.end method

.method public refreshDynamic()V
    .locals 7

    .line 294
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->currentQuality()[Ljava/lang/String;

    move-result-object v0

    .line 295
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v1

    .line 296
    invoke-static {p0}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result v2

    .line 297
    if-le v1, v2, :cond_0

    .line 298
    invoke-static {p0, v2}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 299
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v1

    .line 301
    :cond_0
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v2

    .line 302
    iput-boolean v2, p0, Lcom/ache/replay/MainActivity;->mLastRec:Z

    .line 303
    invoke-static {}, Lcom/ache/replay/ReplayService;->lastSaveAt()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/ache/replay/MainActivity;->mLastSave:J

    .line 304
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mDurValue:Landroid/widget/TextView;

    .line 305
    if-eqz v3, :cond_1

    .line 306
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "s"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    :cond_1
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mStatCount:Landroid/widget/TextView;

    .line 309
    if-eqz v3, :cond_2

    .line 312
    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->countClips()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    :cond_2
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mTierValue:Landroid/widget/TextView;

    .line 315
    if-eqz v3, :cond_3

    .line 316
    const/4 v4, 0x0

    aget-object v4, v0, v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    :cond_3
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mStartTitle:Landroid/widget/TextView;

    .line 319
    const v4, -0x848e

    if-eqz v3, :cond_6

    .line 320
    if-eqz v2, :cond_4

    const-string v5, "停止回录"

    goto :goto_0

    :cond_4
    const-string v5, "\u5f00\u59cb\u56de\u5f55"

    :goto_0
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mStartTitle:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    const/4 v5, -0x1

    :goto_1
    invoke-static {v3, v5}, Lcom/ache/replay/Hos4;->animateTextColor(Landroid/widget/TextView;I)V

    .line 323
    :cond_6
    iget-object v3, p0, Lcom/ache/replay/MainActivity;->mStartDesc:Landroid/widget/TextView;

    .line 324
    const-string v5, " \u79d2"

    if-eqz v3, :cond_8

    .line 325
    if-eqz v2, :cond_7

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "用屏幕边缘的悬浮窗保存最近 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 328
    :cond_7
    const/4 v6, 0x1

    aget-object v0, v0, v6

    .line 330
    :goto_2
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    :cond_8
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mHelpTxt:Landroid/widget/TextView;

    .line 333
    if-eqz v0, :cond_9

    .line 334
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "1. 允许回刻显示在其他应用上层\n2. 点击「开始回录」，在系统弹窗中确认录屏\n3. 切到游戏，用悬浮窗保存最近 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    :cond_9
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mStatusChip:Landroid/widget/TextView;

    .line 337
    const/16 v1, -0x3695

    if-eqz v0, :cond_d

    .line 338
    if-eqz v2, :cond_a

    .line 339
    const-string v2, "● 回录中"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mStatusChip:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_5

    .line 342
    :cond_a
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0

    .line 343
    iget-object v2, p0, Lcom/ache/replay/MainActivity;->mStatusChip:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    const-string v3, "● 待启动"

    goto :goto_3

    :cond_b
    const-string v3, "● 待授权"

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    iget-object v2, p0, Lcom/ache/replay/MainActivity;->mStatusChip:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    const v0, -0x941a58

    goto :goto_4

    :cond_c
    move v0, v1

    :goto_4
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    :cond_d
    :goto_5
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mPermValue:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    .line 348
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0

    .line 349
    iget-object v2, p0, Lcom/ache/replay/MainActivity;->mPermValue:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    const-string v3, "\u5df2\u6388\u6743"

    goto :goto_6

    :cond_e
    const-string v3, "\u672a\u6388\u6743"

    :goto_6
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object v2, p0, Lcom/ache/replay/MainActivity;->mPermValue:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    sget v1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    :cond_f
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 352
    :cond_10
    return-void
.end method

.method public requestPermission()V
    .locals 4

    .line 665
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "正在回录 · 用悬浮窗保存最近 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79d2"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 667
    return-void

    .line 673
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 674
    const-string v0, "请允许「显示在其他应用上层」，以使用悬浮窗。"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 675
    invoke-virtual {p0}, Lcom/ache/replay/MainActivity;->checkOverlay()V

    .line 676
    return-void

    .line 678
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v0, v2, :cond_2

    iget-boolean v0, p0, Lcom/ache/replay/MainActivity;->mNotifAsked:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->hasNotifPermission()Z

    move-result v0

    if-nez v0, :cond_2

    .line 679
    iput-boolean v1, p0, Lcom/ache/replay/MainActivity;->mNotifAsked:Z

    .line 680
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3eb

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1

    .line 681
    :cond_2
    iget-boolean v0, p0, Lcom/ache/replay/MainActivity;->mMicAsked:Z

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->needMic()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/ache/replay/MainActivity;->hasMicPermission()Z

    move-result v0

    if-nez v0, :cond_3

    .line 682
    iput-boolean v1, p0, Lcom/ache/replay/MainActivity;->mMicAsked:Z

    .line 683
    const-string v0, "android.permission.RECORD_AUDIO"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ea

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1

    .line 691
    :cond_3
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v0, v2, :cond_5

    .line 696
    invoke-static {p0}, Lcom/ache/replay/Settings;->getScope(Landroid/content/Context;)I

    move-result v0

    if-ne v0, v1, :cond_4

    .line 697
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mpm:Landroid/media/projection/MediaProjectionManager;

    .line 698
    invoke-static {}, Landroid/media/projection/MediaProjectionConfig;->createConfigForUserChoice()Landroid/media/projection/MediaProjectionConfig;

    move-result-object v2

    .line 697
    invoke-virtual {v0, v2}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent(Landroid/media/projection/MediaProjectionConfig;)Landroid/content/Intent;

    move-result-object v0

    goto :goto_0

    .line 700
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mpm:Landroid/media/projection/MediaProjectionManager;

    .line 701
    invoke-static {}, Landroid/media/projection/MediaProjectionConfig;->createConfigForDefaultDisplay()Landroid/media/projection/MediaProjectionConfig;

    move-result-object v2

    .line 700
    invoke-virtual {v0, v2}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent(Landroid/media/projection/MediaProjectionConfig;)Landroid/content/Intent;

    move-result-object v0

    goto :goto_0

    .line 704
    :cond_5
    iget-object v0, p0, Lcom/ache/replay/MainActivity;->mpm:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    .line 706
    :goto_0
    const/16 v2, 0x3e9

    invoke-virtual {p0, v0, v2}, Lcom/ache/replay/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 709
    goto :goto_1

    .line 707
    :catch_0
    move-exception v0

    .line 708
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "无法打开录屏授权："

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 711
    :goto_1
    return-void
.end method
