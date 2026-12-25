.class Lcom/ache/replay/SettingsActivity$7;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildGameWatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;

.field final synthetic val$idxGw:I


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$7;->this$0:Lcom/ache/replay/SettingsActivity;

    iput p2, p0, Lcom/ache/replay/SettingsActivity$7;->val$idxGw:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 377
    iget p1, p0, Lcom/ache/replay/SettingsActivity$7;->val$idxGw:I

    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$7;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 378
    return-void

    .line 380
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$7;->this$0:Lcom/ache/replay/SettingsActivity;

    iget v0, p0, Lcom/ache/replay/SettingsActivity$7;->val$idxGw:I

    invoke-virtual {p1, v0}, Lcom/ache/replay/SettingsActivity;->applyGameWatch(I)V

    .line 381
    return-void
.end method
