.class public final synthetic Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/QuickClipButton;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/QuickClipButton;Landroid/widget/TextView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/QuickClipButton;

    iput-object p2, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iput p3, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/QuickClipButton;

    iget-object v1, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iget v2, p0, Lcom/ache/replay/QuickClipButton$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/ache/replay/QuickClipButton;->lambda$show$0$com-ache-replay-QuickClipButton(Landroid/widget/TextView;ILandroid/view/View;)V

    return-void
.end method
