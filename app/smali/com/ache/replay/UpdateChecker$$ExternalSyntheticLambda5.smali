.class public final synthetic Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/UpdateChecker;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/ache/replay/UpdateChecker$Notice;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/UpdateChecker;ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$0:Lcom/ache/replay/UpdateChecker;

    iput-boolean p2, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$1:Z

    iput-object p3, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$3:Lcom/ache/replay/UpdateChecker$Notice;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$0:Lcom/ache/replay/UpdateChecker;

    iget-boolean v1, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$1:Z

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;->f$3:Lcom/ache/replay/UpdateChecker$Notice;

    invoke-virtual {v0, v1, v2, v3}, Lcom/ache/replay/UpdateChecker;->lambda$request$0$com-ache-replay-UpdateChecker(ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;)V

    return-void
.end method
