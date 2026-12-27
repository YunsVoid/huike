.class public final synthetic Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/LogDialogs;

.field public final synthetic f$1:Landroid/content/DialogInterface$OnClickListener;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/LogDialogs;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/LogDialogs;

    iput-object p2, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$1:Landroid/content/DialogInterface$OnClickListener;

    iput p3, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/LogDialogs;

    iget-object v1, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$1:Landroid/content/DialogInterface$OnClickListener;

    iget v2, p0, Lcom/ache/replay/LogDialogs$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/ache/replay/LogDialogs;->lambda$action$0$com-ache-replay-LogDialogs(Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V

    return-void
.end method
