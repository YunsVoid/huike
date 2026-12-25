.class public Lcom/ache/replay/Hos4$Spring;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Spring"
.end annotation


# instance fields
.field private final damping:F

.field private final freq:F

.field private final pulse:Z


# direct methods
.method public constructor <init>(FF)V
    .locals 1

    .line 1081
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ache/replay/Hos4$Spring;-><init>(FFZ)V

    .line 1082
    return-void
.end method

.method public constructor <init>(FFZ)V
    .locals 0

    .line 1084
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1085
    iput p1, p0, Lcom/ache/replay/Hos4$Spring;->damping:F

    .line 1086
    iput p2, p0, Lcom/ache/replay/Hos4$Spring;->freq:F

    .line 1087
    iput-boolean p3, p0, Lcom/ache/replay/Hos4$Spring;->pulse:Z

    .line 1088
    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 4

    .line 1092
    iget v0, p0, Lcom/ache/replay/Hos4$Spring;->damping:F

    neg-float v0, v0

    mul-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    .line 1093
    iget-boolean v2, p0, Lcom/ache/replay/Hos4$Spring;->pulse:Z

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/ache/replay/Hos4$Spring;->freq:F

    mul-float/2addr v2, p1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float p1, v0

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/ache/replay/Hos4$Spring;->freq:F

    mul-float/2addr v2, p1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    double-to-float p1, v2

    :goto_0
    return p1
.end method
