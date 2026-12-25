.class Lcom/ache/replay/RecSettingsActivity$8;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildScope()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$8;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$8;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 495
    iget p1, p0, Lcom/ache/replay/RecSettingsActivity$8;->val$idx:I

    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$8;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/Settings;->getScope(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 496
    return-void

    .line 498
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$8;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$8;->val$idx:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setScope(Landroid/content/Context;I)V

    .line 499
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$8;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/RecSettingsActivity;->access$200(Lcom/ache/replay/RecSettingsActivity;)V

    .line 500
    return-void
.end method
