.class Lcom/ache/replay/GalleryActivity$11;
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


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 580
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$11;->this$0:Lcom/ache/replay/GalleryActivity;

    iput-object p2, p0, Lcom/ache/replay/GalleryActivity$11;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 583
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$11;->this$0:Lcom/ache/replay/GalleryActivity;

    iget-object v0, p0, Lcom/ache/replay/GalleryActivity$11;->val$file:Ljava/io/File;

    invoke-virtual {p1, v0}, Lcom/ache/replay/GalleryActivity;->playClip(Ljava/io/File;)V

    .line 584
    return-void
.end method
