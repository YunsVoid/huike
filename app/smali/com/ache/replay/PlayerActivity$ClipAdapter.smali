.class final Lcom/ache/replay/PlayerActivity$ClipAdapter;
.super Landroid/widget/BaseAdapter;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ClipAdapter"
.end annotation


# instance fields
.field final gap:I

.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;

.field final thumbHeight:I

.field final width:I


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;II)V
    .locals 1

    .line 475
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 476
    iput p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    iput p3, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->gap:I

    .line 477
    const/16 p3, 0x1e

    invoke-virtual {p1, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    invoke-static {p1}, Lcom/ache/replay/Settings;->isWideThumb(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f100000    # 0.5625f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f400000    # 0.75f

    :goto_0
    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->thumbHeight:I

    .line 478
    return-void
.end method


# virtual methods
.method bindCard(Lcom/ache/replay/PlayerActivity$ClipCard;I)V
    .locals 7

    .line 494
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p2, v0, :cond_0

    .line 495
    iput-object v1, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->file:Ljava/io/File;

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity$ClipCard;->bind(Lcom/ache/replay/PlayerActivity$Info;)V

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/ache/replay/PlayerActivity$ClipCard;->setVisibility(I)V

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity$ClipCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 497
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, v2, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v2, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/PlayerActivity$Info;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v3, v3, Lcom/ache/replay/PlayerActivity;->index:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p2, v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v5

    .line 498
    :goto_0
    invoke-virtual {p1, v5}, Lcom/ache/replay/PlayerActivity$ClipCard;->setVisibility(I)V

    new-instance v6, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, p2}, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;I)V

    invoke-virtual {p1, v6}, Lcom/ache/replay/PlayerActivity$ClipCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 499
    iput-object v0, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->file:Ljava/io/File;

    iput-boolean v3, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->current:Z

    .line 500
    iget-object p2, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v6, v0}, Lcom/ache/replay/PlayerActivity;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->date:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v6, v0}, Lcom/ache/replay/PlayerActivity;->date(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    iget-object p2, p1, Lcom/ache/replay/PlayerActivity$ClipCard;->marker:Landroid/widget/TextView;

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/16 v5, 0x8

    :goto_1
    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 502
    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    if-eqz v3, :cond_3

    const v5, -0xcbd6c7

    goto :goto_2

    :cond_3
    const v5, -0xdcdbd0

    :goto_2
    const/16 v6, 0xc

    invoke-virtual {p2, v5, v6}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    .line 503
    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v3, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, -0x7f56

    invoke-virtual {p2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 504
    :cond_4
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x38ffffff

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-direct {v3, v4, p2, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v3}, Lcom/ache/replay/PlayerActivity$ClipCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    invoke-virtual {p1, v2}, Lcom/ache/replay/PlayerActivity$ClipCard;->bind(Lcom/ache/replay/PlayerActivity$Info;)V

    .line 506
    if-nez v2, :cond_5

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object p1, p1, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, v0}, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;Ljava/io/File;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 518
    :cond_5
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getItem(I)Ljava/io/File;
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 473
    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->getItem(I)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 481
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 483
    instance-of p3, p2, Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    check-cast p2, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p2, v0}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object p2

    .line 484
    :goto_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-nez p3, :cond_1

    .line 485
    new-instance p3, Lcom/ache/replay/PlayerActivity$ClipCard;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->thumbHeight:I

    invoke-direct {p3, v1, v2}, Lcom/ache/replay/PlayerActivity$ClipCard;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    iget v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    const/4 v2, -0x2

    invoke-virtual {p2, p3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 486
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    invoke-direct {p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 487
    iget v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->gap:I

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    new-instance v1, Lcom/ache/replay/PlayerActivity$ClipCard;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v3, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->thumbHeight:I

    invoke-direct {v1, v2, v3}, Lcom/ache/replay/PlayerActivity$ClipCard;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {p2, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    :cond_1
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/ache/replay/PlayerActivity$ClipCard;

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p3, p1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->bindCard(Lcom/ache/replay/PlayerActivity$ClipCard;I)V

    .line 490
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/PlayerActivity$ClipCard;

    add-int/2addr p1, p3

    invoke-virtual {p0, v0, p1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->bindCard(Lcom/ache/replay/PlayerActivity$ClipCard;I)V

    .line 491
    return-object p2
.end method

.method synthetic lambda$bindCard$0$com-ache-replay-PlayerActivity$ClipAdapter(ILandroid/view/View;)V
    .locals 0

    .line 498
    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p2, p1}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$bindCard$1$com-ache-replay-PlayerActivity$ClipAdapter(Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;)V
    .locals 6

    .line 507
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-eqz v0, :cond_0

    return-void

    .line 508
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 509
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, v2, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 511
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v2, v2, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 512
    move v3, v0

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_3

    .line 513
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/PlayerActivity$ClipCard;

    .line 514
    iget-object v5, v4, Lcom/ache/replay/PlayerActivity$ClipCard;->file:Ljava/io/File;

    invoke-virtual {p1, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4, p2}, Lcom/ache/replay/PlayerActivity$ClipCard;->bind(Lcom/ache/replay/PlayerActivity$Info;)V

    .line 512
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 510
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 517
    :cond_4
    return-void
.end method

.method synthetic lambda$bindCard$2$com-ache-replay-PlayerActivity$ClipAdapter(Ljava/io/File;)V
    .locals 3

    .line 506
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerActivity;->inspect(Ljava/io/File;)Lcom/ache/replay/PlayerActivity$Info;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v0}, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 517
    return-void
.end method
