.class public final Lcom/ache/replay/BubbleLifetime;
.super Ljava/lang/Object;
.source "BubbleLifetime.java"


# instance fields
.field private active:Z

.field private closed:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accepted()V
    .locals 1

    .line 6
    iget-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->active:Z

    :cond_0
    return-void
.end method

.method public active()Z
    .locals 1

    .line 5
    iget-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->active:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public close()V
    .locals 1

    .line 8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->active:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->closed:Z

    return-void
.end method

.method public terminal()V
    .locals 1

    .line 7
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/BubbleLifetime;->active:Z

    return-void
.end method
