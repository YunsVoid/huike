.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;->f$0:Lcom/ache/replay/PlayerActivity;

    iput p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;->f$0:Lcom/ache/replay/PlayerActivity;

    iget v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;->f$1:I

    invoke-virtual {v0, v1, p1}, Lcom/ache/replay/PlayerActivity;->lambda$load$13$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;)V

    return-void
.end method
