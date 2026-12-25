.class Lcom/ache/replay/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->showPrivacyNoticeIfNeeded()Z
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

    .line 375
    iput-object p1, p0, Lcom/ache/replay/MainActivity$11;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 379
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/MainActivity$11;->this$0:Lcom/ache/replay/MainActivity;

    const-string p2, "replay_privacy"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/ache/replay/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "acked_v1"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 381
    goto :goto_0

    .line 380
    :catchall_0
    move-exception p1

    .line 382
    :goto_0
    :try_start_1
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcom/ache/replay/MainActivity$16;

    iget-object v0, p0, Lcom/ache/replay/MainActivity$11;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p2, v0}, Lcom/ache/replay/MainActivity$16;-><init>(Lcom/ache/replay/MainActivity;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :return

    :catchall_1
    move-exception p1

    :return
    return-void
.end method
