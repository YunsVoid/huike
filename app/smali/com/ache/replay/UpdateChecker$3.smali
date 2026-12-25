.class Lcom/ache/replay/UpdateChecker$3;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/UpdateChecker;->doCheck(Landroid/app/Activity;Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field manual:Z
.field private static dialogRef:Ljava/lang/ref/WeakReference;
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$strOptString:Ljava/lang/String;

.field final synthetic val$strOptString2:Ljava/lang/String;

.field final synthetic val$strOptString3:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString:Ljava/lang/String;

    iput-object p3, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString3:Ljava/lang/String;

    iput-object p4, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString2:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 175
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    return-void

    .line 179
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$3;->val$activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z
    move-result v1
    if-nez v1, :goto_2
    sget-object v1, Lcom/ache/replay/UpdateChecker$3;->dialogRef:Ljava/lang/ref/WeakReference;
    if-eqz v1, :check_interval
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/AlertDialog;
    if-eqz v1, :check_interval
    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z
    move-result v1
    if-nez v1, :goto_2
    :check_interval
    const-string v1, "replay_update"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v4
    iget-boolean v1, p0, Lcom/ache/replay/UpdateChecker$3;->manual:Z
    if-nez v1, :show_update
    const-string v1, "update_last_shown"
    const-wide/16 v2, 0x0
    invoke-interface {v4, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    sub-long/2addr v6, v2
    const-wide/16 v2, 0x0
    cmp-long v1, v6, v2
    if-ltz v1, :show_update
    const-wide/32 v2, 0x5265c00
    cmp-long v1, v6, v2
    if-ltz v1, :goto_2
    :show_update
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$3;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "新版本介绍 · "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 181
    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString3:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 182
    :cond_1
    iget-object v1, p0, Lcom/ache/replay/UpdateChecker$3;->val$strOptString3:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, "下载新版本"

    .line 181
    :goto_1
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "下载站点1"

    new-instance v2, Lcom/ache/replay/UpdateChecker$3$1;

    invoke-direct {v2, p0}, Lcom/ache/replay/UpdateChecker$3$1;-><init>(Lcom/ache/replay/UpdateChecker$3;)V

    .line 183
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "下载站点2"
    new-instance v2, Lcom/ache/replay/UpdateChecker$3$1;
    invoke-direct {v2, p0}, Lcom/ache/replay/UpdateChecker$3$1;-><init>(Lcom/ache/replay/UpdateChecker$3;)V
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v1, "稍后"

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Landroid/content/DialogInterface$OnClickListener;

    .line 193
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 194
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 179
    invoke-static {v0}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v1, Lcom/ache/replay/UpdateChecker$3;->dialogRef:Ljava/lang/ref/WeakReference;
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    const-string v1, "update_last_shown"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-interface {v4, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    goto :goto_2

    .line 195
    :catchall_0
    move-exception v0

    .line 197
    :goto_2
    return-void
.end method
