.class Lcom/ache/replay/GalleryActivity$10;
.super Landroid/view/ViewOutlineProvider;
.source "GalleryActivity.java"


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


# direct methods
.method constructor <init>(Lcom/ache/replay/GalleryActivity;)V
    .locals 0

    .line 557
    iput-object p1, p0, Lcom/ache/replay/GalleryActivity$10;->this$0:Lcom/ache/replay/GalleryActivity;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 560
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Lcom/ache/replay/GalleryActivity$10;->this$0:Lcom/ache/replay/GalleryActivity;

    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p1, v0}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v5, p1

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 561
    return-void
.end method
