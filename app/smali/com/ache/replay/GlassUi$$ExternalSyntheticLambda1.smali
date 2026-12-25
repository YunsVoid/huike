.class public final synthetic Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1, p2}, Lcom/ache/replay/GlassUi;->lambda$addSetting$0(Landroid/content/SharedPreferences;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
