.class public final Lcom/ache/replay/MascotSaveBridge;
.super Ljava/lang/Object;
.source "MascotSaveBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/MascotSaveBridge$Ticket;,
        Lcom/ache/replay/MascotSaveBridge$Target;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final SAVES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/ache/replay/MascotSaveBridge$Ticket;",
            ">;"
        }
    .end annotation
.end field

.field private static final VIEWS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ache/replay/FloatBallView;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ache/replay/MascotSaveBridge;->MAIN:Landroid/os/Handler;

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ache/replay/MascotSaveBridge;->VIEWS:Ljava/util/ArrayList;

    .line 13
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/ache/replay/MascotSaveBridge;->SAVES:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized begin(Ljava/lang/Object;)V
    .locals 6

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 24
    :try_start_0
    new-instance v1, Lcom/ache/replay/MascotSaveBridge$Ticket;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/ache/replay/MascotSaveBridge$Ticket;-><init>(Lcom/ache/replay/MascotSaveBridge$1;)V

    .line 25
    sget-object v2, Lcom/ache/replay/MascotSaveBridge;->VIEWS:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 26
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ache/replay/FloatBallView;

    .line 27
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/ache/replay/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v4

    if-ne v4, p0, :cond_0

    iget-object v4, v1, Lcom/ache/replay/MascotSaveBridge$Ticket;->targets:Ljava/util/ArrayList;

    new-instance v5, Lcom/ache/replay/MascotSaveBridge$Target;

    invoke-direct {v5, v3}, Lcom/ache/replay/MascotSaveBridge$Target;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    :cond_0
    goto :goto_0

    .line 29
    :cond_1
    sget-object v2, Lcom/ache/replay/MascotSaveBridge;->SAVES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object p0, Lcom/ache/replay/MascotSaveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/MascotSaveBridge$Ticket;)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit v0

    return-void

    .line 23
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized end(Ljava/lang/Object;)V
    .locals 3

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->SAVES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ache/replay/MascotSaveBridge$Ticket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 45
    :cond_0
    :try_start_1
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/MascotSaveBridge$Ticket;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    monitor-exit v0

    return-void

    .line 43
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic lambda$begin$1(Lcom/ache/replay/MascotSaveBridge$Ticket;)V
    .locals 4

    .line 30
    iget-object p0, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->targets:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/MascotSaveBridge$Target;

    iget-object v1, v0, Lcom/ache/replay/MascotSaveBridge$Target;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/FloatBallView;

    if-eqz v1, :cond_0

    iget-wide v2, v0, Lcom/ache/replay/MascotSaveBridge$Target;->generation:J

    invoke-virtual {v1, v2, v3}, Lcom/ache/replay/FloatBallView;->mascotSaveStarted(J)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic lambda$end$3(Lcom/ache/replay/MascotSaveBridge$Ticket;)V
    .locals 5

    .line 45
    iget-object v0, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->targets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/MascotSaveBridge$Target;

    iget-object v2, v1, Lcom/ache/replay/MascotSaveBridge$Target;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/FloatBallView;

    if-eqz v2, :cond_0

    iget-wide v3, v1, Lcom/ache/replay/MascotSaveBridge$Target;->generation:J

    iget-boolean v1, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->success:Z

    invoke-virtual {v2, v3, v4, v1}, Lcom/ache/replay/FloatBallView;->mascotSaveFinished(JZ)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic lambda$unregister$0(Lcom/ache/replay/FloatBallView;Ljava/lang/ref/WeakReference;)Z
    .locals 1

    .line 22
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$writing$2(Lcom/ache/replay/MascotSaveBridge$Ticket;)V
    .locals 4

    .line 36
    iget-object p0, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->targets:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ache/replay/MascotSaveBridge$Target;

    .line 37
    iget-object v1, v0, Lcom/ache/replay/MascotSaveBridge$Target;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/FloatBallView;

    .line 38
    if-eqz v1, :cond_0

    iget-wide v2, v0, Lcom/ache/replay/MascotSaveBridge$Target;->generation:J

    invoke-virtual {v1, v2, v3}, Lcom/ache/replay/FloatBallView;->mascotWriteStarted(J)V

    .line 39
    :cond_0
    goto :goto_0

    .line 40
    :cond_1
    return-void
.end method

.method public static declared-synchronized register(Lcom/ache/replay/FloatBallView;)V
    .locals 3

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 21
    :try_start_0
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->VIEWS:Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 21
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized success(Ljava/lang/Object;)V
    .locals 2

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->SAVES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ache/replay/MascotSaveBridge$Ticket;

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->success:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    .line 42
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized unregister(Lcom/ache/replay/FloatBallView;)V
    .locals 3

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->VIEWS:Ljava/util/ArrayList;

    new-instance v2, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/FloatBallView;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 22
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized writing(Ljava/lang/Object;)V
    .locals 3

    const-class v0, Lcom/ache/replay/MascotSaveBridge;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->SAVES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ache/replay/MascotSaveBridge$Ticket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 35
    :cond_0
    :try_start_1
    sget-object v1, Lcom/ache/replay/MascotSaveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/MascotSaveBridge$Ticket;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    monitor-exit v0

    return-void

    .line 32
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
