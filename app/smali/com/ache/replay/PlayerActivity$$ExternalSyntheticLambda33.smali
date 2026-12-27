.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Landroid/view/Window;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;Landroid/app/Dialog;Landroid/view/Window;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$0:Lcom/ache/replay/PlayerActivity;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$2:Landroid/view/Window;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;->f$2:Landroid/view/Window;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2, p1}, Lcom/ache/replay/PlayerActivity;->lambda$confirmDelete$13$com-ache-replay-PlayerActivity(Landroid/app/Dialog;Landroid/view/Window;Ljava/lang/Boolean;)V

    return-void
.end method
