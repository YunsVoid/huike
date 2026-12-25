.class Lcom/ache/replay/GalleryActivity$13$1;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/GalleryActivity$13;

.field final synthetic val$bitmapForUi:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity$13;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 684
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$13$1;->this$1:Lcom/ache/replay/GalleryActivity$13;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$13$1;->val$bitmapForUi:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 687
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13$1;->this$1:Lcom/ache/replay/GalleryActivity$13;

    iget-object v0, v0, Lcom/ache/replay/GalleryActivity$13;->val$absolutePath:Ljava/lang/String;

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$13$1;->this$1:Lcom/ache/replay/GalleryActivity$13;

    iget-object v1, v1, Lcom/ache/replay/GalleryActivity$13;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 688
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$13$1;->this$1:Lcom/ache/replay/GalleryActivity$13;

    iget-object v0, v0, Lcom/ache/replay/GalleryActivity$13;->val$imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$13$1;->val$bitmapForUi:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 690
    :cond_0
    return-void
.end method
