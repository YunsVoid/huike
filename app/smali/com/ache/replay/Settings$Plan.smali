.class public Lcom/ache/replay/Settings$Plan;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Plan"
.end annotation


# instance fields
.field public final degraded:Z

.field public final fps:I

.field public final label:Ljava/lang/String;

.field public final longSide:I

.field public final resIndex:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 385
    iput-object p1, p0, Lcom/ache/replay/Settings$Plan;->label:Ljava/lang/String;

    .line 386
    iput p2, p0, Lcom/ache/replay/Settings$Plan;->resIndex:I

    .line 387
    iput p3, p0, Lcom/ache/replay/Settings$Plan;->longSide:I

    .line 388
    iput p4, p0, Lcom/ache/replay/Settings$Plan;->fps:I

    .line 389
    iput-boolean p5, p0, Lcom/ache/replay/Settings$Plan;->degraded:Z

    .line 390
    return-void
.end method
