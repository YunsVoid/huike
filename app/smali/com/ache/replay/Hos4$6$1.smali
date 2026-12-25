.class Lcom/ache/replay/Hos4$6$1;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$6;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$6;

.field final synthetic val$view2:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$6;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1187
    iput-object p1, p0, Lcom/ache/replay/Hos4$6$1;->this$0:Lcom/ache/replay/Hos4$6;

    iput-object p2, p0, Lcom/ache/replay/Hos4$6$1;->val$view2:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1190
    iget-object v0, p0, Lcom/ache/replay/Hos4$6$1;->val$view2:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 1191
    return-void
.end method
