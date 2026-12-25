.class public final Lcom/ache/replay/mascot/XilianAnimator;
.super Ljava/lang/Object;
.source "XilianAnimator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/mascot/XilianAnimator$Save;
    }
.end annotation


# static fields
.field private static final DRAG_ACTIONS:[Ljava/lang/String;

.field private static final IDLE_ACTIONS:[Ljava/lang/String;

.field private static final IDLE_ACTION_INTERVAL_MS:J = 0x3a98L


# instance fields
.field private action:Ljava/lang/String;

.field private animation:Lcom/ache/replay/mascot/LazyAnimation;

.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private dragging:Z

.field private edge:Ljava/lang/String;

.field private frame:I

.field private freeGaze:Ljava/lang/String;

.field private final handler:Landroid/os/Handler;

.field private opening:Z

.field private powerSave:Z

.field private final random:Ljava/util/Random;

.field private releasing:Z

.field private resource:Ljava/lang/String;

.field private resultEnd:Ljava/lang/Runnable;

.field private save:Lcom/ache/replay/mascot/XilianAnimator$Save;

.field private success:Z

.field private touched:Z

.field private view:Landroid/widget/ImageView;


# direct methods
.method public static synthetic $r8$lambda$NS1rDNPTXRbmz9Ce_Tb-Xpeaxw8(Lcom/ache/replay/mascot/XilianAnimator;)V
    .locals 0

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    const-string v0, "curious"

    const-string v1, "yawn"

    const-string v2, "blink"

    const-string v3, "pout"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/mascot/XilianAnimator;->IDLE_ACTIONS:[Ljava/lang/String;

    .line 15
    const-string v0, "lift_pout"

    const-string v1, "struggle"

    const-string v2, "lift_surprise"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/mascot/XilianAnimator;->DRAG_ACTIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->handler:Landroid/os/Handler;

    .line 18
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->random:Ljava/util/Random;

    .line 21
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->cache:Landroid/util/LruCache;

    .line 23
    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->freeGaze:Ljava/lang/String;

    .line 32
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 33
    if-eqz p1, :cond_0

    .line 34
    iput-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    .line 35
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 36
    return-void

    .line 33
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Missing ImageView"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/ache/replay/mascot/XilianAnimator;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/ache/replay/mascot/XilianAnimator;->frame:I

    return p0
.end method

.method static synthetic access$002(Lcom/ache/replay/mascot/XilianAnimator;I)I
    .locals 0

    .line 12
    iput p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->frame:I

    return p1
.end method

.method static synthetic access$100(Lcom/ache/replay/mascot/XilianAnimator;)Lcom/ache/replay/mascot/LazyAnimation;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/mascot/XilianAnimator;)Landroid/widget/ImageView;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ache/replay/mascot/XilianAnimator;)Landroid/os/Handler;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/ache/replay/mascot/XilianAnimator;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private pause()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 137
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    .line 138
    return-void
.end method

.method private pick([Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->random:Ljava/util/Random;

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    aget-object p1, p1, v0

    return-object p1
.end method

.method private play(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->stop()V

    .line 81
    iput-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    .line 82
    const/4 p1, 0x0

    iput p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->frame:I

    .line 83
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->refreshGaze()V

    .line 85
    new-instance p1, Lcom/ache/replay/mascot/XilianAnimator$1;

    invoke-direct {p1, p0, p2}, Lcom/ache/replay/mascot/XilianAnimator$1;-><init>(Lcom/ache/replay/mascot/XilianAnimator;Ljava/lang/Runnable;)V

    .line 96
    invoke-virtual {p1}, Lcom/ache/replay/mascot/XilianAnimator$1;->start()V

    .line 97
    return-void
.end method

.method private playActive()V
    .locals 2

    .line 199
    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->opening:Z

    if-nez v0, :cond_0

    const-string v0, "saving"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 200
    :cond_0
    new-instance v0, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    const-string v1, "save_start"

    invoke-direct {p0, v1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 201
    return-void
.end method

.method private playResult()V
    .locals 2

    .line 216
    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->success:Z

    if-eqz v0, :cond_0

    const-string v0, "success"

    goto :goto_0

    :cond_0
    const-string v0, "failure"

    :goto_0
    new-instance v1, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 223
    return-void
.end method

.method private refreshGaze()V
    .locals 5

    .line 69
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 70
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->resourceName()Ljava/lang/String;

    move-result-object v0

    .line 71
    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->resource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 72
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xl_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 73
    if-eqz v1, :cond_2

    .line 74
    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->resource:Ljava/lang/String;

    .line 75
    new-instance v0, Lcom/ache/replay/mascot/LazyAnimation;

    iget-object v2, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/ache/replay/mascot/XilianAnimator;->cache:Landroid/util/LruCache;

    invoke-direct {v0, v2, v1, v3}, Lcom/ache/replay/mascot/LazyAnimation;-><init>(Landroid/content/res/Resources;ILandroid/util/LruCache;)V

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    .line 76
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    iget v2, p0, Lcom/ache/replay/mascot/XilianAnimator;->frame:I

    invoke-virtual {v1, v2}, Lcom/ache/replay/mascot/LazyAnimation;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 77
    return-void

    .line 73
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing animation: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static requireMain()V
    .locals 2

    .line 39
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 42
    return-void

    .line 40
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "XilianAnimator requires the main thread"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resourceName()Ljava/lang/String;
    .locals 4

    .line 54
    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    const-string v1, "edge_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    const-string v1, "peek_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->freeGaze:Ljava/lang/String;

    .line 56
    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 57
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "right"

    const-string v3, "left"

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "top"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 61
    const-string v0, "up"

    goto :goto_2

    .line 60
    :pswitch_0
    const-string v0, "down"

    goto :goto_2

    .line 59
    :pswitch_1
    move-object v0, v3

    goto :goto_2

    .line 58
    :pswitch_2
    move-object v0, v2

    .line 64
    :cond_2
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    goto :goto_3

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_look_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    return-object v0

    .line 54
    :cond_4
    :goto_4
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x1c155 -> :sswitch_2
        0x32a007 -> :sswitch_1
        0x677c21c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private rest()V
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "idle"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "edge_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 102
    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->powerSave:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->pause()V

    return-void

    .line 103
    :cond_2
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    return-void

    .line 100
    :cond_3
    :goto_1
    return-void
.end method

.method private stop()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 47
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    invoke-virtual {v0}, Lcom/ache/replay/mascot/LazyAnimation;->stop()V

    .line 48
    :cond_0
    iput-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->animation:Lcom/ache/replay/mascot/LazyAnimation;

    .line 49
    iput-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->action:Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    .line 51
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 227
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 228
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->stop()V

    .line 230
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->resultEnd:Ljava/lang/Runnable;

    .line 231
    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->cache:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    .line 232
    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 233
    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    .line 234
    return-void
.end method

.method public dragEnd()V
    .locals 2

    .line 175
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 176
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    .line 178
    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    .line 179
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->RESULT:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->playResult()V

    return-void

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->ACTIVE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->playActive()V

    return-void

    .line 181
    :cond_2
    new-instance v0, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda4;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    const-string v1, "release"

    invoke-direct {p0, v1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 185
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    .line 186
    return-void

    .line 176
    :cond_3
    :goto_0
    return-void
.end method

.method public dragStart()V
    .locals 2

    .line 168
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 169
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 170
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    .line 171
    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator;->DRAG_ACTIONS:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/ache/replay/mascot/XilianAnimator;->pick([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 172
    return-void

    .line 169
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$dragEnd$1$com-ache-replay-mascot-XilianAnimator()V
    .locals 1

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    .line 183
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 184
    return-void
.end method

.method synthetic lambda$playActive$2$com-ache-replay-mascot-XilianAnimator()V
    .locals 2

    .line 200
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->opening:Z

    const-string v0, "saving"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$playResult$3$com-ache-replay-mascot-XilianAnimator()V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->resultEnd:Ljava/lang/Runnable;

    .line 218
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->resultEnd:Ljava/lang/Runnable;

    .line 219
    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    iput-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    .line 220
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 221
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 222
    :cond_0
    return-void
.end method

.method synthetic lambda$rest$0$com-ache-replay-mascot-XilianAnimator()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    if-nez v0, :cond_0

    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator;->IDLE_ACTIONS:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/ache/replay/mascot/XilianAnimator;->pick([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "peek_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 105
    :goto_0
    new-instance v1, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 106
    return-void
.end method

.method public previewAction()V
    .locals 2

    .line 162
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 163
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->powerSave:Z

    if-nez v0, :cond_1

    new-instance v0, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/ache/replay/mascot/XilianAnimator$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/mascot/XilianAnimator;)V

    const-string v1, "curious"

    invoke-direct {p0, v1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 165
    :cond_1
    return-void

    .line 163
    :cond_2
    :goto_0
    return-void
.end method

.method public saveFinished(Z)V
    .locals 1

    .line 203
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->saveFinished(ZLjava/lang/Runnable;)V

    return-void
.end method

.method public saveFinished(ZLjava/lang/Runnable;)V
    .locals 2

    .line 207
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 208
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->ACTIVE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator$Save;->RESULT:Lcom/ache/replay/mascot/XilianAnimator$Save;

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    .line 210
    iput-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->success:Z

    .line 211
    iput-object p2, p0, Lcom/ache/replay/mascot/XilianAnimator;->resultEnd:Ljava/lang/Runnable;

    .line 212
    iget-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->playResult()V

    .line 213
    :cond_1
    return-void

    .line 208
    :cond_2
    :goto_0
    return-void
.end method

.method public saveStarted()V
    .locals 2

    .line 190
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 191
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->ACTIVE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator$Save;->ACTIVE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    .line 193
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->resultEnd:Ljava/lang/Runnable;

    .line 194
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->opening:Z

    .line 195
    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->playActive()V

    .line 196
    :cond_1
    return-void

    .line 191
    :cond_2
    :goto_0
    return-void
.end method

.method public setDock(Ljava/lang/String;)V
    .locals 1

    .line 112
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 113
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    if-eqz p1, :cond_2

    const-string v0, "left"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "right"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "top"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "bottom"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 115
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown side"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 116
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 117
    :cond_3
    iput-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    .line 118
    iget-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v0, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-ne p1, v0, :cond_6

    iget-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->releasing:Z

    if-eqz p1, :cond_4

    goto :goto_2

    .line 119
    :cond_4
    iget-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    if-nez p1, :cond_5

    const-string p1, "idle"

    goto :goto_1

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "edge_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->edge:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->play(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->pause()V

    goto :goto_3

    .line 118
    :cond_6
    :goto_2
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->refreshGaze()V

    .line 120
    :cond_7
    :goto_3
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 121
    return-void
.end method

.method public setPosition(FFFF)V
    .locals 5

    .line 125
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 126
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 129
    float-to-double v0, p3

    float-to-double v2, p1

    sub-double/2addr v0, v2

    float-to-double p3, p4

    float-to-double p1, p2

    sub-double/2addr p3, p1

    .line 130
    const-wide/16 p1, 0x0

    cmpl-double v2, v0, p1

    if-nez v2, :cond_1

    cmpl-double v3, p3, p1

    if-nez v3, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    cmpl-double v0, v0, v3

    if-ltz v0, :cond_3

    .line 131
    if-lez v2, :cond_2

    const-string p1, "right"

    goto :goto_0

    :cond_2
    const-string p1, "left"

    goto :goto_0

    :cond_3
    cmpl-double p1, p3, p1

    if-lez p1, :cond_4

    const-string p1, "down"

    goto :goto_0

    :cond_4
    const-string p1, "up"

    :goto_0
    iput-object p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->freeGaze:Ljava/lang/String;

    .line 132
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->refreshGaze()V

    .line 133
    return-void

    .line 128
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Non-finite screen coordinate"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPowerSave(Z)V
    .locals 1

    .line 141
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 142
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->powerSave:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    iput-boolean p1, p0, Lcom/ache/replay/mascot/XilianAnimator;->powerSave:Z

    .line 144
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 145
    return-void

    .line 142
    :cond_1
    :goto_0
    return-void
.end method

.method public touchDown()V
    .locals 2

    .line 148
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 149
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    .line 151
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->save:Lcom/ache/replay/mascot/XilianAnimator$Save;

    sget-object v1, Lcom/ache/replay/mascot/XilianAnimator$Save;->NONE:Lcom/ache/replay/mascot/XilianAnimator$Save;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->dragging:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->pause()V

    .line 152
    :cond_1
    return-void

    .line 149
    :cond_2
    :goto_0
    return-void
.end method

.method public touchUp()V
    .locals 1

    .line 155
    invoke-static {}, Lcom/ache/replay/mascot/XilianAnimator;->requireMain()V

    .line 156
    iget-object v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/mascot/XilianAnimator;->touched:Z

    .line 158
    invoke-direct {p0}, Lcom/ache/replay/mascot/XilianAnimator;->rest()V

    .line 159
    return-void

    .line 156
    :cond_1
    :goto_0
    return-void
.end method
