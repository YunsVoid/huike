.class Lcom/ache/replay/ReplayService$6;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->startAudio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;)V
    .locals 0

    .line 946
    iput-object p1, p0, Lcom/ache/replay/ReplayService$6;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 949
    iget-object v0, p0, Lcom/ache/replay/ReplayService$6;->this$0:Lcom/ache/replay/ReplayService;

    invoke-virtual {v0}, Lcom/ache/replay/ReplayService;->pumpAudio()V

    .line 950
    return-void
.end method
