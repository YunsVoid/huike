.class Lcom/ache/replay/GalleryActivity$15;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->exportSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GalleryActivity;

.field final synthetic val$listClip:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 771
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$15;->this$0:Lcom/ache/replay/GalleryActivity;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$15;->val$listClip:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 774
    nop

    .line 775
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$15;->val$listClip:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 777
    :try_start_0
    iget-object v3, p0, Lcom/ache/replay/GalleryActivity$15;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v3, v2}, Lcom/ache/replay/GalleryActivity;->access$600(Lcom/ache/replay/GalleryActivity;Ljava/io/File;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 778
    add-int/lit8 v1, v1, 0x1

    .line 781
    :cond_0
    goto :goto_1

    .line 780
    :catchall_0
    move-exception v2

    .line 782
    :goto_1
    goto :goto_0

    .line 783
    :cond_1
    nop

    .line 784
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$15;->val$listClip:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 785
    iget-object v2, p0, Lcom/ache/replay/GalleryActivity$15;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v2}, Lcom/ache/replay/GalleryActivity;->access$500(Lcom/ache/replay/GalleryActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/ache/replay/GalleryActivity$15$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/ache/replay/GalleryActivity$15$1;-><init>(Lcom/ache/replay/GalleryActivity$15;II)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 800
    return-void
.end method
