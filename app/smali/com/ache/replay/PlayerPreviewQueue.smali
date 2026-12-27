.class final Lcom/ache/replay/PlayerPreviewQueue;
.super Ljava/lang/Object;
.source "PlayerPreviewQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/PlayerPreviewQueue$Request;
    }
.end annotation


# static fields
.field static final INTERVAL:I = 0x78


# instance fields
.field private decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

.field private lastTarget:I

.field private pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

.field private readyAt:J

.field private session:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->lastTarget:I

    return-void
.end method


# virtual methods
.method complete(Lcom/ache/replay/PlayerPreviewQueue$Request;)Z
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    return v1

    .line 46
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    .line 47
    iget p1, p1, Lcom/ache/replay/PlayerPreviewQueue$Request;->session:I

    iget v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->session:I

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method dueAt()J
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->readyAt:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    return-wide v0
.end method

.method offer(I)V
    .locals 2

    .line 26
    iget v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->lastTarget:I

    if-ne p1, v0, :cond_0

    return-void

    .line 27
    :cond_0
    iput p1, p0, Lcom/ache/replay/PlayerPreviewQueue;->lastTarget:I

    .line 28
    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iget v0, v0, Lcom/ache/replay/PlayerPreviewQueue$Request;->session:I

    iget v1, p0, Lcom/ache/replay/PlayerPreviewQueue;->session:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iget v0, v0, Lcom/ache/replay/PlayerPreviewQueue$Request;->time:I

    if-ne v0, p1, :cond_1

    .line 29
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/ache/replay/PlayerPreviewQueue$Request;

    iget v1, p0, Lcom/ache/replay/PlayerPreviewQueue;->session:I

    invoke-direct {v0, v1, p1}, Lcom/ache/replay/PlayerPreviewQueue$Request;-><init>(II)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/ache/replay/PlayerPreviewQueue;->pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

    .line 30
    return-void
.end method

.method reset()V
    .locals 1

    .line 20
    iget v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->session:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->session:I

    .line 21
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->lastTarget:I

    .line 23
    return-void
.end method

.method take(J)Lcom/ache/replay/PlayerPreviewQueue$Request;
    .locals 4

    .line 37
    invoke-virtual {p0}, Lcom/ache/replay/PlayerPreviewQueue;->dueAt()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_1

    iget-wide v2, p0, Lcom/ache/replay/PlayerPreviewQueue;->readyAt:J

    cmp-long v0, p1, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

    iput-object v0, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    .line 39
    iput-object v1, p0, Lcom/ache/replay/PlayerPreviewQueue;->pending:Lcom/ache/replay/PlayerPreviewQueue$Request;

    .line 40
    const-wide/16 v0, 0x78

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/ache/replay/PlayerPreviewQueue;->readyAt:J

    .line 41
    iget-object p1, p0, Lcom/ache/replay/PlayerPreviewQueue;->decoding:Lcom/ache/replay/PlayerPreviewQueue$Request;

    return-object p1

    .line 37
    :cond_1
    :goto_0
    return-object v1
.end method
