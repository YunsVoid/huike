.class Lcom/ache/replay/ReplayService$4$1;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService$4;->onStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/ReplayService$4;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService$4;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lcom/ache/replay/ReplayService$4$1;->this$1:Lcom/ache/replay/ReplayService$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 391
    iget-object v0, p0, Lcom/ache/replay/ReplayService$4$1;->this$1:Lcom/ache/replay/ReplayService$4;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$4;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v0}, Lcom/ache/replay/ReplayService;->stopSelf()V

    .line 392
    return-void
.end method
