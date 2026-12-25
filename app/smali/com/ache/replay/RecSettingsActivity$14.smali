.class Lcom/ache/replay/RecSettingsActivity$14;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildStorage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idxStore:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 710
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$14;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$14;->val$idxStore:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 713
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$14;->this$0:Lcom/ache/replay/RecSettingsActivity;

    sget-object v0, Lcom/ache/replay/Settings;->STORAGE_MB:[I

    iget v1, p0, Lcom/ache/replay/RecSettingsActivity$14;->val$idxStore:I

    aget v0, v0, v1

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setMaxMb(Landroid/content/Context;I)V

    .line 714
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$14;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->cleanOldClips(Landroid/content/Context;)V

    .line 715
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$14;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->refreshStorage()V

    .line 716
    return-void
.end method
