.class Lcom/ache/replay/SplashActivity$1;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SplashActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SplashActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/SplashActivity;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/ache/replay/SplashActivity$1;->this$0:Lcom/ache/replay/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/ache/replay/SplashActivity$1;->this$0:Lcom/ache/replay/SplashActivity;

    invoke-virtual {v0}, Lcom/ache/replay/SplashActivity;->go()V

    .line 73
    return-void
.end method
