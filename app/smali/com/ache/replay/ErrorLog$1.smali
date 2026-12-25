.class Lcom/ache/replay/ErrorLog$1;
.super Ljava/lang/Object;
.source "ErrorLog.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ErrorLog;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context2:Landroid/content/Context;

.field final synthetic val$uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/ache/replay/ErrorLog$1;->val$context2:Landroid/content/Context;

    iput-object p2, p0, Lcom/ache/replay/ErrorLog$1;->val$uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 7

    .line 62
    iget-object v0, p0, Lcom/ache/replay/ErrorLog$1;->val$context2:Landroid/content/Context;

    const-string v1, "\u5d29\u6e83"

    invoke-static {v0, v1, p2}, Lcom/ache/replay/ErrorLog;->record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    invoke-static {}, Lcom/ache/replay/ErrorLog;->access$000()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/ache/replay/ErrorLog;->access$000()J

    move-result-wide v4

    sub-long/2addr v0, v4

    goto :goto_0

    :cond_0
    move-wide v0, v2

    .line 64
    :goto_0
    iget-object v4, p0, Lcom/ache/replay/ErrorLog$1;->val$context2:Landroid/content/Context;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u25c0 \u4f1a\u8bdd "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/ache/replay/ErrorLog;->access$100()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u5f02\u5e38\u7ec8\u6b62 \u00b7 \u5d29\u6e83\u524d\u5df2\u8fd0\u884c "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 65
    invoke-static {v0, v1}, Lcom/ache/replay/ErrorLog;->duration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-static {v4, v0}, Lcom/ache/replay/ErrorLog;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 66
    invoke-static {v2, v3}, Lcom/ache/replay/ErrorLog;->access$002(J)J

    .line 67
    iget-object v0, p0, Lcom/ache/replay/ErrorLog$1;->val$uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 70
    :cond_1
    return-void
.end method
