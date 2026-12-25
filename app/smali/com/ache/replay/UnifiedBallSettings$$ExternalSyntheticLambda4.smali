.class public final synthetic Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/AlertDialog;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/ache/replay/UnifiedBallSettings$$ExternalSyntheticLambda4;->f$3:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/ache/replay/UnifiedBallSettings;->lambda$chooseSeconds$5(Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method
