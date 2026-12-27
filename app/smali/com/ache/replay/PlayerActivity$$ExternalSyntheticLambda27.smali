.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;ILandroid/graphics/Bitmap;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$0:Lcom/ache/replay/PlayerActivity;

    iput p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$1:I

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$2:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$0:Lcom/ache/replay/PlayerActivity;

    iget v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$1:I

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$2:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/ache/replay/PlayerActivity;->lambda$decodePreview$18$com-ache-replay-PlayerActivity(ILandroid/graphics/Bitmap;I)V

    return-void
.end method
