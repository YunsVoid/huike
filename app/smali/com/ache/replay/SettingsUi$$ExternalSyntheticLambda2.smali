.class public final synthetic Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$0:Landroid/content/SharedPreferences;

    iput-boolean p2, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$1:Z

    iput-object p3, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$4:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$0:Landroid/content/SharedPreferences;

    iget-boolean v1, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$1:Z

    iget-object v2, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/ache/replay/SettingsUi$$ExternalSyntheticLambda2;->f$4:Landroid/app/Dialog;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/SettingsUi;->lambda$glassChoice$2(Landroid/content/SharedPreferences;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
