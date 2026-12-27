.class final Lcom/ache/replay/PlayerPreviewQueue$Request;
.super Ljava/lang/Object;
.source "PlayerPreviewQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerPreviewQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Request"
.end annotation


# instance fields
.field final session:I

.field final time:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/ache/replay/PlayerPreviewQueue$Request;->session:I

    .line 11
    iput p2, p0, Lcom/ache/replay/PlayerPreviewQueue$Request;->time:I

    .line 12
    return-void
.end method
