.class Lcom/ache/replay/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/MainActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity;)V
    .locals 0

    .line 753
    iput-object p1, p0, Lcom/ache/replay/MainActivity$15;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 756
    iget-object v0, p0, Lcom/ache/replay/MainActivity$15;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {v0}, Lcom/ache/replay/MainActivity;->refreshDynamic()V

    .line 757
    return-void
.end method
