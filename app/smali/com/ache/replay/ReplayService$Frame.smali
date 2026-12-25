.class Lcom/ache/replay/ReplayService$Frame;
.super Ljava/lang/Object;
.source "ReplayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/ReplayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Frame"
.end annotation


# instance fields
.field final codecConfig:Z

.field final data:[B

.field final keyFrame:Z

.field final ptsUs:J


# direct methods
.method constructor <init>([BJZZ)V
    .locals 0

    .line 281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 282
    iput-object p1, p0, Lcom/ache/replay/ReplayService$Frame;->data:[B

    .line 283
    iput-wide p2, p0, Lcom/ache/replay/ReplayService$Frame;->ptsUs:J

    .line 284
    iput-boolean p4, p0, Lcom/ache/replay/ReplayService$Frame;->keyFrame:Z

    .line 285
    iput-boolean p5, p0, Lcom/ache/replay/ReplayService$Frame;->codecConfig:Z

    .line 286
    return-void
.end method
