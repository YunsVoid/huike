.class final Lcom/ache/replay/MascotSaveBridge$Target;
.super Ljava/lang/Object;
.source "MascotSaveBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/MascotSaveBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field final generation:J

.field final view:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ache/replay/FloatBallView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/ache/replay/FloatBallView;)V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ache/replay/MascotSaveBridge$Target;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Lcom/ache/replay/FloatBallView;->mascotGeneration()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ache/replay/MascotSaveBridge$Target;->generation:J

    return-void
.end method
