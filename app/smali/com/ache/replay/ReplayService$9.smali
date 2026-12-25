.class Lcom/ache/replay/ReplayService$9;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;

.field final synthetic val$i:I

.field final synthetic val$str:Ljava/lang/String;

.field final synthetic val$str2:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1598
    iput-object p1, p0, Lcom/ache/replay/ReplayService$9;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$9;->val$str:Ljava/lang/String;

    iput-object p3, p0, Lcom/ache/replay/ReplayService$9;->val$str2:Ljava/lang/String;

    iput p4, p0, Lcom/ache/replay/ReplayService$9;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1601
    iget-object v0, p0, Lcom/ache/replay/ReplayService$9;->this$0:Lcom/ache/replay/ReplayService;

    iget-object v1, p0, Lcom/ache/replay/ReplayService$9;->val$str:Ljava/lang/String;

    iget-object v2, p0, Lcom/ache/replay/ReplayService$9;->val$str2:Ljava/lang/String;

    iget v3, p0, Lcom/ache/replay/ReplayService$9;->val$i:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/ache/replay/ReplayService;->notifyUserOnMain(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1602
    return-void
.end method
