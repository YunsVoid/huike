.class public final Lcom/ache/replay/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

.field private static final K_LAST:Ljava/lang/String; = "last_check"
.field private static final K_ANN_LAST:Ljava/lang/String; = "ann_last_v2"
.field private static final MIN_INTERVAL_MS:J = 0x5265c00L
.field private static final MIN_ANN_INTERVAL_MS:J = 0x5265c00L
.field private static final SP:Ljava/lang/String; = "replay_update"
.field public static final UPDATE_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/YunsVoid/huike/main/version.json"
.field private static final ANNOUNCEMENT_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/YunsVoid/huike/main/announcement.json"
.field static volatile sManualAnnouncementRunning:Z
.field private static volatile sRunning:Z

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/content/Context;Z)V
    .locals 0
    invoke-static {p0, p1, p2}, Lcom/ache/replay/UpdateChecker;->doCheck(Landroid/app/Activity;Landroid/content/Context;Z)V
    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    invoke-static {p0, p1}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$202(Z)Z
    .locals 0
    sput-boolean p0, Lcom/ache/replay/UpdateChecker;->sRunning:Z
    return p0
.end method

.method private static checkAnnouncement(Landroid/app/Activity;Landroid/content/Context;)V
    .locals 1
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/ache/replay/UpdateChecker;->runAnnouncement(Landroid/app/Activity;Landroid/content/Context;Z)V
    return-void
.end method

