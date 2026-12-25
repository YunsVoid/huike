.class Lcom/ache/replay/GameTagActivity$9;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field final synthetic val$runnableApply:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$9;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$9;->val$runnableApply:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 406
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 397
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 401
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$9;->val$runnableApply:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 402
    return-void
.end method
