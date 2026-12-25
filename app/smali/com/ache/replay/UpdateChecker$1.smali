.class Lcom/ache/replay/UpdateChecker$1;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/UpdateChecker;->start(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$applicationContext:Landroid/content/Context;

.field final synthetic val$zManual:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker$1;->val$applicationContext:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/ache/replay/UpdateChecker$1;->val$zManual:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 94
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$1;->val$applicationContext:Landroid/content/Context;

    iget-boolean v3, p0, Lcom/ache/replay/UpdateChecker$1;->val$zManual:Z

    invoke-static {v1, v2, v3}, Lcom/ache/replay/UpdateChecker;->access$000(Landroid/app/Activity;Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :cond_0
    :goto_0
    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->access$202(Z)Z

    .line 102
    goto :goto_1

    .line 95
    :catchall_0
    move-exception v1

    .line 96
    :try_start_1
    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$1;->val$applicationContext:Landroid/content/Context;

    const-string v3, "\u7248\u672c\u68c0\u67e5\u5931\u8d25"

    invoke-static {v2, v3, v1}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 97
    iget-boolean v2, p0, Lcom/ache/replay/UpdateChecker$1;->val$zManual:Z

    if-eqz v2, :cond_0

    .line 98
    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$1;->val$activity:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u68c0\u67e5\u5931\u8d25\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/ache/replay/UpdateChecker;->access$100(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 103
    :goto_1
    return-void

    .line 101
    :catchall_1
    move-exception v1

    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->access$202(Z)Z

    .line 102
    throw v1
.end method
