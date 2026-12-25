.class public Lcom/ache/replay/Hos4$Segmented;
.super Ljava/lang/Object;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Segmented"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private cur:I

.field private final drag:[Lcom/ache/replay/Hos4$DragPick;

.field private draggingTouch:Z

.field private final indicator:Landroid/view/View;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private placed:Z

.field public final view:Landroid/widget/FrameLayout;

.field private wobble:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 1354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1350
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    .line 1351
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    .line 1352
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/ache/replay/Hos4$DragPick;

    iput-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->drag:[Lcom/ache/replay/Hos4$DragPick;

    .line 1355
    new-instance v1, Lcom/ache/replay/Hos4$Segmented$1;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/Hos4$Segmented$1;-><init>(Lcom/ache/replay/Hos4$Segmented;Landroid/content/Context;)V

    .line 1366
    iput-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    .line 1367
    const/high16 v2, 0x3f000000    # 0.5f

    sget v3, Lcom/ache/replay/Appearance;->surface:I

    const/4 v4, 0x0

    invoke-static {p1, v3, v4, v2}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1368
    new-instance v2, Lcom/ache/replay/Hos4$Segmented$2;

    invoke-direct {v2, p0, p1}, Lcom/ache/replay/Hos4$Segmented$2;-><init>(Lcom/ache/replay/Hos4$Segmented;Landroid/content/Context;)V

    .line 1380
    iput-object v2, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    .line 1381
    sget v3, Lcom/ache/replay/Hos4;->ACCENT:I

    const/4 v5, 0x0

    invoke-static {p1, v3, v4, v5}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1382
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p1, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1383
    return-void
.end method

.method static synthetic access$1000(Lcom/ache/replay/Hos4$Segmented;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 1343
    iget-object p0, p0, Lcom/ache/replay/Hos4$Segmented;->anim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/ache/replay/Hos4$Segmented;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 1343
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented;->anim:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$400(Lcom/ache/replay/Hos4$Segmented;)[Lcom/ache/replay/Hos4$DragPick;
    .locals 0

    .line 1343
    iget-object p0, p0, Lcom/ache/replay/Hos4$Segmented;->drag:[Lcom/ache/replay/Hos4$DragPick;

    return-object p0
.end method

.method static synthetic access$500(Lcom/ache/replay/Hos4$Segmented;)Ljava/util/List;
    .locals 0

    .line 1343
    iget-object p0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/ache/replay/Hos4$Segmented;)Z
    .locals 0

    .line 1343
    iget-boolean p0, p0, Lcom/ache/replay/Hos4$Segmented;->draggingTouch:Z

    return p0
.end method

.method static synthetic access$602(Lcom/ache/replay/Hos4$Segmented;Z)Z
    .locals 0

    .line 1343
    iput-boolean p1, p0, Lcom/ache/replay/Hos4$Segmented;->draggingTouch:Z

    return p1
.end method

.method static synthetic access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;
    .locals 0

    .line 1343
    iget-object p0, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lcom/ache/replay/Hos4$Segmented;)Z
    .locals 0

    .line 1343
    iget-boolean p0, p0, Lcom/ache/replay/Hos4$Segmented;->placed:Z

    return p0
.end method

.method static synthetic access$802(Lcom/ache/replay/Hos4$Segmented;Z)Z
    .locals 0

    .line 1343
    iput-boolean p1, p0, Lcom/ache/replay/Hos4$Segmented;->placed:Z

    return p1
.end method

.method static synthetic access$900(Lcom/ache/replay/Hos4$Segmented;)I
    .locals 0

    .line 1343
    iget p0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    return p0
.end method


# virtual methods
.method public addItem(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V
    .locals 5

    .line 1386
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1387
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1388
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1389
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1390
    instance-of v3, p1, Landroid/text/Spanned;

    if-eqz v3, :cond_0

    move-object v3, p1

    check-cast v3, Landroid/text/Spanned;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const-class v4, Landroid/text/style/RelativeSizeSpan;

    invoke-interface {v3, v2, p1, v4}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/text/style/RelativeSizeSpan;

    array-length p1, p1

    if-lez p1, :cond_0

    .line 1391
    const/high16 p1, 0x40400000    # 3.0f

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, p1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1393
    :cond_0
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1394
    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1395
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v2, v4, p1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1396
    const/4 p1, -0x1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1397
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1398
    if-eqz p2, :cond_1

    .line 1399
    const p1, 0x4479c000    # 999.0f

    invoke-static {v1, p1}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 1400
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1402
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1403
    return-void
.end method

.method public build()V
    .locals 7

    .line 1406
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1407
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1408
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1409
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1410
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1411
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1412
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, -0x2

    if-eqz v3, :cond_0

    .line 1413
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 1415
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1416
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->drag:[Lcom/ache/replay/Hos4$DragPick;

    new-instance v3, Lcom/ache/replay/Hos4$DragPick;

    iget-object v4, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    new-instance v5, Lcom/ache/replay/Hos4$Segmented$3;

    invoke-direct {v5, p0, v1}, Lcom/ache/replay/Hos4$Segmented$3;-><init>(Lcom/ache/replay/Hos4$Segmented;Landroid/widget/LinearLayout;)V

    invoke-direct {v3, v4, v5}, Lcom/ache/replay/Hos4$DragPick;-><init>(Landroid/view/View;Lcom/ache/replay/Hos4$DragPick$Host;)V

    aput-object v3, v0, v2

    .line 1429
    return-void
.end method

.method public cancelAnim()V
    .locals 2

    .line 1497
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->anim:Landroid/animation/ValueAnimator;

    .line 1498
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1499
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1500
    iput-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->anim:Landroid/animation/ValueAnimator;

    .line 1502
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->wobble:Landroid/animation/ValueAnimator;

    .line 1503
    if-eqz v0, :cond_1

    .line 1504
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1505
    iput-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->wobble:Landroid/animation/ValueAnimator;

    .line 1507
    :cond_1
    return-void
.end method

.method public clearSelection()V
    .locals 4

    .line 1462
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    if-gez v0, :cond_0

    .line 1463
    return-void

    .line 1465
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    .line 1466
    iget-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1467
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1468
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v2, v0}, Lcom/ache/replay/Hos4;->animateTextColor(Landroid/widget/TextView;I)V

    goto :goto_0

    .line 1470
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :cond_2

    .line 1471
    return-void

    .line 1473
    :cond_2
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$Segmented;->cancelAnim()V

    .line 1474
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 1475
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 1476
    const-wide/16 v2, 0xb4

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1477
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1478
    new-instance v2, Lcom/ache/replay/Hos4$Segmented$4;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/Hos4$Segmented$4;-><init>(Lcom/ache/replay/Hos4$Segmented;I)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1484
    iput-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->anim:Landroid/animation/ValueAnimator;

    .line 1485
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 1486
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public itemAt(I)Landroid/widget/TextView;
    .locals 1

    .line 1440
    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 1443
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1

    .line 1441
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public selected()I
    .locals 1

    .line 1436
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    return v0
.end method

.method public setIndicatorWidth(I)V
    .locals 2

    .line 1528
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1529
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-eq v1, p1, :cond_0

    .line 1530
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1531
    iget-object p1, p0, Lcom/ache/replay/Hos4$Segmented;->indicator:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1533
    :cond_0
    return-void
.end method

.method public setItemDimmed(IZ)V
    .locals 1

    .line 1489
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 1492
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    const p2, 0x3ea3d70a    # 0.32f

    goto :goto_0

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1493
    return-void

    .line 1490
    :cond_2
    :goto_1
    return-void
.end method

.method public setItemLabel(ILjava/lang/CharSequence;)V
    .locals 0

    .line 1447
    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$Segmented;->itemAt(I)Landroid/widget/TextView;

    move-result-object p1

    .line 1448
    if-eqz p1, :cond_0

    .line 1449
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1451
    :cond_0
    return-void
.end method

.method public setItemVisible(IZ)V
    .locals 0

    .line 1454
    invoke-virtual {p0, p1}, Lcom/ache/replay/Hos4$Segmented;->itemAt(I)Landroid/widget/TextView;

    move-result-object p1

    .line 1455
    if-nez p1, :cond_0

    .line 1456
    return-void

    .line 1458
    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1459
    return-void
.end method

.method public setSelected(IZ)V
    .locals 5

    .line 1536
    if-ltz p1, :cond_5

    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_3

    .line 1539
    :cond_0
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1540
    :goto_0
    iput p1, p0, Lcom/ache/replay/Hos4$Segmented;->cur:I

    .line 1541
    nop

    :goto_1
    iget-object v3, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 1542
    iget-object v3, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v4, -0x1

    invoke-static {v3, v4}, Lcom/ache/replay/Hos4;->animateTextColor(Landroid/widget/TextView;I)V

    .line 1541
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1545
    :cond_2
    iget-object v1, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v3, Lcom/ache/replay/M3;->onPrimary:I

    invoke-static {v1, v3}, Lcom/ache/replay/Hos4;->animateTextColor(Landroid/widget/TextView;I)V

    .line 1546
    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/ache/replay/Hos4$Segmented;->placed:Z

    if-eqz v0, :cond_4

    .line 1547
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-boolean v1, p0, Lcom/ache/replay/Hos4$Segmented;->draggingTouch:Z

    if-eqz v1, :cond_3

    const v1, 0x3d8f5c29    # 0.07f

    goto :goto_2

    :cond_3
    const v1, 0x3df5c28f    # 0.12f

    :goto_2
    invoke-static {v0, v1, v2}, Lcom/ache/replay/Hos4;->pop(Landroid/view/View;FZ)V

    .line 1548
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/ache/replay/Hos4;->flash(Landroid/view/View;)V

    .line 1550
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/Hos4$Segmented$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/ache/replay/Hos4$Segmented$6;-><init>(Lcom/ache/replay/Hos4$Segmented;IZ)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 1642
    return-void

    .line 1537
    :cond_5
    :goto_3
    return-void
.end method

.method public size()I
    .locals 1

    .line 1432
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public wobbleInPlace(FI)V
    .locals 3

    .line 1511
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1512
    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1513
    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_POP:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1514
    new-instance v1, Lcom/ache/replay/Hos4$Segmented$5;

    invoke-direct {v1, p0, p2, p1}, Lcom/ache/replay/Hos4$Segmented$5;-><init>(Lcom/ache/replay/Hos4$Segmented;IF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1522
    iput-object v0, p0, Lcom/ache/replay/Hos4$Segmented;->wobble:Landroid/animation/ValueAnimator;

    .line 1523
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1524
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
