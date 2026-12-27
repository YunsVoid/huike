.class Lcom/ache/replay/PlayerActivity$Info;
.super Ljava/lang/Object;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Info"
.end annotation


# instance fields
.field cover:Landroid/graphics/Bitmap;

.field details:Ljava/lang/String;

.field duration:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity$Info;->duration:Ljava/lang/String;

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    return-void
.end method
