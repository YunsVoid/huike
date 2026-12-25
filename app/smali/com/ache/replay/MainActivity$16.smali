.class Lcom/ache/replay/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field final synthetic this$0:Lcom/ache/replay/MainActivity;

# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ache/replay/MainActivity$16;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/ache/replay/MainActivity$16;->this$0:Lcom/ache/replay/MainActivity;

    const/4 v1, 0x1
    iput-boolean v1, v0, Lcom/ache/replay/MainActivity;->mAnnouncementResumeReady:Z

    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->checkOnLaunch(Landroid/app/Activity;)V

    return-void
.end method
