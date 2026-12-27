.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$0:Lcom/ache/replay/PlayerActivity;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iput p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$2:I

    iput p4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iget v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$2:I

    iget v3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/ache/replay/PlayerActivity;->lambda$decodePreview$19$com-ache-replay-PlayerActivity(Ljava/io/File;II)V

    return-void
.end method
