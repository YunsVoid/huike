.class final Lcom/ache/replay/MascotSaveBridge$Ticket;
.super Ljava/lang/Object;
.source "MascotSaveBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/MascotSaveBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ticket"
.end annotation


# instance fields
.field success:Z

.field final targets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/MascotSaveBridge$Target;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/MascotSaveBridge$Ticket;->targets:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/ache/replay/MascotSaveBridge$1;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/ache/replay/MascotSaveBridge$Ticket;-><init>()V

    return-void
.end method
