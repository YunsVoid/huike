.class Lcom/ache/replay/RecSettingsActivity$9;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildAudio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idxAudio:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$9;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$9;->val$idxAudio:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 533
    iget p1, p0, Lcom/ache/replay/RecSettingsActivity$9;->val$idxAudio:I

    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$9;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/Settings;->getAudioMode(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 534
    return-void

    .line 536
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$9;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$9;->val$idxAudio:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setAudioMode(Landroid/content/Context;I)V

    .line 537
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$9;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->buildAudio()V

    .line 538
    return-void
.end method
