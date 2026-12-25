.class public Lcom/ache/replay/GameWatchService;
.super Landroid/app/Service;
.source "GameWatchService.java"


# static fields
.field public static final ACTION_START:Ljava/lang/String; = "com.ache.replay.WATCH_START"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.ache.replay.WATCH_STOP"

.field private static final NULL_STREAK_NEEDED:I = 0x3

.field private static final POLL_MS:J = 0x2710L

.field private static volatile sRunning:Z


# instance fields
.field private mBall:Lcom/ache/replay/FloatBallView;

.field private mBallShown:Z

.field private mHandler:Landroid/os/Handler;

.field private mLastProblem:Ljava/lang/String;

.field private mLogGame:Ljava/lang/String;

.field private mLogProblem:Ljava/lang/String;

.field private mLp:Landroid/view/WindowManager$LayoutParams;

.field private mNullStreak:I

.field private final mPoll:Ljava/lang/Runnable;

.field private mPollHandler:Landroid/os/Handler;

.field private mPollThread:Landroid/os/HandlerThread;

.field private mShownGame:Ljava/lang/String;

.field private mWm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ache/replay/GameWatchService;->sRunning:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 37
    new-instance v0, Lcom/ache/replay/GameWatchService$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/GameWatchService$1;-><init>(Lcom/ache/replay/GameWatchService;)V

    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mPoll:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/GameWatchService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ache/replay/GameWatchService;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/GameWatchService;->mPollHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/GameWatchService;->mLp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/ache/replay/GameWatchService;->mWm:Landroid/view/WindowManager;

    return-object p0
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 8

    .line 358
    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 359
    :goto_0
    const-string v4, "notification"

    invoke-virtual {p0, v4}, Lcom/ache/replay/GameWatchService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationManager;

    .line 360
    const-string v5, "game_watch"

    if-eqz v4, :cond_1

    .line 361
    new-instance v6, Landroid/app/NotificationChannel;

    const-string v7, "回刻 · 游戏提醒"

    invoke-direct {v6, v5, v7, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 362
    invoke-virtual {v6, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 363
    const-string v3, "游戏启动时提醒你开始回录"

    invoke-virtual {v6, v3}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 364
    invoke-virtual {v4, v6}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 366
    :cond_1
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/ache/replay/MainActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v4, 0xc000000

    invoke-static {p0, v2, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 367
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    const-string v4, "回刻 · 自动提示录屏"

    goto :goto_1

    :cond_2
    const-string v4, "回刻 · 游戏提醒已开启"

    :goto_1
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 368
    if-eqz v0, :cond_3

    .line 369
    const-string v0, "检测到游戏后，显示系统录屏授权"

    goto :goto_2

    .line 371
    :cond_3
    const-string v0, "检测到游戏后，用悬浮窗提醒"

    .line 373
    :goto_2
    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const v3, 0x1080037

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private hideBall()V
    .locals 3

    .line 305
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mShownGame:Ljava/lang/String;

    .line 306
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ache/replay/GameWatchService;->mBallShown:Z

    .line 307
    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    .line 308
    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/ache/replay/GameWatchService;->mWm:Landroid/view/WindowManager;

    if-eqz v2, :cond_0

    .line 310
    :try_start_0
    invoke-interface {v2, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 312
    goto :goto_0

    .line 311
    :catchall_0
    move-exception v1

    .line 314
    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    .line 315
    return-void
.end method

.method public static isRunning()Z
    .locals 1

    .line 74
    sget-boolean v0, Lcom/ache/replay/GameWatchService;->sRunning:Z

    return v0
.end method

.method private maybeAutoRecord(Ljava/lang/String;)V
    .locals 6

    .line 206
    invoke-static {p0}, Lcom/ache/replay/AutoRecordActivity;->canPrompt(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/AutoRecordActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 209
    const/high16 v1, 0x14010000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 210
    invoke-virtual {p0, v0}, Lcom/ache/replay/GameWatchService;->startActivity(Landroid/content/Intent;)V

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u68c0\u6d4b\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "在系统弹窗中确认录屏，即可开始回录。"

    const v3, -0x602f01

    const-wide/16 v4, 0xfa0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    goto :goto_0

    .line 212
    :catchall_0
    move-exception p1

    .line 215
    :cond_0
    :goto_0
    return-void
.end method

.method private showBall(Ljava/lang/String;)V
    .locals 8

    .line 234
    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mShownGame:Ljava/lang/String;

    .line 235
    iget-object p1, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 236
    const-string p1, "window"

    invoke-virtual {p0, p1}, Lcom/ache/replay/GameWatchService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mWm:Landroid/view/WindowManager;

    .line 237
    new-instance p1, Lcom/ache/replay/FloatBallView;

    invoke-direct {p1, p0}, Lcom/ache/replay/FloatBallView;-><init>(Landroid/content/Context;)V

    .line 238
    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    .line 239
    invoke-virtual {p1, v0}, Lcom/ache/replay/FloatBallView;->setAlert(Z)V

    .line 240
    const/high16 p1, 0x42500000    # 52.0f

    invoke-static {p0, p1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 241
    new-instance v7, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x7f6

    const/16 v5, 0x208

    const/4 v6, -0x3

    move-object v1, v7

    move v2, p1

    move v3, p1

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 242
    iput-object v7, p0, Lcom/ache/replay/GameWatchService;->mLp:Landroid/view/WindowManager$LayoutParams;

    .line 243
    const v1, 0x800033

    iput v1, v7, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 244
    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 245
    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v2, 0x43d20000    # 420.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 246
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 247
    iget-object v2, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    new-instance v3, Lcom/ache/replay/GameWatchService$3;

    invoke-direct {v3, p0, v1, p1}, Lcom/ache/replay/GameWatchService$3;-><init>(Lcom/ache/replay/GameWatchService;[II)V

    invoke-static {v2, v3}, Lcom/ache/replay/SaveGesture;->install(Landroid/view/View;Landroid/view/View$OnTouchListener;)V

    .line 294
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/GameWatchService;->mWm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    iget-object v2, p0, Lcom/ache/replay/GameWatchService;->mLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 298
    goto :goto_0

    .line 295
    :catch_0
    move-exception p1

    .line 296
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;

    .line 297
    return-void

    .line 300
    :cond_0
    :goto_0
    iput-boolean v0, p0, Lcom/ache/replay/GameWatchService;->mBallShown:Z

    .line 301
    return-void
.end method


# virtual methods
.method public applyTick(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 132
    iget-object v0, p0, Lcom/ache/replay/GameWatchService;->mLogProblem:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/GameWatchService;->mLogGame:Ljava/lang/String;

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 133
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6a21\u5f0f="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " problem="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " game="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GameWatch"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mLogProblem:Ljava/lang/String;

    .line 135
    iput-object p2, p0, Lcom/ache/replay/GameWatchService;->mLogGame:Ljava/lang/String;

    .line 137
    :cond_1
    invoke-static {p0}, Lcom/ache/replay/Settings;->isGameWatchOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 138
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 139
    return-void

    .line 141
    :cond_2
    if-eqz p1, :cond_4

    .line 142
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 143
    iget-object p2, p0, Lcom/ache/replay/GameWatchService;->mLastProblem:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 144
    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mLastProblem:Ljava/lang/String;

    .line 145
    const-string v1, "游戏提醒无法运行"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u00b7 \u70b9\u8fd9\u91cc\u53bb\u5f00\u542f"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x3695

    const-wide/16 v4, 0x1388

    new-instance v6, Lcom/ache/replay/GameWatchService$2;

    invoke-direct {v6, p0, p1}, Lcom/ache/replay/GameWatchService$2;-><init>(Lcom/ache/replay/GameWatchService;Ljava/lang/String;)V

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLandroid/view/View$OnClickListener;)V

    .line 152
    return-void

    .line 154
    :cond_3
    return-void

    .line 156
    :cond_4
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/GameWatchService;->mLastProblem:Ljava/lang/String;

    .line 157
    nop

    .line 158
    const/4 p1, 0x0

    const/4 v0, 0x1

    if-nez p2, :cond_5

    .line 159
    iget v1, p0, Lcom/ache/replay/GameWatchService;->mNullStreak:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ache/replay/GameWatchService;->mNullStreak:I

    goto :goto_0

    .line 161
    :cond_5
    iput p1, p0, Lcom/ache/replay/GameWatchService;->mNullStreak:I

    .line 163
    :goto_0
    if-nez p2, :cond_6

    iget v1, p0, Lcom/ache/replay/GameWatchService;->mNullStreak:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_6

    .line 164
    move p1, v0

    .line 166
    :cond_6
    if-eqz p1, :cond_7

    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {}, Lcom/ache/replay/ReplayService;->isAutoStarted()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 167
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->requestStop(Landroid/content/Context;)V

    .line 168
    const-string v3, "\u5df2\u81ea\u52a8\u505c\u6b62\u5f55\u5236"

    const-string v4, "\u6e38\u620f\u5df2\u9000\u51fa"

    const v5, -0x602f01

    const-wide/16 v6, 0xa28

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    .line 169
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 170
    return-void

    .line 172
    :cond_7
    invoke-static {}, Lcom/ache/replay/ReplayService;->isRecording()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 173
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 174
    return-void

    .line 176
    :cond_8
    if-nez p2, :cond_9

    if-eqz p1, :cond_d

    .line 177
    :cond_9
    if-nez p2, :cond_a

    .line 178
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 179
    return-void

    .line 181
    :cond_a
    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_b

    .line 182
    invoke-direct {p0, p2}, Lcom/ache/replay/GameWatchService;->maybeAutoRecord(Ljava/lang/String;)V

    .line 184
    :cond_b
    iget-boolean p1, p0, Lcom/ache/replay/GameWatchService;->mBallShown:Z

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/ache/replay/GameWatchService;->mShownGame:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 185
    return-void

    .line 187
    :cond_c
    invoke-direct {p0, p2}, Lcom/ache/replay/GameWatchService;->showBall(Ljava/lang/String;)V

    .line 188
    invoke-static {p0}, Lcom/ache/replay/Settings;->getGameWatchMode(Landroid/content/Context;)I

    move-result p1

    if-ne p1, v0, :cond_d

    .line 189
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u68c0\u6d4b\u5230 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "点击悬浮窗开始回录"

    const v3, -0x602f01

    const-wide/16 v4, 0xc80

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    .line 192
    :cond_d
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 79
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 84
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 85
    const/4 v0, 0x1

    sput-boolean v0, Lcom/ache/replay/GameWatchService;->sRunning:Z

    .line 86
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mHandler:Landroid/os/Handler;

    .line 87
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "game-watch"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 88
    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mPollThread:Landroid/os/HandlerThread;

    .line 89
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 90
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mPollThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/GameWatchService;->mPollHandler:Landroid/os/Handler;

    .line 91
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 114
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 115
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ache/replay/GameWatchService;->sRunning:Z

    .line 116
    iget-object v0, p0, Lcom/ache/replay/GameWatchService;->mPollHandler:Landroid/os/Handler;

    .line 117
    if-eqz v0, :cond_0

    .line 118
    iget-object v1, p0, Lcom/ache/replay/GameWatchService;->mPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 121
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/GameWatchService;->mPollThread:Landroid/os/HandlerThread;

    .line 122
    if-eqz v0, :cond_1

    .line 123
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :cond_1
    goto :goto_0

    .line 125
    :catchall_0
    move-exception v0

    .line 127
    :goto_0
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 128
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 95
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "com.ache.replay.WATCH_STOP"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x2

    if-eqz p1, :cond_1

    .line 96
    invoke-virtual {p0}, Lcom/ache/replay/GameWatchService;->stopSelf()V

    .line 97
    return p2

    .line 100
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->buildNotification()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ache/replay/GameWatchService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    goto :goto_1

    .line 101
    :catchall_0
    move-exception p1

    .line 103
    :goto_1
    iget-object p1, p0, Lcom/ache/replay/GameWatchService;->mPollHandler:Landroid/os/Handler;

    .line 104
    const/4 p2, 0x1

    if-eqz p1, :cond_2

    .line 105
    iget-object p3, p0, Lcom/ache/replay/GameWatchService;->mPoll:Ljava/lang/Runnable;

    invoke-virtual {p1, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 106
    iget-object p1, p0, Lcom/ache/replay/GameWatchService;->mPollHandler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/ache/replay/GameWatchService;->mPoll:Ljava/lang/Runnable;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    return p2

    .line 109
    :cond_2
    return p2
.end method

.method public openRemedy(Ljava/lang/String;)V
    .locals 4

    .line 220
    :try_start_0
    const-string v0, "\u4e0a\u5c42"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/high16 v0, 0x10000000

    if-eqz p1, :cond_0

    .line 221
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ache/replay/GameWatchService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 222
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 223
    invoke-virtual {p0, p1}, Lcom/ache/replay/GameWatchService;->startActivity(Landroid/content/Intent;)V

    .line 224
    goto :goto_0

    .line 225
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 226
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 227
    invoke-virtual {p0, p1}, Lcom/ache/replay/GameWatchService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    :goto_0
    goto :goto_1

    .line 229
    :catchall_0
    move-exception p1

    .line 231
    :goto_1
    return-void
.end method

.method public quickStart()V
    .locals 6

    .line 345
    const-string v1, "\u6b63\u5728\u542f\u52a8\u5f55\u5236\u2026"

    const-string v2, "请在系统弹窗中确认录屏。"

    const v3, -0x602f01

    const-wide/16 v4, 0xfa0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    .line 347
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 348
    const-string v1, "com.ache.replay.QUICK_START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 349
    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 350
    invoke-virtual {p0, v0}, Lcom/ache/replay/GameWatchService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 352
    goto :goto_0

    .line 351
    :catchall_0
    move-exception v0

    .line 353
    :goto_0
    invoke-direct {p0}, Lcom/ache/replay/GameWatchService;->hideBall()V

    .line 354
    return-void
.end method

.method public selfCheck()Ljava/lang/String;
    .locals 1

    .line 196
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    const-string v0, "请允许「显示在其他应用上层」，以使用悬浮窗。"

    return-object v0

    .line 199
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/GameTag;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 200
    const-string v0, "请允许「使用情况访问」，以识别当前游戏。"

    return-object v0

    .line 202
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public snapToEdge(I)V
    .locals 1
    iget-object v0, p0, Lcom/ache/replay/GameWatchService;->mBall:Lcom/ache/replay/FloatBallView;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/ache/replay/FloatBallView;->snapNearEdge()V
    :done
    return-void
.end method
