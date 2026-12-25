.class Lcom/ache/replay/PlayerActivity$8;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/PlayerActivity;->buildBottomBar()Landroid/view/View;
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

    .line 174
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 177
    if-eqz p3, :cond_0

    .line 178
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    .line 179
    invoke-static {p1}, Lcom/ache/replay/PlayerActivity;->access$000(Lcom/ache/replay/PlayerActivity;)Landroid/widget/VideoView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/VideoView;->getDuration()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lcom/ache/replay/PlayerActivity;->updateTimeText(II)V

    .line 181
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 185
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/ache/replay/PlayerActivity;->access$302(Lcom/ache/replay/PlayerActivity;Z)Z

    .line 186
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ache/replay/PlayerActivity;->access$302(Lcom/ache/replay/PlayerActivity;Z)Z

    .line 191
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->access$000(Lcom/ache/replay/PlayerActivity;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 192
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$8;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->updateTime()V

    .line 193
    return-void
.end method
