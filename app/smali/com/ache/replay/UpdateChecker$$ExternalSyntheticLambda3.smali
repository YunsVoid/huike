.class public final synthetic Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/UpdateChecker;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/UpdateChecker;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda3;->f$0:Lcom/ache/replay/UpdateChecker;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda3;->f$0:Lcom/ache/replay/UpdateChecker;

    invoke-virtual {v0, p1}, Lcom/ache/replay/UpdateChecker;->lambda$display$6$com-ache-replay-UpdateChecker(Landroid/content/DialogInterface;)V

    return-void
.end method
