.class Lcom/ache/replay/PlayerActivity$4;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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
.method constructor <init>(Lcom/ache/replay/PlayerActivity;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 84
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-static {p1}, Lcom/ache/replay/PlayerActivity;->access$100(Lcom/ache/replay/PlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u25b6"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-static {p1}, Lcom/ache/replay/PlayerActivity;->access$000(Lcom/ache/replay/PlayerActivity;)Landroid/widget/VideoView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/VideoView;->getDuration()I

    move-result p1

    .line 86
    if-lez p1, :cond_0

    .line 87
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->access$200(Lcom/ache/replay/PlayerActivity;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 88
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->access$200(Lcom/ache/replay/PlayerActivity;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 89
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$4;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {v0, p1, p1}, Lcom/ache/replay/PlayerActivity;->updateTimeText(II)V

    .line 91
    :cond_0
    return-void
.end method
