.class public final synthetic Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/UpdateChecker;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Lcom/ache/replay/UpdateChecker$Notice;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/UpdateChecker;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lcom/ache/replay/UpdateChecker$Notice;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/UpdateChecker;

    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lcom/ache/replay/UpdateChecker$Notice;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/ache/replay/UpdateChecker;->lambda$display$4$com-ache-replay-UpdateChecker(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;Landroid/content/DialogInterface;I)V

    return-void
.end method