.method static runAnnouncement(Landroid/app/Activity;Landroid/content/Context;Z)V
    .locals 2
    :try_start_0
    sget-object v0, Lcom/ache/replay/UpdateChecker;->ANNOUNCEMENT_URL:Ljava/lang/String;
    invoke-static {p0, p1, v0, p2}, Lcom/ache/replay/UpdateChecker;->checkAnnouncementFromUrl(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :fallback
    return-void
    :fallback
    move-exception v0
    :try_start_1
    const-string v1, "https://api.github.com/repos/YunsVoid/huike/contents/announcement.json?ref=main"
    invoke-static {p0, p1, v1, p2}, Lcom/ache/replay/UpdateChecker;->checkAnnouncementFromUrl(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :failed
    return-void
    :failed
    move-exception v0
    if-eqz p2, :done
    const-string v0, "\u516c\u544a\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"
    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :done
    return-void
.end method

.method private static checkAnnouncementFromUrl(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 8
    if-nez p3, :fetch
    const-string v0, "replay_update"
    const/4 v1, 0x0
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "ann_last_v2"
    const-wide/16 v2, 0x0
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    sub-long/2addr v4, v2
    sget-wide v6, Lcom/ache/replay/UpdateChecker;->MIN_ANN_INTERVAL_MS:J
    cmp-long v0, v4, v6
    if-ltz v0, :done
    :fetch
    invoke-static {p2}, Lcom/ache/replay/UpdateChecker$Announcement;->fetch(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "enabled"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :empty
    const-string v1, "title"
    const-string v2, "\u516c\u544a"
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "content"
    const-string v3, ""
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :empty
    new-instance v3, Lcom/ache/replay/UpdateChecker$4;
    invoke-direct {v3, p0, v1, v2}, Lcom/ache/replay/UpdateChecker$4;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {p0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :empty
    if-eqz p3, :done
    const-string v0, "\u6682\u65e0\u516c\u544a"
    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :done
    return-void
.end method

.method public static showAnnouncement(Landroid/app/Activity;)V
    .locals 3
    if-eqz p0, :return
    sget-boolean v0, Lcom/ache/replay/UpdateChecker;->sManualAnnouncementRunning:Z
    if-nez v0, :return
    const/4 v0, 0x1
    sput-boolean v0, Lcom/ache/replay/UpdateChecker;->sManualAnnouncementRunning:Z
    new-instance v0, Lcom/ache/replay/UpdateChecker$Announcement;
    invoke-direct {v0, p0}, Lcom/ache/replay/UpdateChecker$Announcement;-><init>(Landroid/app/Activity;)V
    new-instance v1, Ljava/lang/Thread;
    const-string v2, "announcement-manual"
    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :return
    return-void
.end method

.method public static checkNow(Landroid/app/Activity;)V
    .locals 1
    if-eqz p0, :done
    sget-boolean v0, Lcom/ache/replay/UpdateChecker;->sRunning:Z
    if-eqz v0, :start
    const-string v0, "正在检查更新…"
    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
    :start
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->start(Landroid/app/Activity;Z)V
    :done
    return-void
.end method

.method public static checkOnLaunch(Landroid/app/Activity;)V
    .locals 10
    if-eqz p0, :done
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z
    move-result v0
    if-nez v0, :done
    sget-boolean v0, Lcom/ache/replay/UpdateChecker;->sRunning:Z
    if-nez v0, :done
    const-string v0, "replay_update"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    const-string v3, "ann_last_v2"
    const-wide/16 v4, 0x0
    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v3
    sub-long v6, v8, v3
    sget-wide v3, Lcom/ache/replay/UpdateChecker;->MIN_ANN_INTERVAL_MS:J
    cmp-long v5, v6, v3
    if-gez v5, :start
    const-string v3, "last_check"
    const-wide/16 v4, 0x0
    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v3
    sub-long v6, v8, v3
    sget-wide v3, Lcom/ache/replay/UpdateChecker;->MIN_INTERVAL_MS:J
    cmp-long v5, v6, v3
    if-ltz v5, :done
    :start
    invoke-static {p0, v1}, Lcom/ache/replay/UpdateChecker;->start(Landroid/app/Activity;Z)V
    :done
    return-void
.end method

# Validate the entire version before comparing any components. Limit remote input size.
.method private static versionParts(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2
    if-eqz p0, :invalid
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x100
    if-gt v0, v1, :invalid
    const-string v0, "[vV]?[0-9]+(\\.[0-9]+)*"
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :invalid
    const-string v0, "^[vV]"
    const-string v1, ""
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "\\."
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    return-object v0
    :invalid
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Invalid versionName"
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

# Arbitrary precision avoids overflow; omitted trailing components are zero.
.method private static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .locals 8
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->versionParts(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    invoke-static {p1}, Lcom/ache/replay/UpdateChecker;->versionParts(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v0
    array-length v3, v1
    const/4 v4, 0x0
    :loop
    if-lt v4, v2, :component
    if-ge v4, v3, :equal
    :component
    sget-object v5, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;
    sget-object v6, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;
    if-ge v4, v2, :right
    aget-object v7, v0, v4
    new-instance v5, Ljava/math/BigInteger;
    invoke-direct {v5, v7}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V
    :right
    if-ge v4, v3, :compare
    aget-object v7, v1, v4
    new-instance v6, Ljava/math/BigInteger;
    invoke-direct {v6, v7}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V
    :compare
    invoke-virtual {v5, v6}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I
    move-result v7
    if-nez v7, :result
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :equal
    const/4 v7, 0x0
    :result
    return v7
.end method

# Require string fields, a valid version, and a browser download URL before accepting data.
.method private static fetchVersionFromUrl(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker$Announcement;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "versionName"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1}, Lcom/ache/replay/UpdateChecker;->versionParts(Ljava/lang/String;)[Ljava/lang/String;
    const-string v1, "note"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const-string v1, "url"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    new-instance v2, Ljava/net/URI;
    invoke-direct {v2, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/URI;->getScheme()Ljava/lang/String;
    move-result-object v1
    const-string v3, "https"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :host
    const-string v3, "http"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :invalid
    :host
    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :invalid
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :invalid
    return-object v0
    :invalid
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Invalid update URL"
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static fetchVersion()Lorg/json/JSONObject;
    .locals 1
    :try_start
    sget-object v0, Lcom/ache/replay/UpdateChecker;->UPDATE_URL:Ljava/lang/String;
    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->fetchVersionFromUrl(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fallback
    return-object v0
    :fallback
    move-exception v0
    const-string v0, "https://api.github.com/repos/YunsVoid/huike/contents/version.json?ref=main"
    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->fetchVersionFromUrl(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    return-object v0
.end method

.method private static doCheck(Landroid/app/Activity;Landroid/content/Context;Z)V
    .locals 9
    invoke-static {p0, p1}, Lcom/ache/replay/UpdateChecker;->checkAnnouncement(Landroid/app/Activity;Landroid/content/Context;)V
    invoke-static {}, Lcom/ache/replay/UpdateChecker;->fetchVersion()Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "versionName"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "url"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "note"
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {p1}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v1, v4}, Lcom/ache/replay/UpdateChecker;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    const-string v0, "replay_update"
    const/4 v6, 0x0
    invoke-virtual {p1, v0, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v6, "last_check"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v7
    invoke-interface {v0, v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    if-gtz v5, :update
    if-eqz p2, :done
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "\u5df2\u662f\u6700\u65b0\u7248 \u00b7 "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
    :update
    new-instance v0, Lcom/ache/replay/UpdateChecker$3;
    invoke-direct {v0, p0, v1, v3, v2}, Lcom/ache/replay/UpdateChecker$3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    iput-boolean p2, v0, Lcom/ache/replay/UpdateChecker$3;->manual:Z
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :done
    return-void
.end method

.method public static enabled()Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method

.method private static start(Landroid/app/Activity;Z)V
    .locals 3
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0x1
    sput-boolean v1, Lcom/ache/replay/UpdateChecker;->sRunning:Z
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lcom/ache/replay/UpdateChecker$1;
    invoke-direct {v2, p0, v0, p1}, Lcom/ache/replay/UpdateChecker$1;-><init>(Landroid/app/Activity;Landroid/content/Context;Z)V
    const-string p0, "update-check"
    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1
    :try_start
    new-instance v0, Lcom/ache/replay/UpdateChecker$2;
    invoke-direct {v0, p0, p1}, Lcom/ache/replay/UpdateChecker$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end
    .catchall {:try_start .. :try_end} :failed
    return-void
    :failed
    move-exception v0
    return-void
.end method
