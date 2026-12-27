.class public final synthetic Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/PlayerActivity;

.field public final synthetic f$1:Landroid/view/WindowManager;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/PlayerActivity;Landroid/view/WindowManager;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$0:Lcom/ache/replay/PlayerActivity;

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$1:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$0:Lcom/ache/replay/PlayerActivity;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$1:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;->f$2:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1, v2, p1}, Lcom/ache/replay/PlayerActivity;->lambda$confirmDelete$14$com-ache-replay-PlayerActivity(Landroid/view/WindowManager;Ljava/util/function/Consumer;Landroid/content/DialogInterface;)V

    return-void
.end method
