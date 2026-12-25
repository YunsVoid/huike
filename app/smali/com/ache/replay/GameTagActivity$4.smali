.class Lcom/ache/replay/GameTagActivity$4;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameTagActivity;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameTagActivity;

.field final synthetic val$strArr:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 262
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$4;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$4;->val$strArr:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 265
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$4;->this$0:Lcom/ache/replay/GameTagActivity;

    iget-object v0, p0, Lcom/ache/replay/GameTagActivity$4;->val$strArr:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {p1, v1, v0}, Lcom/ache/replay/GameTagActivity;->confirmRemove(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    return-void
.end method
