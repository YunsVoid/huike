.class final Lcom/ache/replay/GameTagActivity$AppPickAdapter;
.super Landroid/widget/BaseAdapter;
.source "GameTagActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/GameTagActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AppPickAdapter"
.end annotation


# instance fields
.field private final icons:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private final shown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GameTagActivity$AppItem;",
            ">;"
        }
    .end annotation
.end field

.field private final src:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GameTagActivity$AppItem;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ache/replay/GameTagActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GameTagActivity$AppItem;",
            ">;)V"
        }
    .end annotation

    .line 435
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 431
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    .line 432
    new-instance p1, Landroid/util/LruCache;

    const/16 v0, 0x78

    invoke-direct {p1, v0}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->icons:Landroid/util/LruCache;

    .line 436
    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->src:Ljava/util/ArrayList;

    .line 437
    const-string p1, ""

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->apply(Ljava/lang/String;Z)V

    .line 438
    return-void
.end method


# virtual methods
.method apply(Ljava/lang/String;Z)V
    .locals 4

    .line 441
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 442
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 443
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->src:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/GameTagActivity$AppItem;

    .line 444
    if-eqz p2, :cond_1

    iget-object v2, v1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-static {v2}, Lcom/ache/replay/GameTag;->isBuiltin(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 445
    goto :goto_1

    .line 447
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lcom/ache/replay/GameTagActivity$AppItem;->label:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 448
    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 449
    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 450
    goto :goto_1

    .line 452
    :cond_2
    iget-object v2, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 453
    goto :goto_1

    .line 454
    :cond_3
    invoke-virtual {p0}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->notifyDataSetChanged()V

    .line 455
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/ache/replay/GameTagActivity$AppItem;
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ache/replay/GameTagActivity$AppItem;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 428
    invoke-virtual {p0, p1}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->getItem(I)Lcom/ache/replay/GameTagActivity$AppItem;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 469
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 475
    instance-of p3, p2, Landroid/widget/LinearLayout;

    const/16 v0, 0x3eb

    const/16 v1, 0x3ea

    const/16 v2, 0x3e9

    if-eqz p3, :cond_0

    .line 476
    check-cast p2, Landroid/widget/LinearLayout;

    goto/16 :goto_0

    .line 478
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 479
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 480
    const/16 v3, 0x10

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 481
    iget-object v3, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    .line 482
    invoke-static {v7, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v7, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-static {v7, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 481
    invoke-virtual {p2, v3, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 483
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 484
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setId(I)V

    .line 485
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    .line 486
    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {v5, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-static {v7, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 485
    invoke-virtual {p2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 488
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 489
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 490
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setId(I)V

    .line 491
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 492
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 493
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 494
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 495
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setId(I)V

    .line 496
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 497
    const v5, -0x655e56

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 498
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 499
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, p3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 500
    iget-object p3, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p3, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 501
    invoke-virtual {p2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    :goto_0
    iget-object p3, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->shown:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ache/replay/GameTagActivity$AppItem;

    .line 504
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 506
    iget-object v1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-static {v1}, Lcom/ache/replay/GameTag;->isBuiltin(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "  \u00b7  \u5df2\u5185\u7f6e"

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 505
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 507
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 508
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->icons:Landroid/util/LruCache;

    iget-object v1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 509
    if-nez v0, :cond_2

    .line 511
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-virtual {v0}, Lcom/ache/replay/GameTagActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 514
    goto :goto_2

    .line 512
    :catchall_0
    move-exception v0

    .line 513
    const/4 v0, 0x0

    .line 515
    :goto_2
    if-eqz v0, :cond_2

    .line 516
    iget-object v1, p0, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->icons:Landroid/util/LruCache;

    iget-object p1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    :cond_2
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 520
    return-object p2
.end method
