.class public Lcom/ache/replay/Settings$Tier;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Tier"
.end annotation


# instance fields
.field public final fps:I

.field public final name:Ljava/lang/String;

.field public final resLong:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcom/ache/replay/Settings$Tier;->name:Ljava/lang/String;

    .line 113
    iput p2, p0, Lcom/ache/replay/Settings$Tier;->resLong:I

    .line 114
    iput p3, p0, Lcom/ache/replay/Settings$Tier;->fps:I

    .line 115
    return-void
.end method
