.class Lcom/ache/replay/GameWatchService$2;
.super Ljava/lang/Object;
.source "GameWatchService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameWatchService;->applyTick(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameWatchService;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameWatchService;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/ache/replay/GameWatchService$2;->this$0:Lcom/ache/replay/GameWatchService;

    iput-object p2, p0, Lcom/ache/replay/GameWatchService$2;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 148
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$2;->this$0:Lcom/ache/replay/GameWatchService;

    iget-object v0, p0, Lcom/ache/replay/GameWatchService$2;->val$str:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/ache/replay/GameWatchService;->openRemedy(Ljava/lang/String;)V

    .line 149
    invoke-static {}, Lcom/ache/replay/OverlayToast;->hide()V

    .line 150
    return-void
.end method
