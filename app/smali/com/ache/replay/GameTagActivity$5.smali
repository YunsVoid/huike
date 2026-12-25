.class Lcom/ache/replay/GameTagActivity$5;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameTagActivity;->confirmRemove(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameTagActivity;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$5;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$5;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 283
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$5;->this$0:Lcom/ache/replay/GameTagActivity;

    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$5;->val$str:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/ache/replay/GameTag;->removeCustomGame(Landroid/content/Context;Ljava/lang/String;)Z

    .line 284
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$5;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-static {p1}, Lcom/ache/replay/GameTagActivity;->access$100(Lcom/ache/replay/GameTagActivity;)V

    .line 285
    return-void
.end method
