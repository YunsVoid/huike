.class public final synthetic Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/widget/Switch;

.field public final synthetic f$2:Landroid/widget/SeekBar;

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/Switch;Landroid/widget/SeekBar;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$1:Landroid/widget/Switch;

    iput-object p3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$2:Landroid/widget/SeekBar;

    iput-object p4, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$1:Landroid/widget/Switch;

    iget-object v2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$2:Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda7;->f$3:Landroid/app/Activity;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/UnifiedBallSettings;->lambda$chooseBubble$10(Landroid/content/SharedPreferences;Landroid/widget/Switch;Landroid/widget/SeekBar;Landroid/app/Activity;Landroid/content/DialogInterface;I)V

    return-void
.end method
