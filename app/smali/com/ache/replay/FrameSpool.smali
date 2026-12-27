.class final Lcom/ache/replay/FrameSpool;
.super Ljava/lang/Object;
.source "FrameSpool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/FrameSpool$Entry;,
        Lcom/ache/replay/FrameSpool$Seg;
    }
.end annotation


# static fields
.field private static final SEG_BYTES:I = 0x2000000


# instance fields
.field private activeOut:Ljava/io/RandomAccessFile;

.field private activeSegId:I

.field private final budgetBytes:J

.field private final dir:Ljava/io/File;

.field private volatile failed:Z

.field private final index:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/ache/replay/FrameSpool$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final lock:Ljava/lang/Object;

.field private nextSegId:I

.field private readIn:Ljava/io/RandomAccessFile;

.field private readLeases:I

.field private readSegId:I

.field private final segs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/ache/replay/FrameSpool$Seg;",
            ">;"
        }
    .end annotation
.end field

.field private totalBytes:J

.field private trimAllowed:Z


# direct methods
.method constructor <init>(Ljava/io/File;J)V
    .locals 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    .line 64
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    .line 66
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    .line 67
    const/4 v0, 0x1

    iput v0, p0, Lcom/ache/replay/FrameSpool;->nextSegId:I

    .line 68
    const/4 v1, -0x1

    iput v1, p0, Lcom/ache/replay/FrameSpool;->activeSegId:I

    .line 69
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    .line 70
    iput v1, p0, Lcom/ache/replay/FrameSpool;->readSegId:I

    .line 71
    iput-object v2, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    .line 72
    iput-boolean v0, p0, Lcom/ache/replay/FrameSpool;->trimAllowed:Z

    .line 74
    const/4 v0, 0x0

    iput v0, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    .line 75
    iput-boolean v0, p0, Lcom/ache/replay/FrameSpool;->failed:Z

    .line 78
    iput-object p1, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    .line 79
    const-wide/32 v0, 0x1000000

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ache/replay/FrameSpool;->budgetBytes:J

    .line 80
    return-void
.end method

.method private closeReader()V
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    .line 344
    if-eqz v0, :cond_0

    .line 346
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 348
    goto :goto_0

    .line 347
    :catchall_0
    move-exception v0

    .line 349
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    .line 351
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/FrameSpool;->readSegId:I

    .line 352
    return-void
.end method

.method private closeWriter()V
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    .line 332
    if-eqz v0, :cond_0

    .line 334
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    goto :goto_0

    .line 335
    :catchall_0
    move-exception v0

    .line 337
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    .line 339
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/FrameSpool;->activeSegId:I

    .line 340
    return-void
.end method

.method static dirBytes(Ljava/io/File;)J
    .locals 6

    .line 356
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 359
    :cond_0
    nop

    .line 360
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 361
    if-eqz p0, :cond_1

    .line 362
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 363
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v0, v4

    .line 362
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 366
    :cond_1
    return-wide v0

    .line 357
    :cond_2
    :goto_1
    return-wide v0
.end method

.method private dropFirst()V
    .locals 5

    .line 198
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/FrameSpool$Entry;

    .line 199
    if-nez v0, :cond_0

    .line 200
    return-void

    .line 202
    :cond_0
    iget-wide v1, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    iget v3, v0, Lcom/ache/replay/FrameSpool$Entry;->len:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    .line 203
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    iget v0, v0, Lcom/ache/replay/FrameSpool$Entry;->seg:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/FrameSpool$Seg;

    .line 204
    if-eqz v0, :cond_1

    iget v1, v0, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    if-lez v1, :cond_1

    .line 205
    iget v1, v0, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    .line 207
    :cond_1
    iget-wide v0, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 208
    iput-wide v2, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    .line 210
    :cond_2
    return-void
.end method

.method private reclaim()V
    .locals 5

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 215
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 216
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ache/replay/FrameSpool$Seg;

    .line 217
    iget v3, v3, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    if-gtz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v4, p0, Lcom/ache/replay/FrameSpool;->activeSegId:I

    if-eq v3, v4, :cond_0

    .line 218
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_0
    goto :goto_0

    .line 221
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 222
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/FrameSpool$Seg;

    .line 223
    if-nez v2, :cond_2

    .line 224
    goto :goto_1

    .line 226
    :cond_2
    iget v3, p0, Lcom/ache/replay/FrameSpool;->readSegId:I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v3, v1, :cond_3

    .line 227
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeReader()V

    .line 230
    :cond_3
    :try_start_0
    iget-object v1, v2, Lcom/ache/replay/FrameSpool$Seg;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    goto :goto_2

    .line 231
    :catchall_0
    move-exception v1

    .line 233
    :goto_2
    goto :goto_1

    .line 234
    :cond_4
    return-void
.end method

