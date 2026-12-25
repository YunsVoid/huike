.class public final synthetic Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/FloatBallView;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda3;->f$0:Lcom/ache/replay/FloatBallView;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda3;->f$0:Lcom/ache/replay/FloatBallView;

    check-cast p1, Ljava/lang/ref/WeakReference;

    invoke-static {v0, p1}, Lcom/ache/replay/MascotSaveBridge;->lambda$unregister$0(Lcom/ache/replay/FloatBallView;Ljava/lang/ref/WeakReference;)Z

    move-result p1

    return p1
.end method
