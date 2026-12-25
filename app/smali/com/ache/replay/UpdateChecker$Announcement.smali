.class final Lcom/ache/replay/UpdateChecker$Announcement;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$Announcement;->activity:Landroid/app/Activity;
    return-void
.end method

.method public run()V
    .locals 3
    :try_start
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker$Announcement;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    const/4 v2, 0x1
    invoke-static {v0, v1, v2}, Lcom/ache/replay/UpdateChecker;->runAnnouncement(Landroid/app/Activity;Landroid/content/Context;Z)V
    :try_end
    .catchall {:try_start .. :try_end} :failed
    :done
    const/4 v0, 0x0
    sput-boolean v0, Lcom/ache/replay/UpdateChecker;->sManualAnnouncementRunning:Z
    return-void
    :failed
    move-exception v0
    goto :done
.end method

.method static fetch(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker$Announcement;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "enabled"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    return-object v0
.end method

.method static fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11
    const/4 v0, 0x0
    const/4 v1, 0x0
    :try_start
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v3, "?"
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :raw_query
    const-string v3, "&_fresh="
    goto :query
    :raw_query
    const-string v3, "?_fresh="
    :query
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/net/URL;
    invoke-direct {v3, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v2
    check-cast v2, Ljava/net/HttpURLConnection;
    move-object v0, v2
    const/16 v2, 0x1388
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
    const-string v2, "Cache-Control"
    const-string v3, "no-cache, no-store, max-age=0"
    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v2, "Pragma"
    const-string v3, "no-cache"
    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v2, "User-Agent"
    const-string v3, "ReplayPro-Announcement"
    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v2, "Accept"
    const-string v3, "application/vnd.github+json"
    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v2
    const/16 v3, 0xc8
    if-ne v2, v3, :invalid
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v3, 0x1000
    new-array v3, v3, [B
    const/4 v4, 0x0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v5
    const-wide/16 v9, 0x2710
    add-long/2addr v5, v9
    :read
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v7
    const/4 v8, -0x1
    if-eq v7, v8, :read_done
    add-int/2addr v4, v7
    const/high16 v8, 0x100000
    if-gt v4, v8, :invalid
    const/4 v8, 0x0
    invoke-virtual {v2, v3, v8, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v7
    cmp-long v7, v7, v5
    if-gtz v7, :invalid
    goto :read
    :read_done
    const-string v3, "UTF-8"
    invoke-virtual {v2, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v2, "https://api.github.com/"
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :validate
    const-string v2, "encoding"
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v5, "base64"
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :invalid
    const-string v2, "content"
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/4 v5, 0x0
    invoke-static {v2, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    new-instance v5, Ljava/lang/String;
    invoke-direct {v5, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :validate
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    const/4 v1, 0x0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end
    .catchall {:try_start .. :try_end} :failed
    return-object v4
    :invalid
    :invalid_start
    new-instance v2, Ljava/io/IOException;
    const-string v3, "Invalid JSON response"
    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v2
    :invalid_end
    .catchall {:invalid_start .. :invalid_end} :failed
    :failed
    move-exception v2
    if-eqz v1, :disconnect
    :close_start
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :close_end
    .catchall {:close_start .. :close_end} :close_failed
    goto :disconnect
    :close_failed
    move-exception v3
    :disconnect
    if-eqz v0, :rethrow
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :rethrow
    throw v2
.end method
