.class public final synthetic Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/MascotSaveBridge$Ticket;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/MascotSaveBridge$Ticket;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/MascotSaveBridge$Ticket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ache/replay/MascotSaveBridge$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/MascotSaveBridge$Ticket;

    invoke-static {v0}, Lcom/ache/replay/MascotSaveBridge;->lambda$writing$2(Lcom/ache/replay/MascotSaveBridge$Ticket;)V

    return-void
.end method
