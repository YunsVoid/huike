.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$0:Lcom/ache/replay/PlayerActivity;

    iput p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$0:Lcom/ache/replay/PlayerActivity;

    iget v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$1:I

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/ache/replay/PlayerActivity;->lambda$load$19$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
