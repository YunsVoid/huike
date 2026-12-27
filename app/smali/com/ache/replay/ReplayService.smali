.class public Lcom/ache/replay/ReplayService;
.super Landroid/app/Service;
.source "ReplayService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/ReplayService$Frame;,
        Lcom/ache/replay/ReplayService$VideoRef;
    }
.end annotation


# static fields
.field public static final ACTION_SAVE:Ljava/lang/String; = "com.ache.replay.SAVE"

.field public static final ACTION_START:Ljava/lang/String; = "com.ache.replay.START"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.ache.replay.STOP"

.field private static final AUDIO_BITRATE:I = 0x20000

.field private static final AUDIO_MIME:Ljava/lang/String; = "audio/mp4a-latm"

.field private static final DIM_DELAY:J = 0xc80L

.field public static final EXTRA_AUTO:Ljava/lang/String; = "autoStarted"

.field private static final GAME_POLL_MS:J = 0x4e20L

.field private static final MIME:Ljava/lang/String; = "video/avc"

.field private static final SAMPLE_RATE:I = 0xac44

.field private static volatile sAutoStarted:Z

.field private static volatile sLastSaveAt:J

.field private static volatile sMeasuredFps:I

.field private static volatile sRecording:Z


# instance fields
.field private volatile lastClipEndUs:J

.field private mActualFps:I

.field private final mAudioBuffer:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/ache/replay/ReplayService$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioCodec:Landroid/media/MediaCodec;

.field private mAudioFormat:Landroid/media/MediaFormat;

.field private mAudioMode:I

.field private volatile mAudioOk:Z

.field private mAudioRecord:Landroid/media/AudioRecord;

.field private mAudioThread:Ljava/lang/Thread;

.field private mBitrate:I

.field private final mBuffer:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/ache/replay/ReplayService$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private mBufferBytes:J
.field private bufferLimit:J

.field private mButton:Landroid/view/View;

.field private mCodec:Landroid/media/MediaCodec;

.field private final mConfigCb:Landroid/content/ComponentCallbacks;

.field private volatile mDestroying:Z

.field private mFpsWinFrames:I

.field private mFpsWinStartUs:J

.field private final mGameWatch:Ljava/lang/Runnable;

.field private mHandler:Landroid/os/Handler;

.field private mHeight:I

.field private mInputSurface:Landroid/view/Surface;

.field private volatile mLastGame:Ljava/lang/String;

.field private mLastRotateSaveAt:J

.field private mLockedH:I

.field private mLockedW:I

.field private mMicRecord:Landroid/media/AudioRecord;

.field private mOutputFormat:Landroid/media/MediaFormat;

.field private mProjection:Landroid/media/projection/MediaProjection;

.field private volatile mRebuilding:Z

.field private mReplaySeconds:I

.field private mReplayUs:J

.field private mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

.field private mReuseDisplay:Z

.field private volatile mRunning:Z

.field private final mSaveLock:Ljava/lang/Object;

.field private volatile mSaving:Z

.field private mSpool:Lcom/ache/replay/FrameSpool;

.field private mSpoolNotified:Z

.field private mTargetFps:I

.field private mTargetWidth:I

.field private mThread:Landroid/os/HandlerThread;

.field private mTierName:Ljava/lang/String;

.field private final mUi:Landroid/os/Handler;

.field private mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private mWidth:I

.field private mWm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 74
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ache/replay/ReplayService;->sAutoStarted:Z

    .line 75
    sput-boolean v0, Lcom/ache/replay/ReplayService;->sRecording:Z

    .line 76
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/ache/replay/ReplayService;->sLastSaveAt:J

    .line 78
    sput v0, Lcom/ache/replay/ReplayService;->sMeasuredFps:I

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 49
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 79
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->mFpsWinStartUs:J

    .line 80
    const/4 v2, 0x0

    iput v2, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    .line 81
    const/16 v3, 0x3c

    iput v3, p0, Lcom/ache/replay/ReplayService;->mReplaySeconds:I

    .line 82
    const-wide/32 v4, 0x3938700

    iput-wide v4, p0, Lcom/ache/replay/ReplayService;->mReplayUs:J

    .line 83
    const/16 v4, 0x78

    iput v4, p0, Lcom/ache/replay/ReplayService;->mTargetFps:I

    .line 84
    const/high16 v4, 0x1e00000

    iput v4, p0, Lcom/ache/replay/ReplayService;->mBitrate:I

    .line 85
    const/16 v4, 0x780

    iput v4, p0, Lcom/ache/replay/ReplayService;->mTargetWidth:I

    .line 86
    iput v4, p0, Lcom/ache/replay/ReplayService;->mWidth:I

    .line 87
    const/16 v4, 0x438

    iput v4, p0, Lcom/ache/replay/ReplayService;->mHeight:I

    .line 88
    iput v3, p0, Lcom/ache/replay/ReplayService;->mActualFps:I

    .line 89
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/ache/replay/ReplayService;->mUi:Landroid/os/Handler;

    .line 90
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/ache/replay/ReplayService;->mLastGame:Ljava/lang/String;

    .line 91
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    .line 92
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mDestroying:Z

    .line 93
    iput v2, p0, Lcom/ache/replay/ReplayService;->mLockedW:I

    .line 94
    iput v2, p0, Lcom/ache/replay/ReplayService;->mLockedH:I

    .line 95
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mRebuilding:Z

    .line 99
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mReuseDisplay:Z

    .line 100
    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->mLastRotateSaveAt:J

    .line 101
    iput-object v3, p0, Lcom/ache/replay/ReplayService;->mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 102
    const-string v4, ""

    iput-object v4, p0, Lcom/ache/replay/ReplayService;->mTierName:Ljava/lang/String;

    .line 103
    new-instance v4, Lcom/ache/replay/ReplayService$1;

    invoke-direct {v4, p0}, Lcom/ache/replay/ReplayService$1;-><init>(Lcom/ache/replay/ReplayService;)V

    iput-object v4, p0, Lcom/ache/replay/ReplayService;->mConfigCb:Landroid/content/ComponentCallbacks;

    .line 182
    iput v2, p0, Lcom/ache/replay/ReplayService;->mAudioMode:I

    .line 183
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v4, p0, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    .line 213
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    .line 214
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v4, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    .line 215
    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 217
    iput-object v3, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 218
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mSpoolNotified:Z

    .line 219
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService;->mSaving:Z

    .line 223
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mSaveLock:Ljava/lang/Object;

    .line 242
    new-instance v0, Lcom/ache/replay/ReplayService$2;

    invoke-direct {v0, p0}, Lcom/ache/replay/ReplayService$2;-><init>(Lcom/ache/replay/ReplayService;)V

    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mGameWatch:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/ReplayService;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    return p0
.end method

