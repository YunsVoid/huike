.class Lcom/ache/replay/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->onStartTapped()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/MainActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lcom/ache/replay/MainActivity$13;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 473
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/ache/replay/MainActivity$13;->this$0:Lcom/ache/replay/MainActivity;

    const-class v0, Lcom/ache/replay/ReplayService;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 474
    const-string p2, "com.ache.replay.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 476
    :try_start_0
    iget-object p2, p0, Lcom/ache/replay/MainActivity$13;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {p2, p1}, Lcom/ache/replay/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    goto :goto_0

    .line 477
    :catchall_0
    move-exception p1

    .line 479
    :goto_0
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/ache/replay/MainActivity$13$1;

    invoke-direct {p2, p0}, Lcom/ache/replay/MainActivity$13$1;-><init>(Lcom/ache/replay/MainActivity$13;)V

    const-wide/16 v0, 0x190

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 485
    return-void
.end method
