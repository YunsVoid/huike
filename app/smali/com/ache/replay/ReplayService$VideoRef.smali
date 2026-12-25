.class final Lcom/ache/replay/ReplayService$VideoRef;
.super Ljava/lang/Object;
.source "ReplayService.java"

.implements Lcom/ache/replay/QuickClipRange$Frame;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/ReplayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VideoRef"
.end annotation


# instance fields
.field final codecConfig:Z

.field private final data:[B

.field private final entry:Lcom/ache/replay/FrameSpool$Entry;

.field final keyFrame:Z

.field final ptsUs:J

.field private final spool:Lcom/ache/replay/FrameSpool;


# direct methods
.method constructor <init>(Lcom/ache/replay/FrameSpool$Entry;Lcom/ache/replay/FrameSpool;)V
    .locals 2

    .line 1129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1130
    iget-wide v0, p1, Lcom/ache/replay/FrameSpool$Entry;->ptsUs:J

    iput-wide v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    .line 1131
    iget-boolean v0, p1, Lcom/ache/replay/FrameSpool$Entry;->keyFrame:Z

    iput-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->keyFrame:Z

    .line 1132
    iget-boolean v0, p1, Lcom/ache/replay/FrameSpool$Entry;->codecConfig:Z

    iput-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z

    .line 1133
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->data:[B

    .line 1134
    iput-object p1, p0, Lcom/ache/replay/ReplayService$VideoRef;->entry:Lcom/ache/replay/FrameSpool$Entry;

    .line 1135
    iput-object p2, p0, Lcom/ache/replay/ReplayService$VideoRef;->spool:Lcom/ache/replay/FrameSpool;

    .line 1136
    return-void
.end method

.method constructor <init>(Lcom/ache/replay/ReplayService$Frame;)V
    .locals 2

    .line 1120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1121
    iget-wide v0, p1, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    iput-wide v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J

    .line 1122
    iget-boolean v0, p1, Lcom/ache/replay/ReplayService$Frame;->keyFrame:Z

    iput-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->keyFrame:Z

    .line 1123
    iget-boolean v0, p1, Lcom/ache/replay/ReplayService$Frame;->codecConfig:Z

    iput-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z

    .line 1124
    iget-object p1, p1, Lcom/ache/replay/ReplayService$Frame;->data:[B

    iput-object p1, p0, Lcom/ache/replay/ReplayService$VideoRef;->data:[B

    .line 1125
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/ReplayService$VideoRef;->entry:Lcom/ache/replay/FrameSpool$Entry;

    .line 1126
    iput-object p1, p0, Lcom/ache/replay/ReplayService$VideoRef;->spool:Lcom/ache/replay/FrameSpool;

    .line 1127
    return-void
.end method


# virtual methods
.method bytes()[B
    .locals 2

    .line 1140
    iget-object v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->entry:Lcom/ache/replay/FrameSpool$Entry;

    if-nez v0, :cond_0

    .line 1141
    iget-object v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->data:[B

    return-object v0

    .line 1143
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/ReplayService$VideoRef;->spool:Lcom/ache/replay/FrameSpool;

    if-nez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Lcom/ache/replay/FrameSpool;->read(Lcom/ache/replay/FrameSpool$Entry;)[B

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public timestampUs()J
    .locals 2
    iget-wide v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->ptsUs:J
    return-wide v0
.end method

.method public isKeyFrame()Z
    .locals 1
    iget-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->keyFrame:Z
    return v0
.end method

.method public isCodecConfig()Z
    .locals 1
    iget-boolean v0, p0, Lcom/ache/replay/ReplayService$VideoRef;->codecConfig:Z
    return v0
.end method
