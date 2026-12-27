.class public Lcom/ache/replay/GalleryActivity;
.super Landroid/app/Activity;
.source "GalleryActivity.java"


# instance fields
.field private final allClips:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private catBox:Landroid/widget/LinearLayout;

.field private cellGap:I

.field private cellThumbH:I

.field private cellThumbW:I

.field private cellW:I

.field private curCat:Ljava/lang/String;

.field private delBtn:Landroid/widget/TextView;

.field private empty:Landroid/widget/TextView;

.field private exportBtn:Landroid/widget/TextView;

.field private gridCols:I

.field private listBox:Landroid/widget/LinearLayout;

.field private listW:I

.field private mCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mPool:Ljava/util/concurrent/ExecutorService;

.field private mRatioBtn:Landroid/widget/TextView;

.field private mUi:Landroid/os/Handler;

.field private selInfo:Landroid/widget/TextView;

.field private final selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private shownWide:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 67
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    .line 68
    const-string v0, "\u5168\u90e8"

    iput-object v0, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/GalleryActivity;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lcom/ache/replay/GalleryActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/GalleryActivity;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/GalleryActivity;->cellThumbW:I

    return p0
.end method

.method static synthetic access$300(Lcom/ache/replay/GalleryActivity;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/GalleryActivity;->cellThumbH:I

    return p0
.end method

.method static synthetic access$400(Lcom/ache/replay/GalleryActivity;)Landroid/util/LruCache;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/GalleryActivity;->mCache:Landroid/util/LruCache;

    return-object p0
.end method

.method static synthetic access$500(Lcom/ache/replay/GalleryActivity;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/GalleryActivity;->mUi:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/ache/replay/GalleryActivity;Ljava/io/File;)Z
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/ache/replay/GalleryActivity;->exportOne(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private addCatChip(Ljava/lang/String;I)V
    .locals 5

    .line 372
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 373
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 374
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 376
    const/16 p2, 0x11

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 377
    const/high16 p2, 0x41800000    # 16.0f

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v4, p2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 378
    const/4 p2, -0x1

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    const/4 p2, 0x0

    if-eqz v0, :cond_0

    .line 380
    sget v0, Lcom/ache/replay/Hos4;->ACCENT:I

    const/4 v2, 0x0

    invoke-static {p0, v0, p2, v2}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_0

    .line 382
    :cond_0
    const v0, -0xd1ccc5

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v0, p2, v2}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 384
    :goto_0
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 385
    const p2, 0x4479c000    # 999.0f

    invoke-static {v1, p2}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 386
    new-instance p2, Lcom/ache/replay/GalleryActivity$7;

    invoke-direct {p2, p0, p1}, Lcom/ache/replay/GalleryActivity$7;-><init>(Lcom/ache/replay/GalleryActivity;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 400
    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 401
    iget-object p2, p0, Lcom/ache/replay/GalleryActivity;->catBox:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    return-void
.end method

.method private clipCard(Ljava/io/File;)Landroid/view/View;
    .locals 14

    .line 551
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 552
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 553
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 554
    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0xdcd8d2

    const/4 v5, 0x0

    invoke-static {p0, v3, v4, v5}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 555
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 556
    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 557
    new-instance v6, Lcom/ache/replay/GalleryActivity$10;

    invoke-direct {v6, p0}, Lcom/ache/replay/GalleryActivity$10;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 563
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 564
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 565
    const v7, -0xdbe5eb

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 566
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 567
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 568
    const-string v9, "\u25b6"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 570
    const/16 v10, 0x11

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 571
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 572
    const/high16 v11, 0x73000000

    const v12, 0x66ffffff

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {p0, v11, v12, v13}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 577
    const/high16 v11, 0x42180000    # 38.0f

    invoke-static {p0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 578
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v11, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v7, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    const v10, 0x4479c000    # 999.0f

    invoke-static {v7, v10}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 580
    new-instance v10, Lcom/ache/replay/GalleryActivity$11;

    invoke-direct {v10, p0, p1}, Lcom/ache/replay/GalleryActivity$11;-><init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 586
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget v10, p0, Lcom/ache/replay/GalleryActivity;->cellThumbH:I

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    invoke-direct {p0, p1, v6}, Lcom/ache/replay/GalleryActivity;->loadThumb(Ljava/io/File;Landroid/widget/ImageView;)V

    .line 588
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v6, "MM-dd HH:mm"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-direct {v6, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 590
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 591
    const-wide/32 v10, 0x100000

    cmp-long v12, v6, v10

    if-ltz v12, :cond_0

    .line 592
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v6, v10

    invoke-virtual {v12, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " MB"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 593
    :cond_0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v11, 0x400

    div-long/2addr v6, v11

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " KB"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 594
    :goto_0
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 595
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, "  "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 596
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 597
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 598
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 599
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 600
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 601
    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 602
    invoke-virtual {v0, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 604
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 605
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 606
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 607
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {p0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 608
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 609
    invoke-static {p1}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 610
    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 611
    sget v9, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 612
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 613
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 614
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v9, v11, v1, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 615
    const v1, 0x476aa8ff

    const/4 v9, 0x0

    invoke-static {p0, v1, v5, v9}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 616
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 618
    const-string v6, ""

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 619
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 620
    sget v6, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 621
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 622
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 623
    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 624
    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 625
    new-instance v2, Lcom/ache/replay/GalleryActivity$12;

    invoke-direct {v2, p0, p1, v1}, Lcom/ache/replay/GalleryActivity$12;-><init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 641
    return-object v0
.end method

.method private computeGrid()V
    .locals 4

    .line 274
    invoke-static {p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v0

    .line 275
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/ache/replay/GalleryActivity;->cellGap:I

    .line 278
    iget v1, p0, Lcom/ache/replay/GalleryActivity;->listW:I

    int-to-float v1, v1

    if-eqz v0, :cond_0

    const/high16 v0, 0x432a0000    # 170.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x43340000    # 180.0f

    :goto_0
    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 279
    iput v0, p0, Lcom/ache/replay/GalleryActivity;->gridCols:I

    .line 280
    iget v1, p0, Lcom/ache/replay/GalleryActivity;->listW:I

    iget v2, p0, Lcom/ache/replay/GalleryActivity;->cellGap:I

    add-int/lit8 v3, v0, -0x1

    mul-int/2addr v2, v3

    sub-int/2addr v1, v2

    div-int/2addr v1, v0

    .line 281
    iput v1, p0, Lcom/ache/replay/GalleryActivity;->cellW:I

    .line 282
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/ache/replay/GalleryActivity;->cellThumbW:I

    .line 283
    int-to-float v0, v1

    invoke-static {p0}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f100000    # 0.5625f

    goto :goto_1

    :cond_1
    const/high16 v1, 0x3f400000    # 0.75f

    :goto_1
    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/ache/replay/GalleryActivity;->cellThumbH:I

    .line 284
    return-void
.end method

.method private exportOne(Ljava/io/File;)Z
    .locals 12

    .line 818
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 819
    const-string v1, "_display_name"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    const-string v1, "mime_type"

    const-string v2, "video/mp4"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 821
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x1

    const-string v3, "is_pending"

    const/16 v4, 0x1d

    if-lt v1, v4, :cond_0

    .line 822
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/\u6e38\u620f\u56de\u5f55"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "relative_path"

    invoke-virtual {v0, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 823
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 825
    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v5, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v5, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 826
    const-string v5, "GalExport"

    const/4 v6, 0x0

    if-nez v1, :cond_1

    .line 827
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "insert \u8fd4\u56de null\uff0c\u65e0\u6cd5\u5199\u5165\u76f8\u518c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u76f8\u518c\u5bfc\u51fa\u5931\u8d25(insert \u8fd4\u56de null): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 829
    return v6

    .line 832
    :cond_1
    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v9, "w"

    invoke-virtual {v8, v1, v9}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    .line 834
    if-eqz v8, :cond_5

    .line 837
    :try_start_1
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 839
    const/high16 v10, 0x10000

    :try_start_2
    new-array v10, v10, [B

    .line 841
    :goto_0
    invoke-virtual {v9, v10}, Ljava/io/FileInputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_2

    .line 842
    invoke-virtual {v8, v10, v6, v11}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 844
    :cond_2
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    .line 845
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v10, v4, :cond_3

    .line 846
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 847
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 848
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v1, v0, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 850
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 851
    nop

    .line 854
    :try_start_3
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 856
    goto :goto_1

    .line 855
    :catch_0
    move-exception p1

    .line 859
    :goto_1
    if-eqz v8, :cond_4

    .line 861
    :try_start_4
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 863
    goto :goto_2

    .line 862
    :catch_1
    move-exception p1

    .line 851
    :cond_4
    :goto_2
    return v2

    .line 853
    :catchall_0
    move-exception v0

    .line 854
    :try_start_5
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 856
    goto :goto_3

    .line 855
    :catch_2
    move-exception v2

    .line 857
    :goto_3
    :try_start_6
    throw v0

    .line 859
    :catchall_1
    move-exception v0

    goto :goto_4

    .line 835
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u65e0\u6cd5\u6253\u5f00\u76f8\u518c\u5199\u5165\u6d41"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 859
    :goto_4
    if-eqz v8, :cond_6

    .line 861
    :try_start_7
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 863
    goto :goto_5

    .line 862
    :catch_3
    move-exception v2

    .line 865
    :cond_6
    :goto_5
    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    .line 866
    :catch_4
    move-exception v0

    .line 871
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u51fa\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 872
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u76f8\u518c\u5bfc\u51fa\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u00b7 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 873
    if-eqz v1, :cond_7

    .line 875
    :try_start_9
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v1, v7, v7}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    .line 877
    goto :goto_6

    .line 876
    :catch_5
    move-exception p1

    .line 879
    :cond_7
    :goto_6
    return v6
.end method

.method private loadThumb(Ljava/io/File;Landroid/widget/ImageView;)V
    .locals 3

    .line 645
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 646
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->mCache:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 647
    if-eqz v1, :cond_0

    .line 648
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 650
    :cond_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 651
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->mPool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/ache/replay/GalleryActivity$13;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/ache/replay/GalleryActivity$13;-><init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 695
    :goto_0
    return-void
.end method

.method private lpBottom(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 888
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 889
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 890
    return-object v0
.end method

.method private lpWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 884
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private setExportEnabled(Z)V
    .locals 4

    .line 725
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 726
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 727
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    .line 728
    if-eqz v0, :cond_2

    .line 729
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 730
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 732
    :cond_2
    return-void
.end method

.method private updateRatioBtn()V
    .locals 3

    .line 267
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    .line 268
    if-eqz v0, :cond_1

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5c01\u9762 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "16:9"

    goto :goto_0

    :cond_0
    const-string v2, "4:3"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    :cond_1
    return-void
.end method

.method private usageHint()Landroid/view/View;
    .locals 8

    .line 505
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 506
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 507
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 508
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 509
    const v2, 0x2effc96b

    const v3, 0x66ffc96b

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4, v2, v3}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 511
    const-string v3, "\u5f00\u542f\u300c\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\u300d\u540e\uff0c\u7247\u6bb5\u4f1a\u81ea\u52a8\u6309\u6e38\u620f\u5206\u7c7b"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 513
    const/16 v5, -0x3695

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 514
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 516
    const-string v2, "\u53bb\u5f00\u542f"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 517
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 518
    sget v2, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 519
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 521
    new-instance v1, Lcom/ache/replay/GalleryActivity$9;

    invoke-direct {v1, p0}, Lcom/ache/replay/GalleryActivity$9;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    return-object v0
.end method


# virtual methods
.method public buildCategories()V
    .locals 5

    .line 340
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->catBox:Landroid/widget/LinearLayout;

    .line 341
    if-nez v0, :cond_0

    .line 342
    return-void

    .line 344
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 345
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 346
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 347
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 348
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-static {v2}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 349
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 350
    nop

    .line 351
    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 352
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v4, v3

    .line 354
    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    goto :goto_0

    .line 356
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 357
    new-instance v0, Lcom/ache/replay/GalleryActivity$6;

    invoke-direct {v0, p0}, Lcom/ache/replay/GalleryActivity$6;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 364
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v2, "\u5168\u90e8"

    invoke-direct {p0, v2, v0}, Lcom/ache/replay/GalleryActivity;->addCatChip(Ljava/lang/String;I)V

    .line 365
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 366
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v2, v1}, Lcom/ache/replay/GalleryActivity;->addCatChip(Ljava/lang/String;I)V

    .line 367
    goto :goto_1

    .line 368
    :cond_3
    return-void
.end method

.method public deleteSelected()V
    .locals 3

    .line 736
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 737
    const-string v0, "请先选择要删除的片段"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 739
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u7247\u6bb5\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "删除后无法恢复。如需保留，请先导出到相册。"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    const-string v2, "\u53d6\u6d88"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/GalleryActivity$14;

    invoke-direct {v1, p0}, Lcom/ache/replay/GalleryActivity$14;-><init>(Lcom/ache/replay/GalleryActivity;)V

    const-string v2, "\u5220\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 752
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 739
    invoke-static {v0}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 754
    :goto_0
    return-void
.end method

.method public exportSelected()V
    .locals 4

    .line 758
    nop

    .line 759
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 760
    const-string v0, "请先选择要导出的片段"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 761
    return-void

    .line 768
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 769
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6b63\u5728\u5bfc\u51fa "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\u7247\u6bb5\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 770
    invoke-direct {p0, v1}, Lcom/ache/replay/GalleryActivity;->setExportEnabled(Z)V

    .line 771
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->mPool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/ache/replay/GalleryActivity$15;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/GalleryActivity$15;-><init>(Lcom/ache/replay/GalleryActivity;Ljava/util/ArrayList;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 802
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 75
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 76
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, v0, Lcom/ache/replay/GalleryActivity;->mPool:Ljava/util/concurrent/ExecutorService;

    .line 77
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, v0, Lcom/ache/replay/GalleryActivity;->mUi:Landroid/os/Handler;

    .line 78
    new-instance v1, Lcom/ache/replay/GalleryActivity$1;

    const/high16 v2, 0xc00000

    invoke-direct {v1, v0, v2}, Lcom/ache/replay/GalleryActivity$1;-><init>(Lcom/ache/replay/GalleryActivity;I)V

    iput-object v1, v0, Lcom/ache/replay/GalleryActivity;->mCache:Landroid/util/LruCache;

    .line 85
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 86
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->glowBackground(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 87
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 88
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 89
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v4

    .line 90
    const/16 v5, 0x190

    const/16 v6, 0x10

    if-ge v4, v5, :cond_0

    .line 91
    move v4, v6

    goto :goto_0

    .line 93
    :cond_0
    const/16 v5, 0x258

    if-ge v4, v5, :cond_1

    const/16 v4, 0x18

    goto :goto_0

    :cond_1
    const/16 v4, 0x28

    .line 95
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v5

    .line 96
    int-to-float v7, v4

    .line 97
    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    if-eqz v5, :cond_2

    const/high16 v10, 0x41800000    # 16.0f

    goto :goto_1

    :cond_2
    const/high16 v10, 0x41f00000    # 30.0f

    :goto_1
    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v2, v8, v10, v7, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    if-eqz v5, :cond_3

    const/16 v5, 0x35c

    goto :goto_2

    :cond_3
    const/16 v5, 0x26c

    :goto_2
    invoke-static {v0, v5, v4}, Lcom/ache/replay/Hos4;->contentWidth(Landroid/content/Context;II)I

    move-result v5

    .line 99
    const/4 v7, -0x1

    if-ne v5, v7, :cond_4

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/GalleryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v10, v4, 0x2

    int-to-float v10, v10

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    sub-int/2addr v8, v10

    goto :goto_3

    .line 102
    :cond_4
    move v8, v5

    .line 104
    :goto_3
    mul-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    invoke-static {v0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v8, v4

    iput v8, v0, Lcom/ache/replay/GalleryActivity;->listW:I

    .line 105
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result v4

    iput-boolean v4, v0, Lcom/ache/replay/GalleryActivity;->shownWide:Z

    .line 106
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GalleryActivity;->computeGrid()V

    .line 107
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 110
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 112
    const-string v6, "回放库"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 114
    iput-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    .line 115
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    sget v15, Lcom/ache/replay/Hos4;->TXT_ACCENT:I

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v15, v9, v7, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 118
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    const v7, -0xdcd8d2

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v0, v7, v10, v9}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    const v7, 0x4479c000    # 999.0f

    invoke-static {v6, v7}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 120
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    new-instance v9, Lcom/ache/replay/GalleryActivity$2;

    invoke-direct {v9, v0}, Lcom/ache/replay/GalleryActivity$2;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->mRatioBtn:Landroid/widget/TextView;

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GalleryActivity;->updateRatioBtn()V

    .line 129
    const-string v6, "点击卡片选择，点击封面上的 ▶ 播放。右上角可调整封面比例。"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 130
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GalleryActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 131
    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 132
    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v6, Landroid/widget/HorizontalScrollView;

    invoke-direct {v6, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v6, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 135
    invoke-virtual {v6, v10}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 136
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    iput-object v8, v0, Lcom/ache/replay/GalleryActivity;->catBox:Landroid/widget/LinearLayout;

    .line 138
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->catBox:Landroid/widget/LinearLayout;

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v10, v9, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 140
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->catBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 141
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 144
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {v6, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 148
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    iput-object v8, v0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    .line 150
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 153
    iget-object v9, v0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    iget v15, v0, Lcom/ache/replay/GalleryActivity;->listW:I

    invoke-direct {v12, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-virtual {v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 155
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 156
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 157
    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 159
    iput-object v6, v0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    .line 160
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 161
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    const v8, -0x655e56

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 162
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    const/16 v11, 0x11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 163
    iget-object v6, v0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    const/high16 v12, 0x42a00000    # 80.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v10, v12, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 164
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 165
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v12, 0x41700000    # 15.0f

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v6, v15, v3, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 167
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 168
    iput-object v3, v0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    .line 169
    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    iget-object v3, v0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 171
    iget-object v3, v0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 173
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 174
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 175
    iput-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    .line 176
    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 177
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    const v9, -0x848e

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v8, v10, v9, v10, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 180
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    const v9, -0xd1ccc5

    invoke-static {v0, v7, v9, v10}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 181
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    invoke-static {v8, v7}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 182
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    new-instance v9, Lcom/ache/replay/GalleryActivity$3;

    invoke-direct {v9, v0}, Lcom/ache/replay/GalleryActivity$3;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 189
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 190
    iget-object v9, v0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 192
    iput-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    .line 193
    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 194
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    const/4 v9, -0x1

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 195
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 196
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v8, v10, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 197
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 198
    iget-object v8, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    invoke-static {v8, v7}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 199
    iget-object v7, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    new-instance v8, Lcom/ache/replay/GalleryActivity$4;

    invoke-direct {v8, v0}, Lcom/ache/replay/GalleryActivity$4;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    iget-object v7, v0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 207
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 208
    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 211
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v3

    .line 214
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 215
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 216
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 217
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 219
    invoke-virtual {v0, v1}, Lcom/ache/replay/GalleryActivity;->setContentView(Landroid/view/View;)V
    invoke-static {v1}, Lcom/ache/replay/GlassUi;->install(Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/ache/replay/PageMotion;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 220
    invoke-static {v0, v2}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 221
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->requestMaxRefreshRate(Landroid/app/Activity;)V

    .line 222
    const/16 v1, 0x3c

    const/16 v2, 0x37


    .line 223
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/GalleryActivity;->refresh()V

    .line 224
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 288
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 289
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->mPool:Ljava/util/concurrent/ExecutorService;

    .line 290
    if-eqz v0, :cond_0

    .line 291
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 293
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->mCache:Landroid/util/LruCache;

    .line 294
    if-eqz v0, :cond_1

    .line 295
    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 297
    :cond_1
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 228
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 229
    invoke-static {p0}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result v0

    .line 230
    iget-boolean v1, p0, Lcom/ache/replay/GalleryActivity;->shownWide:Z

    if-eq v0, v1, :cond_0

    .line 231
    iput-boolean v0, p0, Lcom/ache/replay/GalleryActivity;->shownWide:Z

    .line 232
    invoke-direct {p0}, Lcom/ache/replay/GalleryActivity;->computeGrid()V

    .line 234
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 235
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->renderList()V

    .line 237
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/GalleryActivity;->updateRatioBtn()V

    .line 238
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->updateSelInfo()V

    .line 239
    return-void
.end method

.method public openUsageAccess()V
    .locals 2

    .line 539
    const-string v0, "在系统设置中找到「回刻」，开启「使用情况访问」。"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 541
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/GalleryActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 547
    goto :goto_0

    .line 542
    :catchall_0
    move-exception v0

    .line 544
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/GalleryActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 546
    goto :goto_0

    .line 545
    :catchall_1
    move-exception v0

    .line 548
    :goto_0
    return-void
.end method

.method public playClip(Ljava/io/File;)V
    .locals 2

    .line 532
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/PlayerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 533
    const-string v1, "path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 534
    const/16 v1, 0x72

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/GalleryActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 535
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x72

    if-ne p1, v0, :done

    const/4 v0, -0x1

    if-ne p2, v0, :done

    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->refresh()V

    :done
    return-void
.end method

.method public refresh()V
    .locals 7

    .line 301
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 302
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 303
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->updateSelInfo()V

    .line 304
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 305
    return-void

    .line 307
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 308
    nop

    .line 309
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 310
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 311
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".mp4"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 312
    iget-object v5, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 310
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 316
    :cond_2
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    new-instance v2, Lcom/ache/replay/GalleryActivity$5;

    invoke-direct {v2, p0}, Lcom/ache/replay/GalleryActivity$5;-><init>(Lcom/ache/replay/GalleryActivity;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 322
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    const-string v2, "\u5168\u90e8"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 323
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 324
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 325
    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-static {v4}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 326
    nop

    .line 327
    const/4 v1, 0x1

    .line 330
    :cond_4
    if-nez v1, :cond_5

    .line 331
    iput-object v2, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    .line 334
    :cond_5
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->buildCategories()V

    .line 335
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->renderList()V

    .line 336
    return-void
.end method

.method public renderList()V
    .locals 9

    .line 407
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    .line 408
    if-nez v0, :cond_0

    .line 409
    return-void

    .line 411
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 412
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 413
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 414
    const-string v3, "\u5168\u90e8"

    iget-object v4, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    invoke-static {v2}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 415
    :cond_1
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    :cond_2
    goto :goto_0

    .line 418
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 419
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    .line 420
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 421
    const-string v1, "还没有回放\n\n保存片段后，就能在这里播放。"

    goto :goto_1

    .line 423
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u300c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->curCat:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300d\u91cc\u8fd8\u6ca1\u6709\u7247\u6bb5"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 425
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->empty:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 427
    invoke-direct {p0, v2}, Lcom/ache/replay/GalleryActivity;->setExportEnabled(Z)V

    .line 428
    return-void

    .line 430
    :cond_5
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/ache/replay/GalleryActivity;->setExportEnabled(Z)V

    .line 431
    invoke-static {p0}, Lcom/ache/replay/GameTag;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v3

    const/16 v4, 0xa

    if-nez v3, :cond_6

    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 432
    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/ache/replay/GalleryActivity;->usageHint()Landroid/view/View;

    move-result-object v5

    invoke-direct {p0, v4}, Lcom/ache/replay/GalleryActivity;->lpBottom(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    :cond_6
    .line 438
    :cond_7
    nop

    .line 439
    nop

    .line 440
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    move v4, v2

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 441
    const/4 v6, -0x2

    if-nez v4, :cond_8

    .line 442
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 443
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 444
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget v8, p0, Lcom/ache/replay/GalleryActivity;->listW:I

    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 445
    iget v8, p0, Lcom/ache/replay/GalleryActivity;->cellGap:I

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 446
    iget-object v8, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    :cond_8
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget v8, p0, Lcom/ache/replay/GalleryActivity;->cellW:I

    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 449
    if-lez v4, :cond_9

    .line 450
    iget v6, p0, Lcom/ache/replay/GalleryActivity;->cellGap:I

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 452
    :cond_9
    invoke-direct {p0, v5}, Lcom/ache/replay/GalleryActivity;->clipCard(Ljava/io/File;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    add-int/lit8 v4, v4, 0x1

    .line 454
    iget v5, p0, Lcom/ache/replay/GalleryActivity;->gridCols:I

    if-lt v4, v5, :cond_a

    .line 455
    move v4, v2

    .line 457
    :cond_a
    goto :goto_2

    .line 458
    :cond_b
    if-eqz v4, :cond_c

    if-eqz v3, :cond_c

    .line 459
    :goto_3
    iget v0, p0, Lcom/ache/replay/GalleryActivity;->gridCols:I

    if-ge v4, v0, :cond_c

    .line 460
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 461
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, p0, Lcom/ache/replay/GalleryActivity;->cellW:I

    invoke-direct {v2, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 462
    iget v5, p0, Lcom/ache/replay/GalleryActivity;->cellGap:I

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 463
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    add-int/lit8 v4, v4, 0x1

    .line 465
    goto :goto_3

    .line 467
    :cond_c
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->listBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x28

    const/16 v2, 0x2d

    invoke-static {v0, v1, v2}, Lcom/ache/replay/Hos4;->cascade(Landroid/view/ViewGroup;II)V

    .line 468
    return-void
.end method

.method public toggleRatio()V
    .locals 3

    .line 243
    invoke-static {p0}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result v0

    .line 244
    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lcom/ache/replay/Settings;->setWideThumb(Landroid/content/Context;Z)V

    .line 245
    iput-boolean v0, p0, Lcom/ache/replay/GalleryActivity;->shownWide:Z

    .line 246
    invoke-direct {p0}, Lcom/ache/replay/GalleryActivity;->computeGrid()V

    .line 247
    invoke-direct {p0}, Lcom/ache/replay/GalleryActivity;->updateRatioBtn()V

    .line 250
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "封面比例已切换，已取消选择"

    if-nez v0, :cond_0

    .line 251
    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 255
    :cond_0
    .line 261
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 262
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->renderList()V

    .line 263
    invoke-virtual {p0}, Lcom/ache/replay/GalleryActivity;->updateSelInfo()V

    .line 264
    return-void
.end method

.method public updateSelInfo()V
    .locals 4

    .line 699
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 702
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 705
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity;->allClips:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 706
    const-string v1, "暂无回放 · 用悬浮窗保存片段后在这里查看"

    goto :goto_0

    .line 707
    :cond_1
    const-string v1, "尚未选择 · 点卡片选择，点 ▶ 播放"

    .line 705
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 708
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    const-string v1, "\u5bfc\u51fa\u5230\u76f8\u518c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 709
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    .line 710
    if-eqz v0, :cond_2

    .line 711
    const-string v1, "\u5220\u9664"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 712
    return-void

    .line 714
    :cond_2
    return-void

    .line 716
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->selInfo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9009\u4e2d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u7247\u6bb5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 717
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->exportBtn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u51fa\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 718
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity;->delBtn:Landroid/widget/TextView;

    .line 719
    if-eqz v0, :cond_4

    .line 720
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/ache/replay/GalleryActivity;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 722
    :cond_4
    return-void

    .line 700
    :cond_5
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 0
    invoke-static {p0}, Lcom/ache/replay/PageMotion;->close(Landroid/app/Activity;)V
    return-void
.end method
