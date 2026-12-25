.class Lcom/ache/replay/GalleryActivity$12;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->clipCard(Ljava/io/File;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GalleryActivity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$textView4:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 625
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$12;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/ache/replay/GalleryActivity$12;->val$textView4:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 629
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$12;->val$file:Ljava/io/File;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 630
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;

    move-result-object v0

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity$12;->val$file:Ljava/io/File;

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 631
    move v0, v1

    goto :goto_0

    .line 633
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;

    move-result-object v0

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity$12;->val$file:Ljava/io/File;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 634
    const/4 v0, 0x1

    .line 636
    :goto_0
    const/high16 v2, 0x41d00000    # 26.0f

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v1, v2}, Lcom/ache/replay/Hos4;->glassSelected(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    const v4, -0xdcd8d2

    invoke-static {v3, v2, v4, v1}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_1
    const/16 v2, 0xc8

    invoke-static {p1, v1, v2}, Lcom/ache/replay/Hos4;->morphBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V

    .line 637
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$12;->val$textView4:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v0, "\u2713"

    goto :goto_2

    :cond_2
    const-string v0, ""

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$12;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->updateSelInfo()V

    .line 639
    return-void
.end method
