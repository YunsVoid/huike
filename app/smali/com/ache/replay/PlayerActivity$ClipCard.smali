.class final Lcom/ache/replay/PlayerActivity$ClipCard;
.super Landroid/widget/LinearLayout;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ClipCard"
.end annotation


# instance fields
.field current:Z

.field final date:Landroid/widget/TextView;

.field final durationBadge:Landroid/widget/TextView;

.field file:Ljava/io/File;

.field final image:Landroid/widget/ImageView;

.field final marker:Landroid/widget/TextView;

.field final name:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;I)V
    .locals 11

    .line 525
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    .line 526
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity$ClipCard;->setOrientation(I)V

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x4

    invoke-virtual {p1, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2, v3, v1, v5}, Lcom/ache/replay/PlayerActivity$ClipCard;->setPadding(IIII)V

    .line 527
    const/16 v1, 0x30

    invoke-virtual {p1, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity$ClipCard;->setMinimumHeight(I)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity$ClipCard;->setFocusable(Z)V

    .line 528
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v2, -0xebeae1

    const/16 v3, 0x8

    invoke-virtual {p1, v2, v3}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 529
    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2, p2}, Lcom/ache/replay/PlayerActivity$ClipCard;->addView(Landroid/view/View;II)V

    .line 530
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->image:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v7, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->image:Landroid/widget/ImageView;

    const/4 v9, -0x1

    const/16 v10, 0x11

    const/4 v8, -0x1

    move-object v5, p1

    move-object v6, v1

    invoke-virtual/range {v5 .. v10}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 531
    const/high16 v9, -0x27000000

    const/4 v10, -0x1

    const-string v7, ""

    const v8, 0x800055

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Lcom/ache/replay/PlayerActivity$ClipCard;->badge(Landroid/widget/FrameLayout;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->durationBadge:Landroid/widget/TextView;

    .line 532
    const/16 v9, -0x7f56

    const v10, -0xd6eadc

    const-string v7, "\u5f53\u524d"

    const v8, 0x800033

    invoke-virtual/range {v5 .. v10}, Lcom/ache/replay/PlayerActivity$ClipCard;->badge(Landroid/widget/FrameLayout;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->marker:Landroid/widget/TextView;

    .line 533
    const/16 p2, 0xd

    const-string v3, ""

    invoke-virtual {p1, v3, p2, v2}, Lcom/ache/replay/PlayerActivity;->clipText(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {p2, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    const/4 v0, -0x2

    invoke-virtual {p0, p2, v2, v0}, Lcom/ache/replay/PlayerActivity$ClipCard;->addView(Landroid/view/View;II)V

    .line 534
    const/16 p2, 0xb

    const v5, -0x36372d

    invoke-virtual {p1, v3, p2, v5}, Lcom/ache/replay/PlayerActivity;->clipText(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->date:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->date:Landroid/widget/TextView;

    invoke-virtual {p0, p1, v2, v0}, Lcom/ache/replay/PlayerActivity$ClipCard;->addView(Landroid/view/View;II)V

    .line 535
    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 536
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 537
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->date:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 538
    return-void
.end method


# virtual methods
.method badge(Landroid/widget/FrameLayout;Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 3

    .line 541
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    const/16 v1, 0xb

    invoke-virtual {v0, p2, v1}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p5, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v0, 0x4

    invoke-virtual {p5, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p5

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v1, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, p5, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p5, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v0, 0x5

    invoke-virtual {p5, p4, v0}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 542
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p5, -0x2

    invoke-direct {p4, p5, p5, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 543
    iget-object p3, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 p5, 0x3

    invoke-virtual {p3, p5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0, p5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v1, p5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v2, p5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p5

    invoke-virtual {p4, p3, v0, v1, p5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, p2, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    return-object p2
.end method

.method bind(Lcom/ache/replay/PlayerActivity$Info;)V
    .locals 3

    .line 547
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->image:Landroid/widget/ImageView;

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/ache/replay/PlayerActivity$Info;->cover:Landroid/graphics/Bitmap;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 548
    const-string v0, ""

    if-nez p1, :cond_1

    move-object p1, v0

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lcom/ache/replay/PlayerActivity$Info;->duration:Ljava/lang/String;

    .line 549
    :goto_1
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->durationBadge:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->durationBadge:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x8

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 550
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->current:Z

    if-eqz v2, :cond_3

    const-string v2, "\u5f53\u524d\u7247\u6bb5\uff0c"

    goto :goto_3

    :cond_3
    move-object v2, v0

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->name:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff0c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipCard;->date:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 551
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uff0c\u65f6\u957f "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 550
    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity$ClipCard;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 552
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .line 539
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
