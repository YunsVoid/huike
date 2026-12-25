.class Lcom/ache/replay/GalleryActivity$15$1;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/GalleryActivity$15;

.field final synthetic val$iOk:I

.field final synthetic val$iTotal:I


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity$15;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 785
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$15$1;->this$1:Lcom/ache/replay/GalleryActivity$15;

    iput p2, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iOk:I

    iput p3, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iTotal:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 789
    iget v0, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iOk:I

    iget v1, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iTotal:I

    if-ne v0, v1, :cond_0

    .line 790
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5bfc\u51fa "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iOk:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 个片段到系统相册，已从回放库移出"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 791
    :cond_0
    if-nez v0, :cond_1

    .line 792
    const-string v0, "导出失败，原片段保留在回放库。请检查相册存储空间。"

    goto :goto_0

    .line 794
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u51fa "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iOk:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/GalleryActivity$15$1;->val$iTotal:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 个片段。未导出的片段仍在回放库。"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 796
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/GalleryActivity$15$1;->this$1:Lcom/ache/replay/GalleryActivity$15;

    iget-object v1, v1, Lcom/ache/replay/GalleryActivity$15;->this$0:Lcom/ache/replay/GalleryActivity;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 797
    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$15$1;->this$1:Lcom/ache/replay/GalleryActivity$15;

    iget-object v0, v0, Lcom/ache/replay/GalleryActivity$15;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {v0}, Lcom/ache/replay/GalleryActivity;->refresh()V

    .line 798
    return-void
.end method
