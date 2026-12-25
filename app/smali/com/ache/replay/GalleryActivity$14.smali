.class Lcom/ache/replay/GalleryActivity$14;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->deleteSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GalleryActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;)V
    .locals 0

    .line 739
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$14;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 742
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/ache/replay/GalleryActivity$14;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {p2}, Lcom/ache/replay/GalleryActivity;->access$100(Lcom/ache/replay/GalleryActivity;)Ljava/util/Set;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 743
    const/4 p2, 0x0

    move v0, p2

    .line 744
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 745
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 746
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 749
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$14;->this$0:Lcom/ache/replay/GalleryActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u7247\u6bb5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 750
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$14;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->refresh()V

    .line 751
    return-void
.end method
