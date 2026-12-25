.class Lcom/ache/replay/GameWatchService$1$1;
.super Ljava/lang/Object;
.source "GameWatchService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameWatchService$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/GameWatchService$1;

.field final synthetic val$fCurrentGame:Ljava/lang/String;

.field final synthetic val$fSelfCheck:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameWatchService$1;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/ache/replay/GameWatchService$1$1;->this$1:Lcom/ache/replay/GameWatchService$1;

    iput-object p2, p0, Lcom/ache/replay/GameWatchService$1$1;->val$fSelfCheck:Ljava/lang/String;

    iput-object p3, p0, Lcom/ache/replay/GameWatchService$1$1;->val$fCurrentGame:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/ache/replay/GameWatchService$1$1;->this$1:Lcom/ache/replay/GameWatchService$1;

    iget-object v0, v0, Lcom/ache/replay/GameWatchService$1;->this$0:Lcom/ache/replay/GameWatchService;

    iget-object v1, p0, Lcom/ache/replay/GameWatchService$1$1;->val$fSelfCheck:Ljava/lang/String;

    iget-object v2, p0, Lcom/ache/replay/GameWatchService$1$1;->val$fCurrentGame:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/GameWatchService;->applyTick(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    return-void
.end method
