.class Lcom/ache/replay/ReplayService$1;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/ReplayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    .line 106
    iget-object p1, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$000(Lcom/ache/replay/ReplayService;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$100(Lcom/ache/replay/ReplayService;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$200(Lcom/ache/replay/ReplayService;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 110
    iget-object v0, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Lcom/ache/replay/ReplayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 111
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 112
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 113
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 114
    iget v1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 115
    iget-object v2, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v2}, Lcom/ache/replay/ReplayService;->access$300(Lcom/ache/replay/ReplayService;)I

    move-result v2

    if-lez v2, :cond_3

    .line 116
    iget-object v2, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v2}, Lcom/ache/replay/ReplayService;->access$300(Lcom/ache/replay/ReplayService;)I

    move-result v2

    if-ne v0, v2, :cond_1

    iget-object v2, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v2}, Lcom/ache/replay/ReplayService;->access$400(Lcom/ache/replay/ReplayService;)I

    move-result v2

    if-eq v1, v2, :cond_3

    .line 117
    :cond_1
    iget-object v2, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/ache/replay/ReplayService;->access$202(Lcom/ache/replay/ReplayService;Z)Z

    .line 118
    nop

    .line 119
    nop

    .line 120
    nop

    .line 124
    iget-object v2, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v2}, Lcom/ache/replay/ReplayService;->access$500(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object v2

    .line 125
    if-nez v2, :cond_2

    .line 126
    iget-object p1, p0, Lcom/ache/replay/ReplayService$1;->this$0:Lcom/ache/replay/ReplayService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ache/replay/ReplayService;->access$202(Lcom/ache/replay/ReplayService;Z)Z

    .line 127
    return-void

    .line 129
    :cond_2
    new-instance v3, Lcom/ache/replay/ReplayService$1$1;

    invoke-direct {v3, p0, v0, v1, p1}, Lcom/ache/replay/ReplayService$1$1;-><init>(Lcom/ache/replay/ReplayService$1;IILandroid/util/DisplayMetrics;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 176
    :cond_3
    return-void

    .line 107
    :cond_4
    :goto_0
    return-void
.end method

.method public onLowMemory()V
    .locals 0

    .line 180
    return-void
.end method
