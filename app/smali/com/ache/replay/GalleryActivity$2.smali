.class Lcom/ache/replay/GalleryActivity$2;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GalleryActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 120
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$2;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 123
    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$2;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-virtual {p1}, Lcom/ache/replay/GalleryActivity;->toggleRatio()V

    .line 124
    return-void
.end method
