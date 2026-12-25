.class final Lcom/ache/replay/FrameSpool$Entry;
.super Ljava/lang/Object;
.source "FrameSpool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/FrameSpool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final codecConfig:Z

.field final keyFrame:Z

.field final len:I

.field final off:J

.field final ptsUs:J

.field final seg:I


# direct methods
.method constructor <init>(IJIJZZ)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/ache/replay/FrameSpool$Entry;->seg:I

    .line 43
    iput-wide p2, p0, Lcom/ache/replay/FrameSpool$Entry;->off:J

    .line 44
    iput p4, p0, Lcom/ache/replay/FrameSpool$Entry;->len:I

    .line 45
    iput-wide p5, p0, Lcom/ache/replay/FrameSpool$Entry;->ptsUs:J

    .line 46
    iput-boolean p7, p0, Lcom/ache/replay/FrameSpool$Entry;->keyFrame:Z

    .line 47
    iput-boolean p8, p0, Lcom/ache/replay/FrameSpool$Entry;->codecConfig:Z

    .line 48
    return-void
.end method
