.class Lcom/ache/replay/SettingsActivity$9;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildBall(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;

.field final synthetic val$idx:I

.field final synthetic val$segSize:Lcom/ache/replay/Hos4$Segmented;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;ILcom/ache/replay/Hos4$Segmented;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 539
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$9;->this$0:Lcom/ache/replay/SettingsActivity;

    iput p2, p0, Lcom/ache/replay/SettingsActivity$9;->val$idx:I

    iput-object p3, p0, Lcom/ache/replay/SettingsActivity$9;->val$segSize:Lcom/ache/replay/Hos4$Segmented;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 542
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$9;->this$0:Lcom/ache/replay/SettingsActivity;

    iget v0, p0, Lcom/ache/replay/SettingsActivity$9;->val$idx:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setBallSize(Landroid/content/Context;I)V

    .line 543
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$9;->val$segSize:Lcom/ache/replay/Hos4$Segmented;

    iget v0, p0, Lcom/ache/replay/SettingsActivity$9;->val$idx:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 544
    return-void
.end method
