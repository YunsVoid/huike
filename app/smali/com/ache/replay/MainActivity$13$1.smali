.class Lcom/ache/replay/MainActivity$13$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity$13;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/MainActivity$13;


# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity$13;)V
    .locals 0

    .line 479
    iput-object p1, p0, Lcom/ache/replay/MainActivity$13$1;->this$1:Lcom/ache/replay/MainActivity$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 482
    iget-object v0, p0, Lcom/ache/replay/MainActivity$13$1;->this$1:Lcom/ache/replay/MainActivity$13;

    iget-object v0, v0, Lcom/ache/replay/MainActivity$13;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {v0}, Lcom/ache/replay/MainActivity;->refreshDynamic()V

    .line 483
    return-void
.end method
