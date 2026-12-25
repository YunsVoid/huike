.class Lcom/ache/replay/RecSettingsActivity$5;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildDurations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idxMode:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 338
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$5;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$5;->val$idxMode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 341
    iget p1, p0, Lcom/ache/replay/RecSettingsActivity$5;->val$idxMode:I

    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$5;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 342
    return-void

    .line 344
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$5;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$5;->val$idxMode:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setSecondsMode(Landroid/content/Context;I)V

    .line 345
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$5;->this$0:Lcom/ache/replay/RecSettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ache/replay/RecSettingsActivity;->access$002(Lcom/ache/replay/RecSettingsActivity;I)I

    .line 346
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/ache/replay/RecSettingsActivity;->access$102(I)I

    .line 347
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$5;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    .line 348
    return-void
.end method
