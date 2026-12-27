.class Lcom/ache/replay/PlayerActivity$1;
.super Landroid/widget/SeekBar;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/PlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 114
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, v0, Lcom/ache/replay/PlayerActivity;->cancellingSeek:Z

    .line 115
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iput-boolean v3, v0, Lcom/ache/replay/PlayerActivity;->cancellingSeek:Z

    return p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$1;->this$0:Lcom/ache/replay/PlayerActivity;

    iput-boolean v3, v0, Lcom/ache/replay/PlayerActivity;->cancellingSeek:Z

    throw p1
.end method
