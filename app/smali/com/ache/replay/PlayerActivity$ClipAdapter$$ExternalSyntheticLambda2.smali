.class public final synthetic Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity$ClipAdapter;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/ache/replay/PlayerActivity$Info;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity$ClipAdapter;Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/ache/replay/PlayerActivity$ClipAdapter;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/ache/replay/PlayerActivity$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/ache/replay/PlayerActivity$ClipAdapter;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$ClipAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/ache/replay/PlayerActivity$Info;

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/PlayerActivity$ClipAdapter;->lambda$bindCard$1$com-ache-replay-PlayerActivity$ClipAdapter(Ljava/io/File;Lcom/ache/replay/PlayerActivity$Info;)V

    return-void
.end method
