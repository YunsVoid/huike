.class public Lcom/ache/replay/AutoRecordActivity;
.super Landroid/app/Activity;
.source "AutoRecordActivity.java"


# static fields
.field private static final CANCEL_COOLDOWN_MS:J = 0x927c0L

.field private static final COOLDOWN_MS:J = 0x15f90L

.field private static final REQ_CAPTURE:I = 0x7d1

.field private static volatile sBlockUntil:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/ache/replay/AutoRecordActivity;->sBlockUntil:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static canPrompt(Landroid/content/Context;)Z
    .locals 4

    .line 17
    invoke-static {p0}, Lcom/ache/replay/Settings;->isGameWatchOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ache/replay/AutoRecordActivity;->sBlockUntil:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 42
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 43
    const/16 v0, 0x7d1

    if-eq p1, v0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/ache/replay/AutoRecordActivity;->finish()V

    .line 45
    return-void

    .line 47
    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    .line 49
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/ache/replay/ReplayService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    const-string v0, "com.ache.replay.START"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    const-string v0, "resultCode"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 52
    const-string p2, "data"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 53
    const-string p2, "autoStarted"

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 54
    invoke-virtual {p0, p1}, Lcom/ache/replay/AutoRecordActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    :goto_0
    goto :goto_1

    .line 58
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/32 v0, 0x927c0

    add-long/2addr p1, v0

    sput-wide p1, Lcom/ache/replay/AutoRecordActivity;->sBlockUntil:J

    .line 60
    :goto_1
    invoke-virtual {p0}, Lcom/ache/replay/AutoRecordActivity;->finish()V

    .line 61
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x15f90

    add-long/2addr v0, v2

    sput-wide v0, Lcom/ache/replay/AutoRecordActivity;->sBlockUntil:J

    .line 24
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 25
    invoke-virtual {p0}, Lcom/ache/replay/AutoRecordActivity;->finish()V

    .line 26
    return-void

    .line 29
    :cond_0
    :try_start_0
    const-string p1, "media_projection"

    invoke-virtual {p0, p1}, Lcom/ache/replay/AutoRecordActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    .line 30
    if-nez p1, :cond_1

    .line 31
    invoke-virtual {p0}, Lcom/ache/replay/AutoRecordActivity;->finish()V

    goto :goto_0

    .line 33
    :cond_1
    invoke-virtual {p1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x7d1

    invoke-virtual {p0, p1, v0}, Lcom/ache/replay/AutoRecordActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    :goto_0
    goto :goto_1

    .line 35
    :catchall_0
    move-exception p1

    .line 36
    invoke-virtual {p0}, Lcom/ache/replay/AutoRecordActivity;->finish()V

    .line 38
    :goto_1
    return-void
.end method
