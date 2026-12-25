.class final Lcom/ache/replay/FrameSpool$Seg;
.super Ljava/lang/Object;
.source "FrameSpool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/FrameSpool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Seg"
.end annotation


# instance fields
.field final file:Ljava/io/File;

.field liveRefs:I

.field size:J


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/ache/replay/FrameSpool$Seg;->file:Ljava/io/File;

    .line 58
    return-void
.end method
