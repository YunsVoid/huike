.class Lcom/ache/replay/GameTagActivity$7;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameTagActivity;->showAppPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameTagActivity;

.field final synthetic val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

.field final synthetic val$editTextSearch:Landroid/widget/EditText;

.field final synthetic val$textViewToggle:Landroid/widget/TextView;

.field final synthetic val$zOnlyNew:[Z


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;Lcom/ache/replay/GameTagActivity$AppPickAdapter;Landroid/widget/EditText;[ZLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 378
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$7;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$7;->val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    iput-object p3, p0, Lcom/ache/replay/GameTagActivity$7;->val$editTextSearch:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/ache/replay/GameTagActivity$7;->val$zOnlyNew:[Z

    iput-object p5, p0, Lcom/ache/replay/GameTagActivity$7;->val$textViewToggle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 381
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$7;->val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    iget-object v1, p0, Lcom/ache/replay/GameTagActivity$7;->val$editTextSearch:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/GameTagActivity$7;->val$zOnlyNew:[Z

    const/4 v3, 0x0

    aget-boolean v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->apply(Ljava/lang/String;Z)V

    .line 382
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$7;->val$textViewToggle:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ache/replay/GameTagActivity$7;->val$zOnlyNew:[Z

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_0

    const-string v2, "仅显示未内置的游戏"

    goto :goto_0

    :cond_0
    const-string v2, "\u663e\u793a\u5168\u90e8"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/GameTagActivity$7;->val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    .line 383
    invoke-virtual {v2}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff08\u70b9\u8fd9\u91cc\u5207\u6362\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 382
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 384
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$7;->val$textViewToggle:Landroid/widget/TextView;

    const v1, -0x655e56

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 385
    return-void
.end method