.method static synthetic access$002(Lcom/ache/replay/ReplayService;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    return p1
.end method

.method static synthetic access$100(Lcom/ache/replay/ReplayService;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/ache/replay/ReplayService;->mDestroying:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/ache/replay/ReplayService;)Lcom/ache/replay/FrameSpool;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/ache/replay/ReplayService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mLastGame:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/ache/replay/ReplayService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/ReplayService;->mWidth:I

    return p0
.end method

.method static synthetic access$1400(Lcom/ache/replay/ReplayService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/ReplayService;->mHeight:I

    return p0
.end method

.method static synthetic access$1500(Lcom/ache/replay/ReplayService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/ReplayService;->mActualFps:I

    return p0
.end method

.method static synthetic access$1800(Lcom/ache/replay/ReplayService;)Landroid/view/WindowManager;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mWm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/ache/replay/ReplayService;)Landroid/view/View;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/ReplayService;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/ache/replay/ReplayService;->mRebuilding:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mUi:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$202(Lcom/ache/replay/ReplayService;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/ache/replay/ReplayService;->mRebuilding:Z

    return p1
.end method

.method static synthetic access$300(Lcom/ache/replay/ReplayService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/ReplayService;->mLockedW:I

    return p0
.end method

.method static synthetic access$302(Lcom/ache/replay/ReplayService;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/ache/replay/ReplayService;->mLockedW:I

    return p1
.end method

.method static synthetic access$400(Lcom/ache/replay/ReplayService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/ache/replay/ReplayService;->mLockedH:I

    return p0
.end method

.method static synthetic access$402(Lcom/ache/replay/ReplayService;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/ache/replay/ReplayService;->mLockedH:I

    return p1
.end method

.method static synthetic access$500(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/ache/replay/ReplayService;)Z
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->autoSaveBeforeRotate()Z

    move-result p0

    return p0
.end method

.method static synthetic access$702(Lcom/ache/replay/ReplayService;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/ache/replay/ReplayService;->mReuseDisplay:Z

    return p1
.end method

.method static synthetic access$800(Lcom/ache/replay/ReplayService;)Ljava/util/ArrayDeque;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    return-object p0
.end method

.method static synthetic access$902(Lcom/ache/replay/ReplayService;J)J
    .locals 0

    .line 49
    iput-wide p1, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    return-wide p1
.end method

.method private autoSaveBeforeRotate()Z
    .locals 8

    .line 803
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mOutputFormat:Landroid/media/MediaFormat;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->beginSave()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 809
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 810
    iget-wide v4, p0, Lcom/ache/replay/ReplayService;->mLastRotateSaveAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3a98

    cmp-long v0, v4, v6

    if-gez v0, :cond_1

    .line 811
    nop

    .line 833
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->endSave()V

    .line 811
    return v1

    .line 813
    :cond_1
    :try_start_1
    iput-wide v2, p0, Lcom/ache/replay/ReplayService;->mLastRotateSaveAt:J

    .line 814
    nop

    .line 815
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 816
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->isFailed()Z

    move-result v2

    if-nez v2, :cond_2

    .line 817
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->frameCount()I

    move-result v0

    goto :goto_0

    .line 819
    :cond_2
    move v0, v1

    :goto_0
    if-nez v0, :cond_3

    .line 820
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 821
    :try_start_2
    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    .line 822
    monitor-exit v0

    move v0, v2

    goto :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 825
    :cond_3
    :goto_1
    const/16 v2, 0xa

    if-ge v0, v2, :cond_4

    .line 826
    nop

    .line 833
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->endSave()V

    .line 826
    return v1

    .line 828
    :cond_4
    :try_start_4
    const-string v0, "_\u8f6c\u5c4f\u524d"

    invoke-direct {p0, v0}, Lcom/ache/replay/ReplayService;->saveReplayInternal(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 829
    nop

    .line 833
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->endSave()V

    .line 829
    const/4 v0, 0x1

    return v0

    .line 830
    :catchall_1
    move-exception v0

    .line 831
    nop

    .line 833
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->endSave()V

    .line 831
    return v1

    .line 804
    :cond_5
    :goto_2
    return v1
.end method

.method private beginSave()Z
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSaveLock:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_0
    iget-boolean v1, p0, Lcom/ache/replay/ReplayService;->mSaving:Z

    if-eqz v1, :cond_0

    .line 229
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 231
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mSaving:Z
    invoke-static {p0}, Lcom/ache/replay/MascotSaveBridge;->begin(Ljava/lang/Object;)V


    .line 232
    monitor-exit v0

    return v1

    .line 233
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private buildClipName()Ljava/lang/String;
    .locals 2

    .line 1087
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/GameTag;->detect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1090
    goto :goto_0

    .line 1088
    :catchall_0
    move-exception v0

    .line 1089
    const/4 v0, 0x0

    .line 1091
    :goto_0
    if-nez v0, :cond_0

    .line 1092
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mLastGame:Ljava/lang/String;

    .line 1094
    :cond_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->buildFileName(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static cleanOldClips(Landroid/content/Context;)V
    .locals 1

    .line 1660
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/ache/replay/ReplayService;->cleanOldClips(Landroid/content/Context;Ljava/io/File;)V

    .line 1661
    return-void
.end method

.method public static cleanOldClips(Landroid/content/Context;Ljava/io/File;)V
    .locals 9

    .line 1666
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 1667
    invoke-static {p0}, Lcom/ache/replay/Settings;->getMaxMb(Landroid/content/Context;)I

    move-result p0

    .line 1668
    if-lez p0, :cond_7

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1669
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1670
    nop

    .line 1671
    array-length v2, v0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_1

    aget-object v6, v0, v5

    .line 1672
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".mp4"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1673
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1674
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v3, v6

    .line 1671
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1677
    :cond_1
    int-to-long v5, p0

    const-wide/16 v7, 0x400

    mul-long/2addr v5, v7

    mul-long/2addr v5, v7

    .line 1678
    cmp-long p0, v3, v5

    if-gtz p0, :cond_2

    .line 1679
    return-void

    .line 1681
    :cond_2
    new-instance p0, Lcom/ache/replay/ReplayService$10;

    invoke-direct {p0}, Lcom/ache/replay/ReplayService$10;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1687
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 1688
    cmp-long v1, v3, v5

    if-lez v1, :cond_6

    .line 1689
    if-eqz p1, :cond_3

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1690
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 1691
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_4

    .line 1692
    sub-long/2addr v3, v1

    .line 1694
    :cond_4
    nop

    .line 1698
    :cond_5
    goto :goto_1

    .line 1696
    :cond_6
    return-void

    .line 1701
    :cond_7
    goto :goto_2

    .line 1700
    :catchall_0
    move-exception p0

    .line 1702
    :goto_2
    return-void
.end method

.method private countFps(JZ)V
    .locals 7

    .line 848
    if-eqz p3, :cond_0

    .line 849
    return-void

    .line 851
    :cond_0
    iget-wide v0, p0, Lcom/ache/replay/ReplayService;->mFpsWinStartUs:J

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    const/4 v2, 0x0

    if-nez p3, :cond_1

    .line 852
    iput-wide p1, p0, Lcom/ache/replay/ReplayService;->mFpsWinStartUs:J

    .line 853
    iput v2, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    .line 854
    return-void

    .line 856
    :cond_1
    iget p3, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    .line 857
    sub-long v0, p1, v0

    .line 858
    const-wide/32 v3, 0xf4240

    cmp-long v3, v0, v3

    if-ltz v3, :cond_2

    .line 859
    int-to-double v3, p3

    const-wide v5, 0x412e848000000000L    # 1000000.0

    mul-double/2addr v3, v5

    long-to-double v0, v0

    div-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p3, v0

    sput p3, Lcom/ache/replay/ReplayService;->sMeasuredFps:I

    .line 860
    iput-wide p1, p0, Lcom/ache/replay/ReplayService;->mFpsWinStartUs:J

    .line 861
    iput v2, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    .line 863
    :cond_2
    return-void
.end method

.method public static dirUsageBytes(Landroid/content/Context;)J
    .locals 7

    .line 1644
    nop

    .line 1646
    const-wide/16 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1647
    if-eqz p0, :cond_1

    .line 1648
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 1649
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".mp4"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1650
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v0, v4

    .line 1648
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1655
    :cond_1
    goto :goto_1

    .line 1654
    :catchall_0
    move-exception p0

    .line 1656
    :goto_1
    return-wide v0
.end method

.method private static disposeCodec(Landroid/media/MediaCodec;Landroid/view/Surface;)V
    .locals 1

    .line 866
    if-eqz p0, :cond_0

    .line 868
    :try_start_0
    invoke-virtual {p0}, Landroid/media/MediaCodec;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 870
    goto :goto_0

    .line 869
    :catchall_0
    move-exception v0

    .line 872
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/media/MediaCodec;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 874
    goto :goto_1

    .line 873
    :catchall_1
    move-exception p0

    .line 876
    :cond_0
    :goto_1
    if-eqz p1, :cond_1

    .line 878
    :try_start_2
    invoke-virtual {p1}, Landroid/view/Surface;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 880
    goto :goto_2

    .line 879
    :catchall_2
    move-exception p0

    .line 882
    :cond_1
    :goto_2
    return-void
.end method

.method private endSave()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSaveLock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/MascotSaveBridge;->end(Ljava/lang/Object;)V
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mSaving:Z

    .line 240
    monitor-exit v0

    .line 241
    return-void

    .line 240
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static fmtBytes(J)Ljava/lang/String;
    .locals 3

    .line 1625
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    .line 1626
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1628
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x400

    div-long/2addr p0, v1

    const-wide/16 v1, 0x1

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getReplayDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 1632
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1633
    if-nez v0, :cond_0

    .line 1634
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 1636
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v1, "clips"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1637
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1638
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1640
    :cond_1
    return-object p0
.end method

.method private hasKeyFrameAhead()Z
    .locals 2

    .line 632
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 633
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 634
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/ReplayService$Frame;

    iget-boolean v1, v1, Lcom/ache/replay/ReplayService$Frame;->keyFrame:Z

    if-eqz v1, :cond_0

    .line 635
    const/4 v0, 0x1

    return v0

    .line 638
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private hasMicPermission()Z
    .locals 2

    .line 964
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v1}, Lcom/ache/replay/ReplayService;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 965
    :catchall_0
    move-exception v1

    .line 966
    return v0
.end method

.method public static isAutoStarted()Z
    .locals 1

    .line 261
    sget-boolean v0, Lcom/ache/replay/ReplayService;->sAutoStarted:Z

    return v0
.end method

.method public static isRecording()Z
    .locals 1

    .line 272
    sget-boolean v0, Lcom/ache/replay/ReplayService;->sRecording:Z

    return v0
.end method

.method public static lastSaveAt()J
    .locals 2

    .line 838
    sget-wide v0, Lcom/ache/replay/ReplayService;->sLastSaveAt:J

    return-wide v0
.end method

.method public static measuredFps()I
    .locals 1

    .line 843
    sget v0, Lcom/ache/replay/ReplayService;->sMeasuredFps:I

    return v0
.end method

.method private static mixPcm([B[BI[B)[B
    .locals 6

    .line 971
    move-object v0, p3
    # Preserve the zero tail of a fresh array on an odd partial read.
    add-int/lit8 v1, p2, -0x1
    const/4 v2, 0x0
    aput-byte v2, v0, v1

    .line 972
    const/4 v1, 0x0

    .line 974
    :goto_0
    add-int/lit8 v2, v1, 0x1

    .line 975
    if-ge v2, p2, :cond_2

    .line 976
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    aget-byte v4, p0, v2

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    int-to-short v3, v3

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    aget-byte v5, p1, v2

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    int-to-short v4, v4

    add-int/2addr v3, v4

    .line 977
    const/16 v4, 0x7fff

    if-le v3, v4, :cond_0

    .line 978
    move v3, v4

    goto :goto_1

    .line 979
    :cond_0
    const/16 v4, -0x8000

    if-ge v3, v4, :cond_1

    .line 980
    move v3, v4

    .line 982
    :cond_1
    :goto_1
    and-int/lit16 v4, v3, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 983
    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 984
    add-int/lit8 v1, v1, 0x2

    .line 985
    nop

    .line 988
    goto :goto_0

    .line 986
    :cond_2
    return-object v0
.end method

.method private muxClip(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/ReplayService$VideoRef;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            ")V"
        }
    .end annotation

    .line 1467
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5199\u7247\u5f00\u59cb \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u5e27"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1468
    if-nez v2, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1467
    invoke-static {v1, v3}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 1469
    nop

    .line 1470
    const/4 v3, 0x0

    move/from16 v4, p4
    if-lez v4, :normal_start
    invoke-static {v0, v4}, Lcom/ache/replay/QuickClipRange;->start(Ljava/util/List;I)I
    move-result v4
    goto/16 :goto_2

    :normal_start
    move v4, v3

    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 1471
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ache/replay/ReplayService$VideoRef;

    iget-boolean v6, v5, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z
    if-nez v6, :cond_1
    iget-wide v8, v1, Lcom/ache/replay/ReplayService;->lastClipEndUs:J
    const-wide/32 v10, 0x4c4b40
    sub-long/2addr v8, v10
    iget-wide v10, v5, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J
    cmp-long v6, v10, v8
    if-ltz v6, :cond_1
    iget-boolean v5, v5, Lcom/ache/replay/ReplayService$VideoRef;->keyFrame:Z

    if-eqz v5, :cond_1

    .line 1472
    nop

    .line 1473
    goto :goto_2

    .line 1470
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, -0x1

    .line 1476
    :goto_2
    const/16 v5, -0x3695

    if-gez v4, :cond_3

    .line 1477
    const-string v0, "暂时没有可保存的画面"

    const-string v2, "请稍等片刻，再保存一次。"

    invoke-direct {v1, v0, v2, v5}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1478
    return-void

    .line 1480
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ache/replay/ReplayService$VideoRef;

    .line 1483
    nop

    .line 1484
    move v8, v3

    :goto_3
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_5

    .line 1485
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/ache/replay/ReplayService$VideoRef;

    iget-boolean v9, v9, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z

    if-eqz v9, :cond_4

    .line 1486
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ache/replay/ReplayService$VideoRef;

    .line 1487
    goto :goto_4

    .line 1484
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    .line 1490
    :goto_4
    iget-object v9, v1, Lcom/ache/replay/ReplayService;->mOutputFormat:Landroid/media/MediaFormat;

    if-nez v9, :cond_6

    .line 1491
    const-string v0, "\u7f16\u7801\u5668\u5c1a\u672a\u5c31\u7eea"

    const-string v2, "请稍等片刻，再保存一次。"

    invoke-direct {v1, v0, v2, v5}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1492
    return-void

    .line 1495
    :cond_6
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v9, 0x1

    sub-int/2addr v5, v9

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ache/replay/ReplayService$VideoRef;

    iget-wide v11, v5, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J
    move/from16 v5, p4
    if-lez v5, :range_end_ready
    invoke-static {v0}, Lcom/ache/replay/QuickClipRange;->endUs(Ljava/util/List;)J
    move-result-wide v11
    :range_end_ready

    .line 1499
    iget-boolean v5, v1, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    if-eqz v5, :cond_8

    iget-object v5, v1, Lcom/ache/replay/ReplayService;->mAudioFormat:Landroid/media/MediaFormat;

    if-nez v5, :cond_7

    goto :goto_5

    .line 1502
    :cond_7
    iget-object v5, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    monitor-enter v5

    .line 1503
    :try_start_0
    new-instance v13, Ljava/util/ArrayList;

    iget-object v14, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1504
    monitor-exit v5

    goto :goto_6

    :catchall_0
    move-exception v0

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1500
    :cond_8
    :goto_5
    const/4 v13, 0x0

    .line 1506
    :goto_6
    const-wide/16 v14, 0x0

    if-eqz v13, :cond_a

    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    cmp-long v5, v11, v14

    if-gtz v5, :cond_9

    goto :goto_7

    .line 1507
    :cond_9
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v9

    invoke-virtual {v13, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v14, v5, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    sub-long v14, v11, v14

    goto :goto_8

    :cond_a
    :goto_7
    nop

    .line 1510
    :goto_8
    if-eqz p3, :cond_b

    move-object/from16 v5, p3

    goto :goto_9

    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/ReplayService;->buildClipName()Ljava/lang/String;

    move-result-object v5

    .line 1511
    :goto_9
    if-eqz v2, :cond_c

    const-string v6, ".mp4"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1512
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v9, v16, -0x4

    invoke-virtual {v5, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ".mp4"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1514
    :cond_c
    new-instance v2, Ljava/io/File;

    invoke-static/range {p0 .. p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    invoke-direct {v2, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1515
    nop

    .line 1517
    :try_start_1
    new-instance v6, Landroid/media/MediaMuxer;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9, v3}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 1518
    :try_start_2
    iget-object v9, v1, Lcom/ache/replay/ReplayService;->mOutputFormat:Landroid/media/MediaFormat;

    invoke-virtual {v6, v9}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v9

    .line 1519
    if-eqz v13, :cond_e

    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_d

    goto :goto_a

    :cond_d
    iget-object v3, v1, Lcom/ache/replay/ReplayService;->mAudioFormat:Landroid/media/MediaFormat;

    invoke-virtual {v6, v3}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    goto :goto_b

    :cond_e
    :goto_a
    const/4 v3, -0x1

    .line 1520
    :goto_b
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->start()V
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/MascotSaveBridge;->writing(Ljava/lang/Object;)V

    .line 1521
    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 1523
    if-ltz v3, :cond_16

    .line 1524
    nop

    .line 1525
    :try_start_3
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_c
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v18, :cond_10

    :try_start_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move/from16 v23, v4

    move-object/from16 v4, v18

    check-cast v4, Lcom/ache/replay/ReplayService$Frame;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 1526
    move-object/from16 p2, v5

    :try_start_5
    iget-boolean v5, v4, Lcom/ache/replay/ReplayService$Frame;->codecConfig:Z

    if-eqz v5, :cond_f

    .line 1527
    nop

    .line 1528
    goto :goto_d

    .line 1530
    :cond_f
    move-object/from16 v5, p2

    move/from16 v4, v23

    goto :goto_c

    .line 1525
    :cond_10
    move/from16 v23, v4

    move-object/from16 p2, v5

    const/4 v4, 0x0

    .line 1531
    :goto_d
    if-eqz v4, :cond_11

    .line 1532
    const/16 v18, 0x0

    iget-object v5, v4, Lcom/ache/replay/ReplayService$Frame;->data:[B

    array-length v5, v5

    const-wide/16 v20, 0x0

    const/16 v22, 0x2

    move-object/from16 v17, v10

    move/from16 v19, v5

    invoke-virtual/range {v17 .. v22}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 1533
    iget-object v4, v4, Lcom/ache/replay/ReplayService$Frame;->data:[B

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v6, v3, v4, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_e

    .line 1568
    :catchall_1
    move-exception v0

    goto :goto_10

    .line 1535
    :cond_11
    :goto_e
    :try_start_6
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ache/replay/ReplayService$Frame;

    .line 1536
    iget-boolean v13, v5, Lcom/ache/replay/ReplayService$Frame;->codecConfig:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v13, :cond_12

    .line 1537
    goto :goto_f

    .line 1539
    :cond_12
    move-object/from16 p3, v2

    :try_start_7
    iget-wide v1, v5, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    add-long/2addr v1, v14

    .line 1540
    move-wide/from16 v24, v14

    iget-wide v13, v7, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    cmp-long v13, v1, v13

    if-ltz v13, :cond_14

    cmp-long v13, v1, v11

    if-lez v13, :cond_13

    .line 1541
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-wide/from16 v14, v24

    goto :goto_f

    .line 1543
    :cond_13
    const/16 v18, 0x0

    iget-object v13, v5, Lcom/ache/replay/ReplayService$Frame;->data:[B

    array-length v13, v13

    iget-wide v14, v7, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    sub-long v20, v1, v14

    const/16 v22, 0x0

    move-object/from16 v17, v10

    move/from16 v19, v13

    invoke-virtual/range {v17 .. v22}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 1544
    iget-object v1, v5, Lcom/ache/replay/ReplayService$Frame;->data:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v6, v3, v1, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 1545
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-wide/from16 v14, v24

    goto :goto_f

    .line 1540
    :cond_14
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-wide/from16 v14, v24

    goto :goto_f

    .line 1535
    :cond_15
    move-object/from16 p3, v2

    goto :goto_11

    .line 1568
    :catchall_2
    move-exception v0

    move-object/from16 v1, p0

    :goto_10
    move-object/from16 v5, p2

    goto/16 :goto_17

    :catchall_3
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_17

    .line 1523
    :cond_16
    move-object/from16 p3, v2

    move/from16 v23, v4

    move-object/from16 p2, v5

    .line 1548
    :goto_11
    if-eqz v8, :cond_17

    .line 1549
    invoke-virtual {v8}, Lcom/ache/replay/ReplayService$VideoRef;->bytes()[B

    move-result-object v1

    .line 1550
    if-eqz v1, :cond_17

    .line 1551
    const/16 v18, 0x0

    array-length v2, v1

    const-wide/16 v20, 0x0

    const/16 v22, 0x2

    move-object/from16 v17, v10

    move/from16 v19, v2

    invoke-virtual/range {v17 .. v22}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 1552
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v6, v9, v1, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_12

    .line 1568
    :catchall_4
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move-object/from16 v2, p3

    goto/16 :goto_17

    .line 1555
    :cond_17
    :goto_12
    move/from16 v4, v23

    :goto_13
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_1b

    .line 1556
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/ReplayService$VideoRef;

    .line 1557
    iget-boolean v2, v1, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z

    if-eqz v2, :cond_18

    .line 1558
    move-wide/from16 v23, v11

    goto :goto_15

    .line 1560
    :cond_18
    invoke-virtual {v1}, Lcom/ache/replay/ReplayService$VideoRef;->bytes()[B

    move-result-object v2

    .line 1561
    if-nez v2, :cond_19

    .line 1562
    move-wide/from16 v23, v11

    goto :goto_15

    .line 1564
    :cond_19
    const/16 v18, 0x0

    array-length v3, v2

    iget-wide v13, v1, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    move-wide/from16 v23, v11

    iget-wide v11, v7, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    sub-long v20, v13, v11

    iget-boolean v1, v1, Lcom/ache/replay/ReplayService$VideoRef;->keyFrame:Z

    if-eqz v1, :cond_1a

    const/16 v22, 0x1

    goto :goto_14

    :cond_1a
    const/16 v22, 0x0

    :goto_14
    move-object/from16 v17, v10

    move/from16 v19, v3

    invoke-virtual/range {v17 .. v22}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 1565
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v6, v9, v1, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 1555
    :goto_15
    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v11, v23

    goto :goto_13

    .line 1567
    :cond_1b
    move-wide/from16 v23, v11

    invoke-virtual {v6}, Landroid/media/MediaMuxer;->stop()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1582
    nop

    .line 1584
    :try_start_8
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->release()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 1586
    goto :goto_16

    .line 1585
    :catchall_5
    move-exception v0

    .line 1587
    :goto_16
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    invoke-static {v1, v2}, Lcom/ache/replay/ReplayService;->cleanOldClips(Landroid/content/Context;Ljava/io/File;)V

    .line 1588
    iget-wide v3, v7, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    move/from16 v5, p4
    if-gtz v5, :keep_normal_clip_end
    move-wide/from16 v8, v23
    iput-wide v8, v1, Lcom/ache/replay/ReplayService;->lastClipEndUs:J
    :keep_normal_clip_end
    sub-long v11, v23, v3

    .line 1589
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/ache/replay/ReplayService;->sLastSaveAt:J
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/MascotSaveBridge;->success(Ljava/lang/Object;)V

    .line 1590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4fdd\u5b58\u6210\u529f "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v5, p2

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%.1f \u79d2"

    long-to-double v6, v11

    const-wide v8, 0x412e848000000000L    # 1000000.0

    div-double/2addr v6, v8

    .line 1591
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v3, v4, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1592
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/ache/replay/ReplayService;->fmtBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1590
    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 1593
    const-string v0, "\u7247\u6bb5\u5df2\u4fdd\u5b58"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%.1f \u79d2"

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v8, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1594
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/ache/replay/ReplayService;->fmtBytes(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v5}, Lcom/ache/replay/GameTag;->parseGame(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1593
    const v3, -0x941a58

    invoke-direct {v1, v0, v2, v3}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1595
    return-void

    .line 1568
    :catchall_6
    move-exception v0

    :goto_17
    move-object v10, v6

    goto :goto_18

    :catchall_7
    move-exception v0

    const/4 v10, 0x0

    .line 1569
    :goto_18
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4fdd\u5b58\u5931\u8d25 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1570
    const-string v3, "\u4fdd\u5b58\u5931\u8d25"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, -0x6595

    invoke-direct {v1, v3, v0, v4}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1571
    if-eqz v10, :cond_1c

    .line 1573
    :try_start_9
    invoke-virtual {v10}, Landroid/media/MediaMuxer;->release()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 1575
    goto :goto_19

    .line 1574
    :catchall_8
    move-exception v0

    .line 1578
    :cond_1c
    :goto_19
    :try_start_a
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 1580
    goto :goto_1a

    .line 1579
    :catchall_9
    move-exception v0

    .line 1581
    :goto_1a
    return-void
.end method

.method private notifyUser(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 1598
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/ache/replay/ReplayService$9;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/ache/replay/ReplayService$9;-><init>(Lcom/ache/replay/ReplayService;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1604
    return-void
.end method

.method private onSpoolFailed()V
    .locals 4

    .line 584
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 585
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 586
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 588
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/ache/replay/FrameSpool;->setTrimAllowed(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 590
    goto :goto_0

    .line 589
    :catchall_0
    move-exception v2

    .line 592
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 594
    goto :goto_1

    .line 593
    :catchall_1
    move-exception v0

    .line 596
    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 597
    :try_start_2
    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->clear()V

    .line 598
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 599
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 600
    iget-boolean v0, p0, Lcom/ache/replay/ReplayService;->mSpoolNotified:Z

    if-nez v0, :cond_1

    .line 601
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mSpoolNotified:Z

    .line 602
    const-string v0, "\u5df2\u5207\u56de\u5185\u5b58\u6a21\u5f0f"

    const-string v1, "写入存储失败，已改用内存缓冲，回录时长可能缩短。"

    const/16 v2, -0x6595

    invoke-direct {p0, v0, v1, v2}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 604
    :cond_1
    return-void

    .line 599
    :catchall_2
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v1
.end method

.method private releaseFrameSpool()V
    .locals 4

    .line 550
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 551
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 552
    if-eqz v0, :cond_0

    .line 554
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {v0, v1}, Lcom/ache/replay/FrameSpool;->setTrimAllowed(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 556
    goto :goto_0

    .line 555
    :catchall_0
    move-exception v1

    .line 558
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 560
    goto :goto_1

    .line 559
    :catchall_1
    move-exception v1

    .line 562
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->clear()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 564
    goto :goto_2

    .line 563
    :catchall_2
    move-exception v0

    .line 565
    :goto_2
    return-void

    .line 569
    :cond_0
    :try_start_3
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "spool"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 570
    if-eqz v0, :cond_1

    .line 571
    array-length v1, v0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 572
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 571
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 576
    :cond_1
    goto :goto_4

    .line 575
    :catchall_3
    move-exception v0

    .line 577
    :goto_4
    return-void
.end method

.method public static requestStop(Landroid/content/Context;)V
    .locals 2

    .line 266
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/ReplayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.ache.replay.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    goto :goto_0

    .line 267
    :catchall_0
    move-exception p0

    .line 269
    :goto_0
    return-void
.end method

.method private saveReplayInternal(Ljava/lang/String;)V
    .locals 1
    const/4 v0, 0x0
    invoke-direct {p0, p1, v0}, Lcom/ache/replay/ReplayService;->saveReplayInternal(Ljava/lang/String;I)V
    return-void
.end method

.method private saveReplayInternal(Ljava/lang/String;I)V
    .locals 7

    .line 1432
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 1433
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->isFailed()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->frameCount()I

    move-result v3

    if-lez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 1434
    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1435
    const/4 v5, 0x0

    if-nez v3, :cond_2

    .line 1436
    iget-object v3, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    monitor-enter v3

    .line 1437
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/ReplayService$Frame;

    .line 1438
    new-instance v2, Lcom/ache/replay/ReplayService$VideoRef;

    invoke-direct {v2, v1}, Lcom/ache/replay/ReplayService$VideoRef;-><init>(Lcom/ache/replay/ReplayService$Frame;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1439
    goto :goto_1

    .line 1440
    :cond_1
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1441
    invoke-direct {p0, v4, p1, v5, p2}, Lcom/ache/replay/ReplayService;->muxClip(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1442
    return-void

    .line 1440
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 1453
    :cond_2
    :try_start_2
    invoke-virtual {v0, v1}, Lcom/ache/replay/FrameSpool;->setTrimAllowed(Z)V

    .line 1454
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->beginReadLease()V

    .line 1455
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->snapshot()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ache/replay/FrameSpool$Entry;

    .line 1456
    new-instance v6, Lcom/ache/replay/ReplayService$VideoRef;

    invoke-direct {v6, v3, v0}, Lcom/ache/replay/ReplayService$VideoRef;-><init>(Lcom/ache/replay/FrameSpool$Entry;Lcom/ache/replay/FrameSpool;)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1457
    goto :goto_2

    .line 1458
    :cond_3
    invoke-direct {p0, v4, p1, v5, p2}, Lcom/ache/replay/ReplayService;->muxClip(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1460
    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->endReadLease()V

    .line 1461
    invoke-virtual {v0, v2}, Lcom/ache/replay/FrameSpool;->setTrimAllowed(Z)V

    .line 1462
    nop

    .line 1463
    return-void

    .line 1460
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Lcom/ache/replay/FrameSpool;->endReadLease()V

    .line 1461
    invoke-virtual {v0, v2}, Lcom/ache/replay/FrameSpool;->setTrimAllowed(Z)V

    .line 1462
    throw p1
.end method

.method private setupFrameSpool(Landroid/util/DisplayMetrics;)V
    .locals 3

    .line 532
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->releaseFrameSpool()V

    .line 533
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/ReplayService;->mSpoolNotified:Z

    .line 534
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result p1

    if-nez p1, :cond_0

    .line 535
    return-void

    .line 538
    :cond_0
    :try_start_0
    new-instance p1, Lcom/ache/replay/FrameSpool;

    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/ache/replay/ReplayService;->getReplayDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "spool"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 539
    invoke-static {p0}, Lcom/ache/replay/Settings;->spoolBudgetBytes(Landroid/content/Context;)J

    move-result-wide v1

    invoke-direct {p1, v0, v1, v2}, Lcom/ache/replay/FrameSpool;-><init>(Ljava/io/File;J)V

    .line 540
    invoke-virtual {p1}, Lcom/ache/replay/FrameSpool;->open()Z

    move-result v0

    if-nez v0, :cond_1

    .line 541
    return-void

    .line 543
    :cond_1
    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 546
    goto :goto_0

    .line 544
    :catchall_0
    move-exception p1

    .line 545
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 547
    :goto_0
    return-void
.end method

.method private showFloatButton()V
    .locals 13

    .line 1758
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/ache/replay/ReplayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mWm:Landroid/view/WindowManager;

    .line 1759
    new-instance v0, Lcom/ache/replay/ReplayService$12;

    invoke-direct {v0, p0}, Lcom/ache/replay/ReplayService$12;-><init>(Lcom/ache/replay/ReplayService;)V

    .line 1772
    const/16 v1, 0x34

    const/16 v2, 0x3e

    const/16 v3, 0x2c

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    .line 1773
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBallSize(Landroid/content/Context;)I

    move-result v2

    aget v1, v1, v2

    int-to-float v1, v1

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1774
    new-instance v9, Lcom/ache/replay/FloatBallView;

    invoke-direct {v9, p0}, Lcom/ache/replay/FloatBallView;-><init>(Landroid/content/Context;)V

    .line 1775
    iput-object v9, p0, Lcom/ache/replay/ReplayService;->mButton:Landroid/view/View;

    .line 1776
    new-instance v10, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x7f6

    const/16 v6, 0x208

    const/4 v7, -0x3

    move-object v2, v10

    move v3, v8

    move v4, v8

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1777
    const v1, 0x800033

    iput v1, v10, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1778
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v10, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1779
    const/16 v1, 0x1f4

    iput v1, v10, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1780
    const/4 v1, 0x2

    new-array v3, v1, [I

    .line 1781
    new-instance v11, Lcom/ache/replay/ReplayService$13;

    invoke-direct {v11, p0, v9}, Lcom/ache/replay/ReplayService$13;-><init>(Lcom/ache/replay/ReplayService;Lcom/ache/replay/FloatBallView;)V

    .line 1797
    new-instance v12, Lcom/ache/replay/ReplayService$14;

    move-object v1, v12

    move-object v2, p0

    move-object v4, v10

    move-object v5, v9

    move-object v6, v0

    move v7, v8

    move-object v8, v11

    invoke-direct/range {v1 .. v8}, Lcom/ache/replay/ReplayService$14;-><init>(Lcom/ache/replay/ReplayService;[ILandroid/view/WindowManager$LayoutParams;Lcom/ache/replay/FloatBallView;Ljava/lang/Runnable;ILjava/lang/Runnable;)V

    invoke-static {v9, v12}, Lcom/ache/replay/SaveGesture;->install(Landroid/view/View;Landroid/view/View$OnTouchListener;)V

    .line 1862
    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mWm:Landroid/view/WindowManager;

    invoke-interface {v1, v9, v10}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1863
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mUi:Landroid/os/Handler;

    const-wide/16 v2, 0xc80

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1866
    goto :goto_0

    .line 1864
    :catch_0
    move-exception v0

    .line 1865
    const-string v0, "未授予悬浮窗权限"

    invoke-virtual {p0, v0}, Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V

    .line 1867
    :goto_0
    return-void
.end method

.method private startAudio()V
    .locals 11

    .line 886
    const-string v0, "audio/mp4a-latm"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->getAudioMode(Landroid/content/Context;)I

    move-result v2

    .line 887
    iput v2, p0, Lcom/ache/replay/ReplayService;->mAudioMode:I

    .line 888
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v5, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v5, v4

    .line 889
    :goto_1
    if-eq v2, v4, :cond_3

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v2, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v4

    .line 890
    :goto_3
    if-eqz v5, :cond_4

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-ge v6, v7, :cond_4

    .line 891
    move v5, v1

    .line 893
    :cond_4
    if-eqz v2, :cond_5

    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->hasMicPermission()Z

    move-result v6

    if-nez v6, :cond_5

    .line 894
    move v2, v1

    .line 896
    :cond_5
    if-nez v5, :cond_7

    if-eqz v2, :cond_6

    goto :goto_4

    .line 956
    :cond_6
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    .line 959
    goto/16 :goto_9

    .line 897
    :cond_7
    :goto_4
    const v6, 0xac44

    invoke-static {v0, v6, v3}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v7

    .line 898
    const-string v8, "aac-profile"

    invoke-virtual {v7, v8, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 899
    const-string v8, "bitrate"

    const/high16 v9, 0x20000

    invoke-virtual {v7, v8, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 900
    const-string v8, "max-input-size"

    const/16 v9, 0x4000

    invoke-virtual {v7, v8, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 901
    invoke-static {v0}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    .line 902
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    .line 903
    const/4 v8, 0x0

    move-object v10, v8

    check-cast v10, Landroid/view/Surface;

    move-object v10, v8

    check-cast v10, Landroid/media/MediaCrypto;

    invoke-virtual {v0, v7, v8, v8, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 904
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 905
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u97f3\u9891\u7f16\u7801\u5668 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v7}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 906
    const/16 v0, 0xc

    invoke-static {v6, v0, v3}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v7

    mul-int/lit8 v7, v7, 0x4

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 907
    new-instance v9, Landroid/media/AudioFormat$Builder;

    invoke-direct {v9}, Landroid/media/AudioFormat$Builder;-><init>()V

    invoke-virtual {v9, v3}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 908
    if-eqz v5, :cond_8

    .line 910
    :try_start_1
    new-instance v3, Landroid/media/AudioRecord$Builder;

    invoke-direct {v3}, Landroid/media/AudioRecord$Builder;-><init>()V

    invoke-virtual {v3, v0}, Landroid/media/AudioRecord$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/media/AudioRecord$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioRecord$Builder;

    move-result-object v3

    new-instance v5, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    iget-object v6, p0, Lcom/ache/replay/ReplayService;->mProjection:Landroid/media/projection/MediaProjection;

    invoke-direct {v5, v6}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;-><init>(Landroid/media/projection/MediaProjection;)V

    invoke-virtual {v5, v4}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object v5

    const/16 v6, 0xe

    invoke-virtual {v5, v6}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->build()Landroid/media/AudioPlaybackCaptureConfiguration;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/media/AudioRecord$Builder;->setAudioPlaybackCaptureConfig(Landroid/media/AudioPlaybackCaptureConfiguration;)Landroid/media/AudioRecord$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioRecord$Builder;->build()Landroid/media/AudioRecord;

    move-result-object v3

    iput-object v3, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 913
    goto :goto_5

    .line 911
    :catchall_0
    move-exception v3

    .line 912
    :try_start_2
    iput-object v8, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 915
    :cond_8
    :goto_5
    if-eqz v2, :cond_9

    .line 917
    :try_start_3
    new-instance v2, Landroid/media/AudioRecord$Builder;

    invoke-direct {v2}, Landroid/media/AudioRecord$Builder;-><init>()V

    invoke-virtual {v2, v4}, Landroid/media/AudioRecord$Builder;->setAudioSource(I)Landroid/media/AudioRecord$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/media/AudioRecord$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/media/AudioRecord$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioRecord$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioRecord$Builder;->build()Landroid/media/AudioRecord;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 920
    goto :goto_6

    .line 918
    :catchall_1
    move-exception v0

    .line 919
    :try_start_4
    iput-object v8, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    .line 922
    :cond_9
    :goto_6
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;

    .line 923
    if-nez v0, :cond_a

    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    if-nez v2, :cond_a

    .line 925
    :try_start_5
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 927
    goto :goto_7

    .line 926
    :catch_0
    move-exception v0

    .line 929
    :goto_7
    :try_start_6
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 931
    goto :goto_8

    .line 930
    :catch_1
    move-exception v0

    .line 932
    :goto_8
    :try_start_7
    iput-object v8, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    .line 933
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    .line 934
    return-void

    .line 936
    :cond_a
    if-eqz v0, :cond_b

    .line 937
    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 939
    :cond_b
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    .line 940
    if-eqz v0, :cond_c

    .line 941
    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 943
    :cond_c
    iput-boolean v4, p0, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    .line 946
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/ache/replay/ReplayService$6;

    invoke-direct {v2, p0}, Lcom/ache/replay/ReplayService$6;-><init>(Lcom/ache/replay/ReplayService;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 952
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioThread:Ljava/lang/Thread;

    .line 953
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    .line 954
    return-void

    .line 957
    :catch_2
    move-exception v0

    .line 958
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mAudioOk:Z

    .line 960
    :goto_9
    return-void
.end method

.method private startCapture(ILandroid/content/Intent;)V
    .locals 10

    .line 344
    const-string v0, " @"

    const-string v1, "x"

    const-string v2, " \u00b7 "

    iget-boolean v3, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    if-eqz v3, :cond_0

    .line 345
    return-void

    .line 347
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8bf7\u6c42\u5f00\u59cb\u6355\u83b7 \u00b7 \u8303\u56f4="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 348
    invoke-static {p0}, Lcom/ache/replay/Settings;->getScope(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    const-string v4, "\u5355\u4e2a\u5e94\u7528"

    goto :goto_0

    :cond_1
    const-string v4, "\u6574\u4e2a\u5c4f\u5e55"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 347
    invoke-static {p0, v3}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 350
    :try_start_0
    const-string v3, "media_projection"

    invoke-virtual {p0, v3}, Lcom/ache/replay/ReplayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {v3, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mProjection:Landroid/media/projection/MediaProjection;

    .line 351
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "replay-encoder"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 352
    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mThread:Landroid/os/HandlerThread;

    .line 353
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 354
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/ache/replay/ReplayService;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    .line 355
    iget-object p1, p0, Lcom/ache/replay/ReplayService;->mProjection:Landroid/media/projection/MediaProjection;

    new-instance p2, Lcom/ache/replay/ReplayService$4;

    invoke-direct {p2, p0}, Lcom/ache/replay/ReplayService$4;-><init>(Lcom/ache/replay/ReplayService;)V

    iget-object v3, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 399
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 400
    const-string p2, "window"

    invoke-virtual {p0, p2}, Lcom/ache/replay/ReplayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager;

    .line 401
    if-eqz p2, :cond_2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 402
    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    goto :goto_1

    .line 404
    :cond_2
    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 406
    :goto_1
    invoke-static {p0, p1}, Lcom/ache/replay/Settings;->plan(Landroid/content/Context;Landroid/util/DisplayMetrics;)Lcom/ache/replay/Settings$Plan;

    move-result-object p2

    .line 407
    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v3

    .line 408
    iput v3, p0, Lcom/ache/replay/ReplayService;->mReplaySeconds:I

    .line 409
    int-to-long v3, v3

    const-wide/32 v6, 0xf4240

    mul-long/2addr v3, v6

    iput-wide v3, p0, Lcom/ache/replay/ReplayService;->mReplayUs:J

    .line 410
    iget v3, p2, Lcom/ache/replay/Settings$Plan;->fps:I

    iput v3, p0, Lcom/ache/replay/ReplayService;->mTargetFps:I

    .line 411
    iget v3, p2, Lcom/ache/replay/Settings$Plan;->longSide:I

    iput v3, p0, Lcom/ache/replay/ReplayService;->mTargetWidth:I

    .line 412
    const/4 v3, 0x0

    iput v3, p0, Lcom/ache/replay/ReplayService;->mBitrate:I

    .line 413
    sput v3, Lcom/ache/replay/ReplayService;->sMeasuredFps:I

    .line 414
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lcom/ache/replay/ReplayService;->mFpsWinStartUs:J

    .line 415
    iput v3, p0, Lcom/ache/replay/ReplayService;->mFpsWinFrames:I

    .line 416
    invoke-direct {p0, p1}, Lcom/ache/replay/ReplayService;->setupFrameSpool(Landroid/util/DisplayMetrics;)V

    .line 417
    iget v3, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v3, p0, Lcom/ache/replay/ReplayService;->mLockedW:I

    .line 418
    iget v3, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v3, p0, Lcom/ache/replay/ReplayService;->mLockedH:I

    .line 419
    iget-object v3, p0, Lcom/ache/replay/ReplayService;->mConfigCb:Landroid/content/ComponentCallbacks;

    invoke-virtual {p0, v3}, Lcom/ache/replay/ReplayService;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 420
    iget-object p2, p2, Lcom/ache/replay/Settings$Plan;->label:Ljava/lang/String;

    iput-object p2, p0, Lcom/ache/replay/ReplayService;->mTierName:Ljava/lang/String;

    .line 421
    invoke-virtual {p0, p1}, Lcom/ache/replay/ReplayService;->setupVideoPipeline(Landroid/util/DisplayMetrics;)V

    .line 422
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/ache/replay/ReplayService;->mTierName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mActualFps:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "fps \u00b7 \u56de\u5f55"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mReplaySeconds:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V

    .line 423
    iput-boolean v5, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    .line 424
    sput-boolean v5, Lcom/ache/replay/ReplayService;->sRecording:Z

    .line 425
    iget-object p1, p0, Lcom/ache/replay/ReplayService;->mGameWatch:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 426
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->startAudio()V

    .line 427
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/ache/replay/ReplayService$5;

    invoke-direct {p2, p0}, Lcom/ache/replay/ReplayService$5;-><init>(Lcom/ache/replay/ReplayService;)V

    const-string v3, "replay-pump"

    invoke-direct {p1, p2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 432
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 433
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->showFloatButton()V

    .line 434
    const-string v5, "\u5f55\u5236\u5df2\u5f00\u542f"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/ache/replay/ReplayService;->mTierName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/ache/replay/ReplayService;->mActualFps:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "fps"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x941a58

    const-wide/16 v8, 0xbb8

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 438
    goto :goto_2

    .line 435
    :catch_0
    move-exception p1

    .line 436
    const-string v1, "\u5f55\u5236\u542f\u52a8\u5931\u8d25"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x6595

    const-wide/16 v4, 0x1770

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    .line 437
    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->stopSelf()V

    .line 439
    :goto_2
    return-void
.end method

.method private startForegroundNotice()V
    .locals 8

    .line 324
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/ache/replay/ReplayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "replay"

    const-string v3, "回刻"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 325
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ache/replay/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    const/high16 v3, 0xc000000

    invoke-static {p0, v1, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 326
    new-instance v1, Landroid/content/Intent;

    const-class v5, Lcom/ache/replay/ReplayService;

    invoke-direct {v1, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v6, "com.ache.replay.STOP"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v6, 0x1

    invoke-static {p0, v6, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 327
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "com.ache.replay.SAVE"

    invoke-virtual {v7, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    invoke-static {p0, v4, v5, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 328
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 329
    const-string v2, "回刻 · 回录中"

    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "用悬浮窗保存最近 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u79d2"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const v5, 0x1080037

    invoke-virtual {v2, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 331
    :try_start_0
    new-instance v0, Landroid/app/Notification$Action$Builder;

    const v2, 0x108004e

    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    const-string v5, "\u4fdd\u5b58\u7247\u6bb5"

    invoke-direct {v0, v2, v5, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 332
    new-instance v0, Landroid/app/Notification$Action$Builder;

    const v2, 0x1080038

    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    const-string v3, "停止回录"

    invoke-direct {v0, v2, v3, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 334
    goto :goto_0

    .line 333
    :catchall_0
    move-exception v0

    .line 335
    :goto_0
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 336
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    .line 337
    const/16 v1, 0x20

    invoke-virtual {p0, v6, v0, v1}, Lcom/ache/replay/ReplayService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_1

    .line 339
    :cond_0
    invoke-virtual {p0, v6, v0}, Lcom/ache/replay/ReplayService;->startForeground(ILandroid/app/Notification;)V

    .line 341
    :goto_1
    return-void
.end method

.method private trimBuffer()V
    .locals 6

    .line 607
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 608
    return-void

    .line 610
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v0, v0, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    .line 611
    :goto_0
    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v2, v2, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lcom/ache/replay/ReplayService;->mReplayUs:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 612
    iget-wide v2, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    iget-object v4, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/ReplayService$Frame;

    iget-object v4, v4, Lcom/ache/replay/ReplayService$Frame;->data:[B

    array-length v4, v4

    int-to-long v4, v4

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    goto :goto_0

    .line 614
    :cond_1
    iget-wide v0, p0, Lcom/ache/replay/ReplayService;->bufferLimit:J
    const-wide/16 v2, 0x0
    cmp-long v2, v0, v2
    if-gtz v2, :goto_1
    invoke-static {p0}, Lcom/ache/replay/Settings;->bufferBudgetBytes(Landroid/content/Context;)J

    move-result-wide v0
    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->bufferLimit:J

    .line 615
    :goto_1
    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 616
    iget-wide v2, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 617
    cmp-long v4, v2, v0

    if-gtz v4, :cond_2

    .line 618
    goto :goto_2

    .line 620
    :cond_2
    iget-object v4, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/ReplayService$Frame;

    iget-object v4, v4, Lcom/ache/replay/ReplayService$Frame;->data:[B

    array-length v4, v4

    int-to-long v4, v4

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 622
    goto :goto_1

    .line 623
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->hasKeyFrameAhead()Z

    move-result v0

    if-nez v0, :cond_4

    .line 624
    iget-wide v0, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/ReplayService$Frame;

    iget-object v2, v2, Lcom/ache/replay/ReplayService$Frame;->data:[B

    array-length v2, v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    goto :goto_2

    .line 626
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 627
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 629
    :cond_5
    return-void
.end method


# virtual methods
.method public ballSpringBack(Lcom/ache/replay/FloatBallView;)V
    .locals 3

    .line 1871
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/ache/replay/FloatBallView;->ballScale()F

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1872
    const-wide/16 v1, 0x1cc

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1873
    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_MOVE:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1874
    new-instance v1, Lcom/ache/replay/ReplayService$15;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/ReplayService$15;-><init>(Lcom/ache/replay/ReplayService;Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1883
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1884
    return-void
.end method

.method public notifyUserOnMain(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    .line 1610
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/Settings;->hasOverlay(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1613
    goto :goto_0

    .line 1611
    :catchall_0
    move-exception v0

    .line 1612
    const/4 v0, 0x0

    .line 1614
    :goto_0
    if-eqz v0, :cond_0

    .line 1615
    const-wide/16 v5, 0xaf0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-static/range {v1 .. v6}, Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    .line 1616
    return-void

    .line 1618
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_1

    .line 1619
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u00b7 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1621
    :cond_1
    invoke-virtual {p0, p1}, Lcom/ache/replay/ReplayService;->toast(Ljava/lang/String;)V

    .line 1622
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 291
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 3

    .line 1903
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/ReplayService;->mDestroying:Z

    .line 1904
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ache/replay/ReplayService;->mRunning:Z

    .line 1908
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/ache/replay/ReplayService;->stopForeground(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1910
    goto :goto_0

    .line 1909
    :catchall_0
    move-exception v0

    .line 1911
    :goto_0
    const-string v0, "\u670d\u52a1\u9500\u6bc1"

    invoke-static {p0, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 1916
    const/4 v0, 0x0

    .line 1919
    sput-boolean v1, Lcom/ache/replay/ReplayService;->sRecording:Z

    .line 1920
    sput-boolean v1, Lcom/ache/replay/ReplayService;->sAutoStarted:Z

    .line 1922
    :try_start_1
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    .line 1923
    if-eqz v1, :cond_0

    .line 1924
    iget-object v2, p0, Lcom/ache/replay/ReplayService;->mGameWatch:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1927
    :cond_0
    goto :goto_1

    .line 1926
    :catch_0
    move-exception v1

    .line 1929
    :goto_1
    :try_start_2
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mConfigCb:Landroid/content/ComponentCallbacks;

    invoke-virtual {p0, v1}, Lcom/ache/replay/ReplayService;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 1931
    goto :goto_2

    .line 1930
    :catch_1
    move-exception v1

    .line 1932
    :goto_2
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;

    .line 1933
    if-eqz v1, :cond_1

    .line 1935
    :try_start_3
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 1937
    goto :goto_3

    .line 1936
    :catch_2
    move-exception v1

    .line 1939
    :goto_3
    :try_start_4
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 1941
    goto :goto_4

    .line 1940
    :catch_3
    move-exception v1

    .line 1942
    :goto_4
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;

    .line 1944
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    .line 1945
    if-eqz v1, :cond_2

    .line 1947
    :try_start_5
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 1949
    goto :goto_5

    .line 1948
    :catch_4
    move-exception v1

    .line 1951
    :goto_5
    :try_start_6
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    .line 1953
    goto :goto_6

    .line 1952
    :catch_5
    move-exception v1

    .line 1954
    :goto_6
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    .line 1956
    :cond_2
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    .line 1957
    if-eqz v1, :cond_3

    .line 1959
    :try_start_7
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    .line 1961
    goto :goto_7

    .line 1960
    :catch_6
    move-exception v1

    .line 1963
    :goto_7
    :try_start_8
    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    .line 1965
    goto :goto_8

    .line 1964
    :catch_7
    move-exception v1

    .line 1966
    :goto_8
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    .line 1968
    :cond_3
    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->releaseVideoPipeline()V

    .line 1970
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->releaseFrameSpool()V

    .line 1972
    :try_start_9
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mProjection:Landroid/media/projection/MediaProjection;

    .line 1973
    if-eqz v0, :cond_4

    .line 1974
    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_8

    .line 1977
    :cond_4
    goto :goto_9

    .line 1976
    :catch_8
    move-exception v0

    .line 1979
    :goto_9
    :try_start_a
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mWm:Landroid/view/WindowManager;

    .line 1980
    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/ache/replay/ReplayService;->mButton:Landroid/view/View;

    if-eqz v1, :cond_5

    .line 1981
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    .line 1984
    :cond_5
    goto :goto_a

    .line 1983
    :catch_9
    move-exception v0

    .line 1986
    :goto_a
    :try_start_b
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mThread:Landroid/os/HandlerThread;

    .line 1987
    if-eqz v0, :cond_6

    .line 1988
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a

    .line 1991
    :cond_6
    goto :goto_b

    .line 1990
    :catch_a
    move-exception v0

    .line 1994
    :goto_b
    const-string v0, "\u5f55\u5236\u670d\u52a1\u505c\u6b62"

    invoke-static {p0, v0}, Lcom/ache/replay/ErrorLog;->endSession(Landroid/content/Context;Ljava/lang/String;)V

    .line 1995
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 1996
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 296
    const/4 p2, 0x1

    if-eqz p1, :cond_1

    const-string p3, "com.ache.replay.SAVE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 297
    const-string p3, "com.ache.replay.QUICK_CLIP_SECONDS"
    const/4 v0, 0x0
    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iget-object p1, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    .line 298
    if-eqz p1, :cond_0

    .line 299
    new-instance p3, Lcom/ache/replay/ReplayService$3;

    invoke-direct {p3, p0, v0}, Lcom/ache/replay/ReplayService$3;-><init>(Lcom/ache/replay/ReplayService;I)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 306
    :cond_0
    return p2

    .line 308
    :cond_1
    if-eqz p1, :cond_2

    const-string p3, "com.ache.replay.STOP"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 309
    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->stopSelf()V

    .line 310
    const/4 p1, 0x2

    return p1

    .line 312
    :cond_2
    if-eqz p1, :cond_3

    const-string p3, "com.ache.replay.START"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 313
    const-string p3, "resultCode"

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 314
    const-string v1, "data"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .line 315
    const-string v2, "autoStarted"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/ache/replay/ReplayService;->sAutoStarted:Z

    .line 316
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->startForegroundNotice()V

    .line 317
    invoke-static {p0}, Lcom/ache/replay/ReplayService;->cleanOldClips(Landroid/content/Context;)V

    .line 318
    invoke-direct {p0, p3, v1}, Lcom/ache/replay/ReplayService;->startCapture(ILandroid/content/Intent;)V

    .line 320
    :cond_3
    return p2
.end method

.method public pumpAudio()V
    .locals 22

    .line 995
    move-object/from16 v1, p0

    .line 996
    const/16 v2, 0x800

    new-array v3, v2, [B

    .line 997
    new-array v4, v2, [B
    new-array v0, v2, [B
    move-object/16 v21, v0

    .line 998
    new-instance v5, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v5}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 999
    nop

    .line 1000
    const-wide/16 v6, 0x0

    move-wide v8, v6

    .line 1001
    :goto_0
    iget-boolean v0, v1, Lcom/ache/replay/ReplayService;->mRunning:Z

    if-eqz v0, :cond_c

    .line 1003
    :try_start_0
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioRecord:Landroid/media/AudioRecord;

    .line 1004
    const/4 v10, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v3, v10, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v0

    goto :goto_1

    :cond_0
    move v0, v10

    .line 1005
    :goto_1
    iget-object v11, v1, Lcom/ache/replay/ReplayService;->mMicRecord:Landroid/media/AudioRecord;

    .line 1006
    if-eqz v11, :cond_1

    invoke-virtual {v11, v4, v10, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v11

    goto :goto_2

    :cond_1
    move v11, v10

    .line 1007
    :goto_2
    invoke-static {v0, v10}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 1008
    if-lez v12, :cond_6

    .line 1009
    if-lez v0, :cond_2

    if-lez v11, :cond_2

    .line 1010
    move-object/from16 v13, v21
    invoke-static {v3, v4, v12, v13}, Lcom/ache/replay/ReplayService;->mixPcm([B[BI[B)[B

    move-result-object v0

    move-object v11, v0

    goto :goto_3

    .line 1011
    :cond_2
    if-lez v11, :cond_3

    .line 1012
    move-object v11, v4

    goto :goto_3

    .line 1014
    :cond_3
    move-object v11, v3

    .line 1016
    :goto_3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1038
    :try_start_2
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    const-wide/16 v13, 0x2710

    invoke-virtual {v0, v13, v14}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v15

    .line 1039
    if-ltz v15, :cond_5

    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, v15}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1040
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1041
    invoke-virtual {v0, v11, v10, v12}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 1042
    iget-object v14, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    const/16 v16, 0x0

    const-wide/32 v17, 0xf4240

    mul-long v17, v17, v8

    const-wide/32 v19, 0x2b110

    div-long v18, v17, v19

    const/16 v20, 0x0

    move/from16 v17, v12

    invoke-virtual/range {v14 .. v20}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 1044
    :cond_5
    int-to-long v11, v12

    add-long/2addr v8, v11

    .line 1047
    :cond_6
    :goto_5
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, v5, v6, v7}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    .line 1048
    const/4 v11, -0x2

    if-ne v0, v11, :cond_7

    .line 1049
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, v1, Lcom/ache/replay/ReplayService;->mAudioFormat:Landroid/media/MediaFormat;

    move-object/from16 v20, v3

    goto/16 :goto_9

    .line 1051
    :cond_7
    if-gez v0, :cond_8

    .line 1052
    nop

    .line 1080
    goto/16 :goto_0

    .line 1054
    :cond_8
    iget-object v11, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v11, v0}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 1055
    if-eqz v11, :cond_b

    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v12, :cond_b

    .line 1056
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1057
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v13, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1058
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v14, v12, [B

    .line 1059
    invoke-virtual {v11, v14}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1060
    iget v11, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v11, v11, 0x2

    if-eqz v11, :cond_9

    const/4 v11, 0x1

    move/from16 v18, v11

    goto :goto_6

    :cond_9
    move/from16 v18, v10

    .line 1061
    :goto_6
    iget-object v11, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    monitor-enter v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1063
    :try_start_3
    iget-object v12, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    new-instance v15, Lcom/ache/replay/ReplayService$Frame;

    move-object/from16 v20, v3

    iget-wide v2, v5, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/16 v17, 0x0

    move-object v13, v15

    move-object v6, v15

    move-wide v15, v2

    invoke-direct/range {v13 .. v18}, Lcom/ache/replay/ReplayService$Frame;-><init>([BJZZ)V

    invoke-virtual {v12, v6}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1064
    iget-object v2, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v2, v2, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    .line 1065
    :goto_7
    iget-object v6, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    iget-object v6, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v6, v6, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    sub-long v6, v2, v6

    iget-wide v12, v1, Lcom/ache/replay/ReplayService;->mReplayUs:J

    cmp-long v6, v6, v12

    if-lez v6, :cond_a

    .line 1066
    iget-object v6, v1, Lcom/ache/replay/ReplayService;->mAudioBuffer:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    .line 1070
    :cond_a
    nop

    .line 1071
    :try_start_4
    monitor-exit v11

    goto :goto_8

    .line 1068
    :catchall_1
    move-exception v0

    .line 1069
    throw v0

    .line 1071
    :catchall_2
    move-exception v0

    monitor-exit v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    throw v0

    .line 1055
    :cond_b
    move-object/from16 v20, v3

    .line 1073
    :goto_8
    iget-object v2, v1, Lcom/ache/replay/ReplayService;->mAudioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2, v0, v10}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 1075
    :goto_9
    nop

    .line 1076
    nop

    .line 1077
    move-object/from16 v3, v20

    const/16 v2, 0x800

    const-wide/16 v6, 0x0

    goto/16 :goto_5

    .line 1078
    :catch_0
    move-exception v0

    .line 1079
    return-void

    .line 1082
    :cond_c
    return-void
.end method

.method public pumpEncoder()V
    .locals 22

    .line 443
    move-object/from16 v1, p0
    const/4 v0, 0x0
    move-object/16 v20, v0

    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 444
    const/4 v3, 0x0

    move v4, v3

    .line 445
    :goto_0
    iget-boolean v0, v1, Lcom/ache/replay/ReplayService;->mRunning:Z

    if-eqz v0, :cond_d

    .line 446
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mCodec:Landroid/media/MediaCodec;

    .line 447
    const-wide/16 v5, 0x1e

    if-nez v0, :cond_1

    .line 448
    iget-boolean v0, v1, Lcom/ache/replay/ReplayService;->mRebuilding:Z

    if-eqz v0, :cond_0

    .line 450
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 452
    :goto_1
    goto/16 :goto_a

    .line 451
    :catch_0
    move-exception v0

    goto :goto_1

    .line 454
    :cond_0
    const-string v0, "\u6cf5\u9000\u51fa\uff1a\u7f16\u7801\u5668\u4e3a\u7a7a\u4e14\u4e0d\u5728\u91cd\u5efa"

    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 455
    return-void

    .line 459
    :cond_1
    const-wide/16 v7, 0x2710

    :try_start_1
    invoke-virtual {v0, v2, v7, v8}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v7

    .line 460
    const/4 v8, -0x2

    if-ne v7, v8, :cond_2

    .line 461
    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, v1, Lcom/ache/replay/ReplayService;->mOutputFormat:Landroid/media/MediaFormat;

    .line 462
    goto/16 :goto_6

    .line 463
    :cond_2
    if-gez v7, :cond_3

    .line 464
    goto/16 :goto_6

    .line 466
    :cond_3
    invoke-virtual {v0, v7}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 467
    if-eqz v8, :cond_8

    iget v10, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v10, :cond_8

    .line 468
    iget v10, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v8, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 469
    iget v10, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v11, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v10, v11

    invoke-virtual {v8, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 470
    iget v10, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 471
    move-object/16 v21, v8

    .line 473
    iget v8, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v11, 0x1

    and-int/2addr v8, v11

    if-eqz v8, :cond_4

    move v15, v11

    goto :goto_2

    :cond_4
    move v15, v3

    .line 474
    :goto_2
    iget v8, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v8, v8, 0x2

    if-eqz v8, :cond_5

    move v8, v11

    goto :goto_3

    :cond_5
    move v8, v3

    .line 475
    :goto_3
    iget-wide v13, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-direct {v1, v13, v14, v8}, Lcom/ache/replay/ReplayService;->countFps(JZ)V

    .line 476
    iget-object v13, v1, Lcom/ache/replay/ReplayService;->mSpool:Lcom/ache/replay/FrameSpool;

    .line 477
    if-eqz v13, :cond_7

    invoke-virtual {v13}, Lcom/ache/replay/FrameSpool;->isFailed()Z

    move-result v11

    if-nez v11, :cond_7

    .line 479
    # Only the synchronous disk writer may borrow this thread-local buffer.
    move-object/from16 v12, v20
    if-eqz v12, :allocate_disk
    array-length v11, v12
    if-ge v11, v10, :read_disk
    :allocate_disk
    const v11, 0x40000
    if-gt v10, v11, :large_disk
    new-array v12, v11, [B
    move-object/16 v20, v12
    goto :read_disk
    :large_disk
    new-array v12, v10, [B
    :read_disk
    move-object/from16 v11, v21
    invoke-virtual {v11, v12, v3, v10}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    iget-wide v10, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-wide/from16 v16, v10

    move-object v11, v13

    move-object v10, v13

    move-wide/from16 v13, v16

    move/from16 v16, v8

    iget v9, v2, Landroid/media/MediaCodec$BufferInfo;->size:I
    move/from16 v17, v9
    invoke-virtual/range {v11 .. v17}, Lcom/ache/replay/FrameSpool;->append([BJZZI)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 480
    iget-wide v11, v1, Lcom/ache/replay/ReplayService;->mReplayUs:J

    invoke-virtual {v10, v11, v12}, Lcom/ache/replay/FrameSpool;->trim(J)V

    goto :goto_5

    .line 482
    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/ReplayService;->onSpoolFailed()V

    goto :goto_5

    .line 485
    :cond_7
    new-array v12, v10, [B
    move-object/from16 v11, v21
    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    iget-object v13, v1, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    monitor-enter v13
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 486
    :try_start_2
    iget-object v14, v1, Lcom/ache/replay/ReplayService;->mBuffer:Ljava/util/ArrayDeque;

    new-instance v11, Lcom/ache/replay/ReplayService$Frame;

    iget-wide v5, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v18, v11

    move-object/from16 v19, v13

    move-object v9, v14

    move-wide v13, v5

    move/from16 v16, v8

    :try_start_3
    invoke-direct/range {v11 .. v16}, Lcom/ache/replay/ReplayService$Frame;-><init>([BJZZ)V

    move-object/from16 v5, v18

    invoke-virtual {v9, v5}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 487
    iget-wide v5, v1, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    int-to-long v8, v10

    add-long/2addr v5, v8

    iput-wide v5, v1, Lcom/ache/replay/ReplayService;->mBufferBytes:J

    .line 488
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/ReplayService;->trimBuffer()V

    .line 489
    monitor-exit v19

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object/from16 v19, v13

    :goto_4
    monitor-exit v19
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0

    :catchall_1
    move-exception v0

    goto :goto_4

    .line 492
    :cond_8
    :goto_5
    invoke-virtual {v0, v7, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 493
    nop

    .line 525
    :goto_6
    move v4, v3

    goto :goto_a

    .line 514
    :catch_1
    move-exception v0

    .line 515
    add-int/lit8 v4, v4, 0x1

    .line 516
    const/16 v5, 0xc8

    if-le v4, v5, :cond_9

    .line 517
    const-string v2, "\u6cf5\u9000\u51fa\uff1a\u7f16\u7801\u5668\u5f02\u5e38\u8fde\u7eed\u8d85\u9650"

    invoke-static {v1, v2, v0}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 518
    const-string v0, "\u5f55\u5236\u5df2\u4e2d\u65ad"

    const-string v2, "\u7f16\u7801\u5668\u5f02\u5e38\uff0c\u8bf7\u91cd\u65b0\u5f00\u59cb\u56de\u5f55"

    const/16 v3, -0x6595

    invoke-direct {v1, v0, v2, v3}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 519
    return-void

    .line 522
    :cond_9
    const-wide/16 v5, 0x1e

    :try_start_5
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    .line 524
    goto :goto_a

    .line 523
    :catch_2
    move-exception v0

    goto :goto_a

    .line 495
    :catch_3
    move-exception v0

    .line 496
    add-int/lit8 v4, v4, 0x1

    .line 497
    const/16 v5, 0xc8

    if-gt v4, v5, :cond_c

    .line 498
    iget-boolean v0, v1, Lcom/ache/replay/ReplayService;->mRebuilding:Z

    if-nez v0, :cond_b

    iget-boolean v0, v1, Lcom/ache/replay/ReplayService;->mRunning:Z

    if-eqz v0, :cond_a

    goto :goto_7

    .line 504
    :cond_a
    const-string v0, "\u6cf5\u9000\u51fa\uff1a\u5df2\u4e0d\u5728\u5f55\u5236\u72b6\u6001"

    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 505
    return-void

    .line 500
    :cond_b
    :goto_7
    const-wide/16 v5, 0x1e

    :try_start_6
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_4

    .line 502
    :goto_8
    goto :goto_9

    .line 501
    :catch_4
    move-exception v0

    goto :goto_8

    .line 525
    :goto_9
    nop

    .line 527
    :goto_a
    goto/16 :goto_0

    .line 511
    :cond_c
    const-string v2, "\u6cf5\u9000\u51fa\uff1a\u7f16\u7801\u5668 IllegalStateException \u8fde\u7eed\u8d85\u9650"

    invoke-static {v1, v2, v0}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 512
    return-void

    .line 528
    :cond_d
    return-void
.end method

.method public releaseVideoPipeline()V
    .locals 3

    .line 755
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 756
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 757
    iget-boolean v2, p0, Lcom/ache/replay/ReplayService;->mReuseDisplay:Z

    if-eqz v2, :cond_0

    .line 759
    iput-object v0, p0, Lcom/ache/replay/ReplayService;->mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

    goto :goto_0

    .line 762
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 764
    goto :goto_0

    .line 763
    :catchall_0
    move-exception v0

    .line 766
    :goto_0
    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 768
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mCodec:Landroid/media/MediaCodec;

    .line 769
    if-eqz v0, :cond_2

    .line 771
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 773
    goto :goto_1

    .line 772
    :catchall_1
    move-exception v0

    .line 775
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 777
    goto :goto_2

    .line 776
    :catchall_2
    move-exception v0

    .line 778
    :goto_2
    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mCodec:Landroid/media/MediaCodec;

    .line 780
    :cond_2
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mInputSurface:Landroid/view/Surface;

    .line 781
    if-eqz v0, :cond_3

    .line 783
    :try_start_3
    invoke-virtual {v0}, Landroid/view/Surface;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 785
    goto :goto_3

    .line 784
    :catchall_3
    move-exception v0

    .line 786
    :goto_3
    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mInputSurface:Landroid/view/Surface;

    .line 788
    :cond_3
    iput-object v1, p0, Lcom/ache/replay/ReplayService;->mOutputFormat:Landroid/media/MediaFormat;

    .line 789
    return-void
.end method

.method public saveReplay()V
    .locals 1
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/ache/replay/ReplayService;->saveReplay(I)V
    return-void
.end method

.method public saveReplay(I)V
    .locals 3

    if-lez p1, :save_ready
    iget-boolean v0, p0, Lcom/ache/replay/ReplayService;->mRunning:Z
    if-nez v0, :save_ready
    return-void

    :save_ready
    .line 1099
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->beginSave()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1100
    const-string v0, "上一个片段仍在保存，请稍后再试。"

    const v1, -0x602f01

    const-string v2, "\u6b63\u5728\u4fdd\u5b58"

    invoke-direct {p0, v2, v0, v1}, Lcom/ache/replay/ReplayService;->notifyUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1101
    return-void

    .line 1104
    :cond_0
    :try_start_0
    const/4 v0, 0x0
    if-lez p1, :save_full_buffer
    invoke-static {}, Lcom/ache/replay/QuickClipRange;->fileSuffix()Ljava/lang/String;
    move-result-object v0
    :save_full_buffer
    invoke-direct {p0, v0, p1}, Lcom/ache/replay/ReplayService;->saveReplayInternal(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1107
    :goto_0
    invoke-direct {p0}, Lcom/ache/replay/ReplayService;->endSave()V

    .line 1108
    goto :goto_1

    .line 1105
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 1109
    :goto_1
    return-void
.end method

.method public setupVideoPipeline(Landroid/util/DisplayMetrics;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 643
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "x"

    invoke-static/range {p0 .. p1}, Lcom/ache/replay/Settings;->resolvedResIndex(Landroid/content/Context;Landroid/util/DisplayMetrics;)I

    move-result v0

    invoke-static {v2, v0}, Lcom/ache/replay/Settings;->sizeForIndex(Landroid/util/DisplayMetrics;I)[I

    move-result-object v0

    .line 644
    const/4 v4, 0x0

    aget v5, v0, v4

    .line 645
    iput v5, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    .line 646
    const/4 v6, 0x1

    aget v0, v0, v6

    .line 647
    iput v0, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    .line 648
    iget v7, v1, Lcom/ache/replay/ReplayService;->mTargetFps:I

    invoke-static {v5, v0, v7}, Lcom/ache/replay/Settings;->computeBitrate(III)I

    move-result v0

    iput v0, v1, Lcom/ache/replay/ReplayService;->mBitrate:I

    .line 649
    iget v0, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    iget v5, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    const-string v7, "video/avc"

    invoke-static {v7, v0, v5}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v5

    .line 650
    const-string v0, "color-format"

    const v8, 0x7f000789

    invoke-virtual {v5, v0, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 651
    const-string v0, "bitrate"

    iget v8, v1, Lcom/ache/replay/ReplayService;->mBitrate:I

    invoke-virtual {v5, v0, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 652
    const-string v0, "i-frame-interval"

    invoke-virtual {v5, v0, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 655
    :try_start_0
    const-string v0, "priority"

    invoke-virtual {v5, v0, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 657
    goto :goto_0

    .line 656
    :catchall_0
    move-exception v0

    .line 658
    :goto_0
    sget-object v0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v0, v0

    add-int/2addr v0, v6

    new-array v8, v0, [I

    .line 659
    iget v0, v1, Lcom/ache/replay/ReplayService;->mTargetFps:I

    aput v0, v8, v4

    .line 660
    nop

    .line 661
    sget-object v0, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    array-length v0, v0

    sub-int/2addr v0, v6

    move v9, v6

    :goto_1
    if-ltz v0, :cond_1

    .line 662
    sget-object v10, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v10, v10, v0

    iget v11, v1, Lcom/ache/replay/ReplayService;->mTargetFps:I

    if-ge v10, v11, :cond_0

    .line 663
    sget-object v10, Lcom/ache/replay/Settings;->FPS_OPTIONS:[I

    aget v10, v10, v0

    aput v10, v8, v9

    .line 664
    add-int/lit8 v9, v9, 0x1

    .line 661
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 667
    :cond_1
    iget v10, v1, Lcom/ache/replay/ReplayService;->mTargetFps:I

    .line 668
    nop

    .line 669
    nop

    .line 670
    const/4 v11, 0x0

    move v12, v4

    move-object v13, v11

    :goto_2
    if-ge v12, v9, :cond_2

    .line 671
    aget v14, v8, v12

    .line 673
    :try_start_1
    const-string v0, "frame-rate"

    invoke-virtual {v5, v0, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 675
    :try_start_2
    const-string v0, "max-fps-to-encoder"

    invoke-virtual {v5, v0, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 677
    goto :goto_3

    .line 676
    :catchall_1
    move-exception v0

    .line 681
    :goto_3
    :try_start_3
    const-string v0, "operating-rate"

    invoke-virtual {v5, v0, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 683
    goto :goto_4

    .line 682
    :catchall_2
    move-exception v0

    .line 684
    :goto_4
    :try_start_4
    invoke-static {v7}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    .line 685
    move-object v15, v11

    check-cast v15, Landroid/view/Surface;

    move-object v15, v11

    check-cast v15, Landroid/media/MediaCrypto;

    invoke-virtual {v0, v5, v11, v11, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 686
    nop

    .line 687
    nop

    .line 688
    move-object v5, v0

    move v10, v14

    goto :goto_5

    .line 689
    :catch_0
    move-exception v0

    move-object v13, v0

    .line 690
    nop

    .line 670
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_2
    move-object v5, v11

    .line 693
    :goto_5
    if-eqz v5, :cond_6

    .line 697
    invoke-virtual {v5}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v7

    .line 698
    invoke-virtual {v5}, Landroid/media/MediaCodec;->start()V

    .line 700
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u7f16\u7801\u5668 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v5}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " \u00b7 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " \u00b7 \u76ee\u6807 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "fps"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 703
    goto :goto_6

    .line 702
    :catchall_3
    move-exception v0

    .line 708
    :goto_6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1e

    if-lt v0, v8, :cond_3

    .line 710
    int-to-float v0, v10

    :try_start_6
    invoke-virtual {v7, v0, v6}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 712
    goto :goto_7

    .line 711
    :catchall_4
    move-exception v0

    .line 714
    :cond_3
    :goto_7
    iput-object v7, v1, Lcom/ache/replay/ReplayService;->mInputSurface:Landroid/view/Surface;

    .line 717
    :try_start_7
    iget-object v0, v1, Lcom/ache/replay/ReplayService;->mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_4

    .line 720
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8f6c\u5c4f\u7eed\u5f55\uff1a\u590d\u7528 VirtualDisplay \u2192 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 722
    iget-object v6, v1, Lcom/ache/replay/ReplayService;->mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 723
    iput-object v11, v1, Lcom/ache/replay/ReplayService;->mReusableDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 724
    iput-boolean v4, v1, Lcom/ache/replay/ReplayService;->mReuseDisplay:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 726
    :try_start_8
    invoke-virtual {v6, v7}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 728
    goto :goto_8

    .line 727
    :catchall_5
    move-exception v0

    .line 730
    :goto_8
    :try_start_9
    iget v0, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    iget v4, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v6, v0, v4, v2}, Landroid/hardware/display/VirtualDisplay;->resize(III)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_9

    .line 731
    :catchall_6
    move-exception v0

    .line 732
    :goto_9
    goto :goto_a

    .line 734
    :cond_4
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u65b0\u5efa VirtualDisplay "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " @"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "dpi"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 736
    iget-object v14, v1, Lcom/ache/replay/ReplayService;->mProjection:Landroid/media/projection/MediaProjection;

    const-string v15, "replay-capture"

    iget v0, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    iget v4, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v19, 0x10

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 v16, v0

    move/from16 v17, v4

    move/from16 v18, v2

    move-object/from16 v20, v7

    invoke-virtual/range {v14 .. v22}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v6

    .line 738
    :goto_a
    if-eqz v6, :cond_5

    .line 742
    iput-object v5, v1, Lcom/ache/replay/ReplayService;->mCodec:Landroid/media/MediaCodec;

    .line 743
    iput-object v6, v1, Lcom/ache/replay/ReplayService;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 744
    iput v10, v1, Lcom/ache/replay/ReplayService;->mActualFps:I

    .line 750
    nop

    .line 751
    return-void

    .line 739
    :cond_5
    invoke-static {v5, v7}, Lcom/ache/replay/ReplayService;->disposeCodec(Landroid/media/MediaCodec;Landroid/view/Surface;)V

    .line 740
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "VirtualDisplay \u8fd4\u56de null"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 745
    :catchall_7
    move-exception v0

    .line 746
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VirtualDisplay \u521b\u5efa\u5931\u8d25\uff08\u5c3a\u5bf8 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/ache/replay/ReplayService;->mWidth:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/ache/replay/ReplayService;->mHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 748
    invoke-static {v5, v7}, Lcom/ache/replay/ReplayService;->disposeCodec(Landroid/media/MediaCodec;Landroid/view/Surface;)V

    .line 749
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "VirtualDisplay \u521b\u5efa\u5931\u8d25\uff08\u672c\u673a\u578b\u53ef\u80fd\u4e0d\u5141\u8bb8\u91cd\u5efa\uff09"

    invoke-direct {v2, v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 694
    :cond_6
    const-string v0, "\u89c6\u9891\u7f16\u7801\u5668\u521d\u59cb\u5316\u5931\u8d25"

    invoke-static {v1, v0, v13}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 695
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7f16\u7801\u5668\u521d\u59cb\u5316\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public snapToEdge(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V
    .locals 0
    instance-of p2, p1, Lcom/ache/replay/FloatBallView;
    if-eqz p2, :done
    check-cast p1, Lcom/ache/replay/FloatBallView;
    invoke-virtual {p1}, Lcom/ache/replay/FloatBallView;->snapNearEdge()V
    :done
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 1888
    iget-object v0, p0, Lcom/ache/replay/ReplayService;->mHandler:Landroid/os/Handler;

    .line 1889
    if-nez v0, :cond_0

    .line 1890
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/ache/replay/ReplayService;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1892
    :cond_0
    new-instance v1, Lcom/ache/replay/ReplayService$16;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/ReplayService$16;-><init>(Lcom/ache/replay/ReplayService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1898
    return-void
.end method
