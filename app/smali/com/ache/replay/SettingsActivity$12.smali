.class Lcom/ache/replay/SettingsActivity$12;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildRotate(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;

.field final synthetic val$seg:Lcom/ache/replay/Hos4$Segmented;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;Lcom/ache/replay/Hos4$Segmented;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 579
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$12;->this$0:Lcom/ache/replay/SettingsActivity;

    iput-object p2, p0, Lcom/ache/replay/SettingsActivity$12;->val$seg:Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 582
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$12;->this$0:Lcom/ache/replay/SettingsActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setRotateKeep(Landroid/content/Context;Z)V

    .line 583
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$12;->val$seg:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {p1, v0, v0}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 584
    return-void
.end method
