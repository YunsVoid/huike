.class Lcom/ache/replay/RecSettingsActivity$4;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildQuality()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idxFps:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$4;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$4;->val$idxFps:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 215
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$4;->this$0:Lcom/ache/replay/RecSettingsActivity;

    sget-object v0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    iget v1, p0, Lcom/ache/replay/RecSettingsActivity$4;->val$idxFps:I

    aget v0, v0, v1

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setFps(Landroid/content/Context;I)V

    .line 216
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$4;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->refreshQuality()V

    .line 217
    return-void
.end method
