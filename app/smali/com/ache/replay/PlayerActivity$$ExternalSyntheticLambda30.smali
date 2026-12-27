.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:Lcom/ache/replay/PlayerPreviewQueue$Request;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;Lcom/ache/replay/PlayerPreviewQueue$Request;Landroid/graphics/Bitmap;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$0:Lcom/ache/replay/PlayerActivity;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$1:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$2:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$3:I

    iput-boolean p5, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$1:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$2:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$3:I

    iget-boolean v4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ache/replay/PlayerActivity;->lambda$decodePreview$24$com-ache-replay-PlayerActivity(Lcom/ache/replay/PlayerPreviewQueue$Request;Landroid/graphics/Bitmap;IZ)V

    return-void
.end method
