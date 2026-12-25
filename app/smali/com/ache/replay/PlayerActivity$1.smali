.class Lcom/ache/replay/PlayerActivity$1;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0}, Lcom/ache/replay/PlayerActivity;->tick()V

    .line 36
    return-void
.end method
