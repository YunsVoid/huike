.class Lcom/ache/replay/SaveBubble$1;
.super Ljava/lang/Object;
.source "SaveBubble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/SaveBubble;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SaveBubble;


# direct methods
.method constructor <init>(Lcom/ache/replay/SaveBubble;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/ache/replay/SaveBubble$1;->this$0:Lcom/ache/replay/SaveBubble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 21
    iget-object v0, p0, Lcom/ache/replay/SaveBubble$1;->this$0:Lcom/ache/replay/SaveBubble;

    invoke-static {v0}, Lcom/ache/replay/SaveBubble;->access$000(Lcom/ache/replay/SaveBubble;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/SaveBubble$1;->this$0:Lcom/ache/replay/SaveBubble;

    invoke-static {v0}, Lcom/ache/replay/SaveBubble;->access$100(Lcom/ache/replay/SaveBubble;)V

    .line 23
    iget-object v0, p0, Lcom/ache/replay/SaveBubble$1;->this$0:Lcom/ache/replay/SaveBubble;

    invoke-static {v0}, Lcom/ache/replay/SaveBubble;->access$000(Lcom/ache/replay/SaveBubble;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/SaveBubble$1;->this$0:Lcom/ache/replay/SaveBubble;

    invoke-static {v0}, Lcom/ache/replay/SaveBubble;->access$200(Lcom/ache/replay/SaveBubble;)Landroid/view/View;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 24
    :cond_1
    return-void
.end method
