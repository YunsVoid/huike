.class Lcom/ache/replay/ReplayService$3;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;
.field private final clipSeconds:I


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;I)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/ache/replay/ReplayService$3;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p2, p0, Lcom/ache/replay/ReplayService$3;->clipSeconds:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/ache/replay/ReplayService$3;->this$0:Lcom/ache/replay/ReplayService;

    iget v1, p0, Lcom/ache/replay/ReplayService$3;->clipSeconds:I
    invoke-virtual {v0, v1}, Lcom/ache/replay/ReplayService;->saveReplay(I)V

    .line 303
    return-void
.end method
