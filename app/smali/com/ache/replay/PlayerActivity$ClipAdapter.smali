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
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;

.field final width:I


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;I)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/io/File;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 234
    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->getItem(I)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 236
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 19

    .line 238
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->getItem(I)Ljava/io/File;

    move-result-object v2

    iget-object v3, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v3, v3, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ache/replay/PlayerActivity$Info;

    iget v4, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    iget-object v5, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v6, 0xd7

    invoke-virtual {v5, v6}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ge v4, v5, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v7

    .line 239
    :goto_0
    iget-object v5, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v5, v4}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v5

    iget-object v8, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v9, 0x6

    invoke-virtual {v8, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v8

    iget-object v10, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v11, 0x7

    invoke-virtual {v10, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v12, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v9

    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v12, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v8, v10, v9, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v8, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v8, v8, Lcom/ache/replay/PlayerActivity;->index:I

    if-ne v1, v8, :cond_1

    iget-object v8, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const v9, 0x22ff719c

    const/16 v10, 0x8

    invoke-virtual {v8, v9, v10}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 240
    :cond_1
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {v8, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v9, -0xd8d9c8

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget v9, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->width:I

    if-eqz v4, :cond_2

    iget-object v10, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v12, 0x16

    invoke-virtual {v10, v12}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    sub-int/2addr v9, v10

    goto :goto_1

    :cond_2
    int-to-double v9, v9

    const-wide v12, 0x3fd70a3d70a3d70aL    # 0.36

    mul-double/2addr v9, v12

    double-to-int v9, v9

    :goto_1
    mul-int/lit8 v10, v9, 0x9

    div-int/lit8 v10, v10, 0x10

    invoke-virtual {v5, v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 241
    new-instance v9, Landroid/widget/ImageView;

    iget-object v10, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {v9, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v16, -0x1

    const/16 v17, 0x11

    const/4 v15, -0x1

    move-object v13, v8

    move-object v14, v9

    invoke-virtual/range {v12 .. v17}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 242
    iget-object v10, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v12, 0xa

    const-string v15, ""

    invoke-virtual {v10, v15, v12}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/high16 v13, -0x45000000    # -0.001953125f

    const/4 v14, 0x4

    invoke-virtual {v12, v13, v14}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v16, -0x2

    const v17, 0x800055

    const/16 v18, -0x2

    move-object v13, v8

    move-object v14, v10

    move-object v8, v15

    move/from16 v15, v18

    invoke-virtual/range {v12 .. v17}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 243
    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v12, v6}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v6

    if-eqz v4, :cond_3

    move v4, v7

    goto :goto_2

    :cond_3
    iget-object v4, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v4, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    :goto_2
    invoke-virtual {v6, v4, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v4, -0x1

    const/4 v11, -0x2

    invoke-virtual {v5, v6, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 244
    iget-object v12, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v13, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v13, v2}, Lcom/ache/replay/PlayerActivity;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0xd

    invoke-virtual {v12, v13, v14}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    iget-object v13, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v14, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v14, v2}, Lcom/ache/replay/PlayerActivity;->date(Ljava/io/File;)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0xb

    invoke-virtual {v13, v14, v15}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v13

    iget-object v14, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v14, v8, v15}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    filled-new-array {v12, v13, v8}, [Landroid/widget/TextView;

    move-result-object v13

    :goto_3
    const/4 v14, 0x3

    if-ge v7, v14, :cond_4

    aget-object v14, v13, v7

    const v15, 0x800003

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setGravity(I)V

    const v15, -0x3a3b32

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v14, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_4
    iget-object v6, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget v6, v6, Lcom/ache/replay/PlayerActivity;->index:I

    if-ne v1, v6, :cond_5

    const/16 v4, -0x7f56

    :cond_5
    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    if-eqz v3, :cond_6

    iget-object v1, v3, Lcom/ache/replay/PlayerActivity$Info;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v9, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v1, v3, Lcom/ache/replay/PlayerActivity$Info;->duration:Ljava/lang/String;

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v3, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 246
    :cond_6
    iget-object v1, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda0;

    move-object/from16 v4, p3

    invoke-direct {v3, v0, v2, v4}, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;Ljava/io/File;Landroid/view/ViewGroup;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 247
    :cond_7
    :goto_4
    return-object v5
.end method

.method synthetic lambda$getView$0$com-ache-replay-PlayerActivity$ClipAdapter(Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;Landroid/view/ViewGroup;)V
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v0, v0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean p1, p1, Lcom/ache/replay/PlayerActivity;->drawer:Z

    if-eqz p1, :cond_1

    instance-of p1, p3, Landroid/widget/ListView;

    if-eqz p1, :cond_1

    check-cast p3, Landroid/widget/ListView;

    invoke-virtual {p3}, Landroid/widget/ListView;->invalidateViews()V

    :cond_1
    return-void
.end method

.method synthetic lambda$getView$1$com-ache-replay-PlayerActivity$ClipAdapter(Ljava/io/File;Landroid/view/ViewGroup;)V
    .locals 3

    .line 246
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerActivity;->inspect(Ljava/io/File;)Lcom/ache/replay/PlayerActivity$Info;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, v1, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;Landroid/view/ViewGroup;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
