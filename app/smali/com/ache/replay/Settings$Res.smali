.class public Lcom/ache/replay/Settings$Res;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Res"
.end annotation


# instance fields
.field public final longSide:I

.field public final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/ache/replay/Settings$Res;->name:Ljava/lang/String;

    .line 98
    iput p2, p0, Lcom/ache/replay/Settings$Res;->longSide:I

    .line 99
    return-void
.end method


# virtual methods
.method public isNative()Z
    .locals 1

    .line 102
    iget v0, p0, Lcom/ache/replay/Settings$Res;->longSide:I

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
