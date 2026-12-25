.class Lcom/ache/replay/GameTagActivity$8;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$zOnlyNew:[Z


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;[ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$8;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$8;->val$zOnlyNew:[Z

    iput-object p3, p0, Lcom/ache/replay/GameTagActivity$8;->val$runnableApply:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 390
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$8;->val$zOnlyNew:[Z

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p1, v0

    .line 391
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$8;->val$runnableApply:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 392
    return-void
.end method
