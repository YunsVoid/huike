.class Lcom/ache/replay/GalleryActivity$13;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->loadThumb(Ljava/io/File;Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GalleryActivity;

.field final synthetic val$absolutePath:Ljava/lang/String;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$imageView:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 651
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$13;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/ache/replay/GalleryActivity$13;->val$absolutePath:Ljava/lang/String;

    iput-object p4, p0, Lcom/ache/replay/GalleryActivity$13;->val$imageView:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 654
    new-instance v6, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v6}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 655
    nop

    .line 658
    const/4 v7, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 659
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    .line 660
    const-wide/32 v1, 0x7a120

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$200(Lcom/ache/replay/GalleryActivity;)I

    move-result v4

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$300(Lcom/ache/replay/GalleryActivity;)I

    move-result v5

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 661
    if-nez v7, :cond_2

    .line 662
    const-wide/16 v1, 0x0

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$200(Lcom/ache/replay/GalleryActivity;)I

    move-result v4

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$300(Lcom/ache/replay/GalleryActivity;)I

    move-result v5

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v7, v0

    goto :goto_0

    .line 665
    :cond_0
    const-wide/32 v0, 0x7a120

    const/4 v2, 0x2

    invoke-virtual {v6, v0, v1, v2}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 666
    if-nez v0, :cond_1

    .line 667
    const-wide/16 v0, 0x0

    invoke-virtual {v6, v0, v1, v2}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 669
    :cond_1
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v1}, Lcom/ache/replay/GalleryActivity;->access$200(Lcom/ache/replay/GalleryActivity;)I

    move-result v1

    iget-object v2, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v2}, Lcom/ache/replay/GalleryActivity;->access$300(Lcom/ache/replay/GalleryActivity;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eq v7, v0, :cond_2

    .line 670
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 673
    :cond_2
    :goto_0
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 676
    goto :goto_1

    .line 674
    :catchall_0
    move-exception v0

    .line 675
    :try_start_1
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 678
    :goto_1
    goto :goto_2

    .line 677
    :catchall_1
    move-exception v0

    .line 679
    :goto_2
    if-nez v7, :cond_3

    .line 680
    return-void

    .line 682
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$400(Lcom/ache/replay/GalleryActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$13;->val$absolutePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    nop

    .line 684
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-static {v0}, Lcom/ache/replay/GalleryActivity;->access$500(Lcom/ache/replay/GalleryActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/GalleryActivity$13$1;

    invoke-direct {v1, p0, v7}, Lcom/ache/replay/GalleryActivity$13$1;-><init>(Lcom/ache/replay/GalleryActivity$13;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 692
    return-void
.end method
