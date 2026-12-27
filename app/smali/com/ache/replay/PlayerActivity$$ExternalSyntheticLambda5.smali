.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/ache/replay/PlayerPreviewQueue$Request;

.field public final synthetic f$3:Z

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;Lcom/ache/replay/PlayerPreviewQueue$Request;ZII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$0:Lcom/ache/replay/PlayerActivity;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$2:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iput-boolean p4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$3:Z

    iput p5, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$4:I

    iput p6, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$2:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iget-boolean v3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$3:Z

    iget v4, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$4:I

    iget v5, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;->f$5:I

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->lambda$decodePreview$25$com-ache-replay-PlayerActivity(Ljava/io/File;Lcom/ache/replay/PlayerPreviewQueue$Request;ZII)V

    return-void
.end method
