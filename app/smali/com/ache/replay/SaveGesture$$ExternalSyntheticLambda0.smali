.class public final synthetic Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/Button;

.field public final synthetic f$1:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Button;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Button;

    iput-object p2, p0, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Button;

    iget-object v1, p0, Lcom/ache/replay/SaveGesture$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    invoke-static {v0, v1}, Lcom/ache/replay/SaveGesture;->lambda$addControls$0(Landroid/widget/Button;Landroid/content/SharedPreferences;)V

    return-void
.end method
