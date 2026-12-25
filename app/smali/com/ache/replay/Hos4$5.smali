.class Lcom/ache/replay/Hos4$5;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->flash(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1145
    iput-object p1, p0, Lcom/ache/replay/Hos4$5;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1148
    iget-object v0, p0, Lcom/ache/replay/Hos4$5;->val$view:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ache/replay/Hos4;->lightUp(Landroid/view/View;Z)V

    .line 1149
    return-void
.end method
