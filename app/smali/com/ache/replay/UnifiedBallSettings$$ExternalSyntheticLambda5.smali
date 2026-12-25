.class public final synthetic Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/SeekBar;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$0:Landroid/widget/SeekBar;

    iput-object p2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$3:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$0:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda5;->f$3:Landroid/widget/Switch;

    invoke-static {v0, v1, v2, v3}, Lcom/ache/replay/UnifiedBallSettings;->lambda$chooseBubble$8(Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V

    return-void
.end method
