.class Lcom/ache/replay/GalleryActivity$7;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->addCatChip(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GalleryActivity;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$7;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 389
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->val$str:Ljava/lang/String;

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$000(Lcom/ache/replay/GalleryActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 390
    return-void

    .line 392
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$7;->val$str:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/ache/replay/GalleryActivity;->access$002(Lcom/ache/replay/GalleryActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 393
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {p1}, Lcom/ache/replay/GalleryActivity;->access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 394
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->buildCategories()V

    .line 395
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->renderList()V

    .line 396
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$7;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->updateSelInfo()V

    .line 397
    return-void
.end method