.method private rollSegment()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeWriter()V

    .line 162
    iget v0, p0, Lcom/ache/replay/FrameSpool;->nextSegId:I

    .line 163
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ache/replay/FrameSpool;->nextSegId:I

    .line 164
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "s%05d.bin"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 165
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    .line 166
    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 167
    iput v0, p0, Lcom/ache/replay/FrameSpool;->activeSegId:I

    .line 168
    new-instance v2, Lcom/ache/replay/FrameSpool$Seg;

    invoke-direct {v2, v1}, Lcom/ache/replay/FrameSpool$Seg;-><init>(Ljava/io/File;)V

    .line 169
    iput-wide v3, v2, Lcom/ache/replay/FrameSpool$Seg;->size:J

    .line 170
    const/4 v1, 0x0

    iput v1, v2, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    .line 171
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    return-void
.end method


# virtual methods
.method append([BJZZI)Z
    .locals 15

    .line 133
    move-object v1, p0

    move-object/from16 v0, p1

    iget-boolean v2, v1, Lcom/ache/replay/FrameSpool;->failed:Z

    const/4 v3, 0x1

    if-nez v2, :cond_3

    if-eqz v0, :cond_3

    move/from16 v2, p6

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 136
    :cond_0
    iget-object v2, v1, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 138
    :try_start_0
    iget-object v4, v1, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    if-eqz v4, :cond_1

    iget v4, v1, Lcom/ache/replay/FrameSpool;->activeSegId:I

    if-ltz v4, :cond_1

    iget-object v5, v1, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    .line 139
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, v1, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    iget v5, v1, Lcom/ache/replay/FrameSpool;->activeSegId:I

    .line 140
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/FrameSpool$Seg;

    iget-wide v4, v4, Lcom/ache/replay/FrameSpool$Seg;->size:J

    move/from16 v6, p6

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/32 v6, 0x2000000

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    .line 141
    :cond_1
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->rollSegment()V

    .line 143
    :cond_2
    iget-object v4, v1, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    iget v5, v1, Lcom/ache/replay/FrameSpool;->activeSegId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/FrameSpool$Seg;

    .line 144
    iget-wide v7, v4, Lcom/ache/replay/FrameSpool$Seg;->size:J

    .line 146
    iget-object v5, v1, Lcom/ache/replay/FrameSpool;->activeOut:Ljava/io/RandomAccessFile;

    const/4 v6, 0x0
    move/from16 v9, p6
    invoke-virtual {v5, v0, v6, v9}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 147
    move/from16 v5, p6

    int-to-long v5, v5

    add-long/2addr v5, v7

    iput-wide v5, v4, Lcom/ache/replay/FrameSpool$Seg;->size:J

    .line 148
    iget v5, v4, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    add-int/2addr v5, v3

    iput v5, v4, Lcom/ache/replay/FrameSpool$Seg;->liveRefs:I

    .line 149
    iget-object v4, v1, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    new-instance v14, Lcom/ache/replay/FrameSpool$Entry;

    iget v6, v1, Lcom/ache/replay/FrameSpool;->activeSegId:I

    move/from16 v9, p6

    move-object v5, v14

    move-wide/from16 v10, p2

    move/from16 v12, p4

    move/from16 v13, p5

    invoke-direct/range {v5 .. v13}, Lcom/ache/replay/FrameSpool$Entry;-><init>(IJIJZZ)V

    invoke-virtual {v4, v14}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 150
    iget-wide v4, v1, Lcom/ache/replay/FrameSpool;->totalBytes:J

    move/from16 v0, p6

    int-to-long v6, v0

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/ache/replay/FrameSpool;->totalBytes:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    :try_start_1
    monitor-exit v2

    return v3

    .line 152
    :catchall_0
    move-exception v0

    .line 153
    iput-boolean v3, v1, Lcom/ache/replay/FrameSpool;->failed:Z

    .line 154
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeWriter()V

    .line 155
    monitor-exit v2

    const/4 v0, 0x0

    return v0

    .line 157
    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    .line 134
    :cond_3
    :goto_0
    iget-boolean v0, v1, Lcom/ache/replay/FrameSpool;->failed:Z

    xor-int/2addr v0, v3

    return v0
.end method

.method beginReadLease()V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 311
    :try_start_0
    iget v1, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    .line 312
    monitor-exit v0

    .line 313
    return-void

    .line 312
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method budgetBytes()J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/ache/replay/FrameSpool;->budgetBytes:J

    return-wide v0
.end method

.method bytes()J
    .locals 3

    .line 91
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 92
    :try_start_0
    iget-wide v1, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    monitor-exit v0

    return-wide v1

    .line 93
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method clear()V
    .locals 5

    .line 278
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 285
    :try_start_0
    iget v1, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    if-lez v1, :cond_0

    .line 286
    monitor-exit v0

    return-void

    .line 288
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeWriter()V

    .line 289
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeReader()V

    .line 290
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 291
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 292
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 294
    :try_start_1
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 295
    if-eqz v1, :cond_1

    .line 296
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 297
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 296
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 301
    :cond_1
    goto :goto_1

    .line 300
    :catchall_0
    move-exception v1

    .line 302
    :goto_1
    :try_start_2
    monitor-exit v0

    .line 303
    return-void

    .line 302
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method close()V
    .locals 2

    .line 324
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 325
    :try_start_0
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeWriter()V

    .line 326
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeReader()V

    .line 327
    monitor-exit v0

    .line 328
    return-void

    .line 327
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method endReadLease()V
    .locals 2

    .line 316
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 317
    :try_start_0
    iget v1, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    if-lez v1, :cond_0

    .line 318
    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ache/replay/FrameSpool;->readLeases:I

    .line 320
    :cond_0
    monitor-exit v0

    .line 321
    return-void

    .line 320
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method frameCount()I
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    monitor-exit v0

    return v1

    .line 99
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method isFailed()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lcom/ache/replay/FrameSpool;->failed:Z

    return v0
.end method

.method lastPtsUs()J
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 105
    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/FrameSpool$Entry;

    .line 106
    if-nez v1, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    iget-wide v1, v1, Lcom/ache/replay/FrameSpool$Entry;->ptsUs:J

    :goto_0
    monitor-exit v0

    return-wide v1

    .line 107
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method open()Z
    .locals 6

    .line 113
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 114
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 116
    :cond_0
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 117
    if-eqz v2, :cond_1

    .line 118
    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 119
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 122
    :cond_1
    return v1

    .line 123
    :catchall_0
    move-exception v2

    .line 124
    iput-boolean v1, p0, Lcom/ache/replay/FrameSpool;->failed:Z

    .line 125
    return v0
.end method

.method read(Lcom/ache/replay/FrameSpool$Entry;)[B
    .locals 6

    .line 252
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 253
    return-object v0

    .line 255
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 257
    :try_start_0
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/ache/replay/FrameSpool;->readSegId:I

    iget v3, p1, Lcom/ache/replay/FrameSpool$Entry;->seg:I

    if-eq v2, v3, :cond_3

    .line 258
    :cond_1
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->closeReader()V

    .line 259
    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->segs:Ljava/util/Map;

    iget v3, p1, Lcom/ache/replay/FrameSpool$Entry;->seg:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/FrameSpool$Seg;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    if-nez v2, :cond_2

    .line 261
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    .line 263
    :cond_2
    :try_start_2
    new-instance v3, Ljava/io/RandomAccessFile;

    iget-object v2, v2, Lcom/ache/replay/FrameSpool$Seg;->file:Ljava/io/File;

    const-string v4, "r"

    invoke-direct {v3, v2, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    .line 264
    iget v2, p1, Lcom/ache/replay/FrameSpool$Entry;->seg:I

    iput v2, p0, Lcom/ache/replay/FrameSpool;->readSegId:I

    .line 266
    :cond_3
    iget v2, p1, Lcom/ache/replay/FrameSpool$Entry;->len:I

    new-array v2, v2, [B

    .line 267
    iget-object v3, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    iget-wide v4, p1, Lcom/ache/replay/FrameSpool$Entry;->off:J

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 268
    iget-object p1, p0, Lcom/ache/replay/FrameSpool;->readIn:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, v2}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 269
    :try_start_3
    monitor-exit v1

    return-object v2

    .line 270
    :catchall_0
    move-exception p1

    .line 271
    monitor-exit v1

    return-object v0

    .line 273
    :catchall_1
    move-exception p1

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method setTrimAllowed(Z)V
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_0
    iput-boolean p1, p0, Lcom/ache/replay/FrameSpool;->trimAllowed:Z

    .line 240
    monitor-exit v0

    .line 241
    return-void

    .line 240
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method snapshot()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ache/replay/FrameSpool$Entry;",
            ">;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 247
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method trim(J)V
    .locals 8

    .line 176
    iget-object v0, p0, Lcom/ache/replay/FrameSpool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 177
    :try_start_0
    iget-boolean v1, p0, Lcom/ache/replay/FrameSpool;->trimAllowed:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 180
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/FrameSpool$Entry;

    iget-wide v1, v1, Lcom/ache/replay/FrameSpool$Entry;->ptsUs:J

    .line 181
    const/4 v3, 0x0

    .line 182
    :goto_0
    iget-object v4, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    .line 183
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ache/replay/FrameSpool$Entry;

    iget-wide v6, v4, Lcom/ache/replay/FrameSpool$Entry;->ptsUs:J

    sub-long v6, v1, v6

    cmp-long v4, v6, p1

    if-lez v4, :cond_1

    .line 184
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->dropFirst()V

    .line 185
    move v3, v5

    goto :goto_0

    .line 187
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/ache/replay/FrameSpool;->index:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget-wide p1, p0, Lcom/ache/replay/FrameSpool;->totalBytes:J

    iget-wide v1, p0, Lcom/ache/replay/FrameSpool;->budgetBytes:J

    cmp-long p1, p1, v1

    if-lez p1, :cond_2

    .line 188
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->dropFirst()V

    .line 189
    move v3, v5

    goto :goto_1

    .line 191
    :cond_2
    if-eqz v3, :cond_3

    .line 192
    invoke-direct {p0}, Lcom/ache/replay/FrameSpool;->reclaim()V

    .line 194
    :cond_3
    monitor-exit v0

    .line 195
    return-void

    .line 178
    :cond_4
    :goto_2
    monitor-exit v0

    return-void

    .line 194
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
