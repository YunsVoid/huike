.class public final Lcom/ache/replay/ErrorLog;
.super Ljava/lang/Object;
.source "ErrorLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/ErrorLog$Session;
    }
.end annotation


# static fields
.field private static final FILE:Ljava/lang/String; = "error_log.txt"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_BYTES:J = 0x40000L

.field private static final SEP_BOLD:Ljava/lang/String; = "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

.field private static volatile sHeaderWritten:Z

.field private static volatile sHooked:Z

.field private static volatile sSessionLabel:Ljava/lang/String;

.field private static volatile sSessionStart:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ache/replay/ErrorLog;->LOCK:Ljava/lang/Object;

    .line 35
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ache/replay/ErrorLog;->sHooked:Z

    .line 37
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    .line 39
    const-string v1, ""

    sput-object v1, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    .line 41
    sput-boolean v0, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method static synthetic access$000()J
    .locals 2

    .line 28
    sget-wide v0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    return-wide v0
.end method

.method static synthetic access$002(J)J
    .locals 0

    .line 28
    sput-wide p0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    return-wide p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 28
    sget-object v0, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->writeRaw(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static appVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 481
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 482
    :catchall_0
    move-exception p0

    .line 483
    const-string p0, "?"

    return-object p0
.end method

.method public static appVersionCode(Landroid/content/Context;)I
    .locals 2

    .line 489
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 490
    :catchall_0
    move-exception p0

    .line 491
    return v0
.end method

.method private static append(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 7

    .line 245
    sget-object v0, Lcom/ache/replay/ErrorLog;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    nop

    .line 248
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 250
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x40000

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 251
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 253
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 254
    :goto_0
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 255
    if-eqz v3, :cond_2

    .line 256
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "回刻 · 错误日志\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/ache/replay/ErrorLog;->summary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u7248\u672c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 257
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 256
    invoke-virtual {v5, p0}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_1

    .line 268
    :catchall_0
    move-exception p0

    move-object v1, v5

    goto :goto_3

    .line 260
    :cond_2
    :goto_1
    if-eqz p2, :cond_3

    .line 261
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string p2, "MM-dd HH:mm:ss"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, p2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p2, Ljava/util/Date;

    invoke-direct {p2}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, p2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    .line 262
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "] "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 263
    goto :goto_2

    .line 264
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 266
    :goto_2
    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 267
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 270
    nop

    .line 272
    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    goto :goto_4

    .line 268
    :catchall_1
    move-exception p0

    .line 270
    :goto_3
    if-eqz v1, :cond_4

    .line 272
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 274
    :goto_4
    goto :goto_5

    .line 273
    :catchall_2
    move-exception p0

    goto :goto_4

    .line 277
    :cond_4
    :goto_5
    :try_start_3
    monitor-exit v0

    .line 278
    return-void

    .line 277
    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p0
.end method

.method public static beginIfNeeded(Landroid/content/Context;)V
    .locals 4

    .line 82
    if-eqz p0, :cond_1

    sget-wide v0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 86
    sput-wide v0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    .line 87
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    .line 91
    const/4 p0, 0x0

    sput-boolean p0, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    .line 92
    return-void

    .line 83
    :cond_1
    :goto_0
    return-void
.end method

.method public static clear(Landroid/content/Context;)V
    .locals 1

    .line 496
    sget-object v0, Lcom/ache/replay/ErrorLog;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 498
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 500
    goto :goto_0

    .line 499
    :catchall_0
    move-exception p0

    .line 501
    :goto_0
    :try_start_1
    monitor-exit v0

    .line 502
    return-void

    .line 501
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method

.method static duration(J)Ljava/lang/String;
    .locals 8

    .line 154
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 155
    const-wide/16 v2, 0xe10

    div-long v4, p0, v2

    .line 156
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 157
    rem-long/2addr p0, v6

    .line 158
    cmp-long v6, v4, v0

    if-lez v6, :cond_0

    .line 159
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u5c0f\u65f6 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u5206"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 161
    :cond_0
    cmp-long v0, v2, v0

    const-string v1, " \u79d2"

    if-lez v0, :cond_1

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5206 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 164
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static endSession(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 138
    if-eqz p0, :cond_2

    sget-wide v0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    sub-long/2addr v0, v4

    .line 143
    sget-boolean v4, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    if-nez v4, :cond_1

    .line 144
    sput-wide v2, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    .line 145
    return-void

    .line 148
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u25c0 \u4f1a\u8bdd "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u7ed3\u675f\uff08"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "\uff09\u00b7 \u8fd0\u884c "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0, v1}, Lcom/ache/replay/ErrorLog;->duration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->writeRaw(Landroid/content/Context;Ljava/lang/String;)V

    .line 149
    sput-wide v2, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    .line 150
    return-void

    .line 139
    :cond_2
    :goto_0
    return-void
.end method

.method private static endsWithSeparator(Landroid/content/Context;)Z
    .locals 13

    .line 96
    nop

    .line 98
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 99
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    goto :goto_4

    .line 102
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v6, 0xc8

    sub-long/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 103
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 104
    move-wide v9, v4

    .line 105
    :goto_0
    cmp-long v1, v9, v2

    if-gez v1, :cond_2

    .line 106
    sub-long v11, v2, v9

    :try_start_1
    invoke-virtual {v8, v11, v12}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v11

    .line 107
    cmp-long v1, v11, v4

    if-gtz v1, :cond_1

    .line 108
    goto :goto_1

    .line 110
    :cond_1
    add-long/2addr v9, v11

    .line 111
    goto :goto_0

    .line 112
    :cond_2
    :goto_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p0, v1

    new-array p0, p0, [B

    .line 113
    invoke-virtual {v8, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 114
    if-gtz v1, :cond_3

    .line 115
    nop

    .line 123
    nop

    .line 125
    :try_start_2
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 127
    goto :goto_2

    .line 126
    :catchall_0
    move-exception p0

    .line 115
    :goto_2
    return v0

    .line 118
    :cond_3
    :try_start_3
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v0, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 119
    const-string v1, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 123
    nop

    .line 125
    :try_start_4
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 127
    goto :goto_3

    .line 126
    :catchall_1
    move-exception v0

    .line 119
    :goto_3
    return p0

    .line 120
    :catchall_2
    move-exception p0

    move-object v1, v8

    goto :goto_5

    .line 100
    :cond_4
    :goto_4
    nop

    .line 123
    nop

    .line 100
    return v0

    .line 120
    :catchall_3
    move-exception p0

    .line 121
    :goto_5
    nop

    .line 123
    if-eqz v1, :cond_5

    .line 125
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 127
    goto :goto_6

    .line 126
    :catchall_4
    move-exception p0

    .line 121
    :cond_5
    :goto_6
    return v0
.end method

.method private static ensureHeader(Landroid/content/Context;)V
    .locals 4

    .line 219
    sget-wide v0, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    sget-boolean v0, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\n\u25b6 \u4f1a\u8bdd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5f00\u59cb\n  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 225
    invoke-static {}, Lcom/ache/replay/ErrorLog;->summary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n  \u7248\u672c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 226
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersionCode(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->endsWithSeparator(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 231
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 233
    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, v1, v0}, Lcom/ache/replay/ErrorLog;->append(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 234
    return-void

    .line 220
    :cond_2
    :goto_0
    return-void
.end method

.method public static file(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 168
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "error_log.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 2

    .line 48
    sget-boolean v0, Lcom/ache/replay/ErrorLog;->sHooked:Z

    if-eqz v0, :cond_0

    .line 49
    return-void

    .line 51
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/ache/replay/ErrorLog;->sHooked:Z

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 54
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->pruneExpired(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->beginIfNeeded(Landroid/content/Context;)V

    .line 57
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 59
    :try_start_0
    new-instance v1, Lcom/ache/replay/ErrorLog$1;

    invoke-direct {v1, p0, v0}, Lcom/ache/replay/ErrorLog$1;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    goto :goto_0

    .line 72
    :catchall_0
    move-exception p0

    .line 74
    :goto_0
    return-void
.end method

.method public static note(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 189
    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->write(Landroid/content/Context;Ljava/lang/String;)V

    .line 190
    return-void
.end method

.method public static parseSessions(Landroid/content/Context;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/ache/replay/ErrorLog$Session;",
            ">;"
        }
    .end annotation

    .line 403
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 404
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->read(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 405
    if-nez p0, :cond_0

    .line 406
    return-object v0

    .line 408
    :cond_0
    nop

    .line 409
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    move-object v6, v4

    :goto_0
    if-ge v5, v2, :cond_e

    aget-object v7, p0, v5

    .line 410
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 411
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_d

    const-string v9, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_d

    const-string v9, "\u2550\u2550\u2550\u2550"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 412
    goto/16 :goto_2

    .line 414
    :cond_1
    const-string v9, "\u25b6 \u4f1a\u8bdd "

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 415
    new-instance v6, Lcom/ache/replay/ErrorLog$Session;

    invoke-direct {v6}, Lcom/ache/replay/ErrorLog$Session;-><init>()V

    .line 416
    const/4 v7, 0x5

    invoke-virtual {v8, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 417
    const-string v8, " \u5f00\u59cb"

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 418
    if-lez v8, :cond_2

    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    :cond_2
    iput-object v7, v6, Lcom/ache/replay/ErrorLog$Session;->label:Ljava/lang/String;

    .line 419
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    goto/16 :goto_2

    .line 422
    :cond_3
    const-string v9, "\u25c0 \u4f1a\u8bdd "

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    const-string v10, "\uff09"

    const/4 v11, 0x1

    if-eqz v9, :cond_7

    .line 423
    if-eqz v6, :cond_6

    .line 424
    const-string v7, "\u5f02\u5e38\u7ec8\u6b62"

    invoke-virtual {v8, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 425
    const-string v9, "\u7ed3\u675f\uff08"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 426
    if-ltz v7, :cond_4

    .line 427
    invoke-virtual {v8, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    goto :goto_1

    .line 428
    :cond_4
    if-ltz v9, :cond_6

    .line 429
    invoke-virtual {v8, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 430
    if-le v7, v9, :cond_6

    .line 431
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v8, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 432
    const-string v8, "\u00b7"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 433
    invoke-virtual {v7, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 435
    :cond_5
    iput-object v7, v6, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    .line 439
    :cond_6
    :goto_1
    nop

    .line 440
    move-object v6, v4

    goto/16 :goto_2

    .line 443
    :cond_7
    const-string v9, "\uff08\u4f1a\u8bdd "

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 444
    const-string v7, "\uff08"

    const-string v9, ""

    invoke-virtual {v8, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v10, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 445
    if-eqz v6, :cond_8

    .line 446
    iput-object v7, v6, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    goto/16 :goto_2

    .line 447
    :cond_8
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    .line 448
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v11

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ache/replay/ErrorLog$Session;

    iput-object v7, v8, Lcom/ache/replay/ErrorLog$Session;->status:Ljava/lang/String;

    goto/16 :goto_2

    .line 452
    :cond_9
    if-eqz v6, :cond_d

    .line 453
    const-string v9, "["

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 454
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 455
    :cond_a
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_b

    iget-object v9, v6, Lcom/ache/replay/ErrorLog$Session;->env:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 456
    iput-object v8, v6, Lcom/ache/replay/ErrorLog$Session;->env:Ljava/lang/String;

    goto :goto_2

    .line 457
    :cond_b
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_c

    iget-object v9, v6, Lcom/ache/replay/ErrorLog$Session;->ver:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_c

    .line 458
    iput-object v8, v6, Lcom/ache/replay/ErrorLog$Session;->ver:Ljava/lang/String;

    goto :goto_2

    .line 459
    :cond_c
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    .line 462
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v11

    .line 463
    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Lcom/ache/replay/ErrorLog$Session;->access$300(Lcom/ache/replay/ErrorLog$Session;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v8, v7}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 409
    :cond_d
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 467
    :cond_e
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 470
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 471
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ache/replay/ErrorLog$Session;

    .line 472
    invoke-virtual {v1}, Lcom/ache/replay/ErrorLog$Session;->count()I

    move-result v2

    if-lez v2, :cond_f

    .line 473
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_f
    goto :goto_3

    .line 476
    :cond_10
    return-object p0
.end method

.method public static read(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 282
    nop

    .line 284
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 285
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 286
    nop

    .line 302
    nop

    .line 286
    return-object v0

    .line 288
    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 289
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 290
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 292
    :cond_1
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    .line 293
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 294
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    int-to-long v3, v3

    const-wide/32 v5, 0x40000

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 295
    nop

    .line 298
    :cond_2
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 302
    nop

    .line 304
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 306
    goto :goto_0

    .line 305
    :catchall_0
    move-exception v0

    .line 298
    :goto_0
    return-object p0

    .line 299
    :catchall_1
    move-exception p0

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 300
    :goto_1
    nop

    .line 302
    if-eqz v1, :cond_3

    .line 304
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 306
    goto :goto_2

    .line 305
    :catchall_3
    move-exception p0

    .line 300
    :cond_3
    :goto_2
    return-object v0
.end method

.method public static record(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 193
    if-nez p2, :cond_0

    .line 194
    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->write(Landroid/content/Context;Ljava/lang/String;)V

    .line 195
    return-void

    .line 198
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 199
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 201
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 200
    invoke-static {p0, p2}, Lcom/ache/replay/ErrorLog;->write(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    goto :goto_0

    .line 202
    :catchall_0
    move-exception p2

    .line 203
    invoke-static {p0, p1}, Lcom/ache/replay/ErrorLog;->write(Landroid/content/Context;Ljava/lang/String;)V

    .line 205
    :goto_0
    return-void
.end method

.method public static report(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 317
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->parseSessions(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 319
    const-string v2, "回刻 · 错误日志\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/ache/replay/ErrorLog;->summary()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 320
    const-string v3, "\n\u7248\u672c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 322
    const-string p0, "\uff08\u8fd8\u6ca1\u6709\u8bb0\u5f55\u5230\u4e8b\u4ef6\u3002\u5f55\u4e00\u6b21\u3001\u6216\u51fa\u4e00\u6b21\u9519\u4e4b\u540e\u518d\u770b\u3002\uff09\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 326
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    :goto_0
    if-ltz p0, :cond_1

    .line 327
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ache/replay/ErrorLog$Session;

    invoke-virtual {v2}, Lcom/ache/replay/ErrorLog$Session;->rawText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 326
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    .line 329
    :cond_1
    sget-wide v2, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_2

    sget-boolean p0, Lcom/ache/replay/ErrorLog;->sHeaderWritten:Z

    if-eqz p0, :cond_2

    .line 330
    const-string p0, "\uff08\u4f1a\u8bdd "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/ache/replay/ErrorLog;->sSessionLabel:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u4ecd\u5728\u8fd0\u884c \u00b7 \u5df2 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/ache/replay/ErrorLog;->sSessionStart:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Lcom/ache/replay/ErrorLog;->duration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static size(Landroid/content/Context;)J
    .locals 2

    .line 173
    :try_start_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 174
    :catchall_0
    move-exception p0

    .line 175
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static summary()Ljava/lang/String;
    .locals 2

    .line 181
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (API "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 183
    :catchall_0
    move-exception v0

    .line 184
    const-string v0, "\u672a\u77e5\u673a\u578b"

    return-object v0
.end method

.method private static write(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 209
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/ache/replay/ErrorLog;->writeInternal(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 210
    return-void
.end method

.method private static writeInternal(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0

    .line 237
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->ensureHeader(Landroid/content/Context;)V

    .line 241
    invoke-static {p0, p1, p2}, Lcom/ache/replay/ErrorLog;->append(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 242
    return-void

    .line 238
    :cond_1
    :goto_0
    return-void
.end method

.method private static writeRaw(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 214
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/ache/replay/ErrorLog;->writeInternal(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 215
    return-void
.end method

# Keep complete raw sessions, including multiline stack traces. Old labels omitted
# the year: resolve them relative to the last write, including December rollover.
.method private static pruneExpired(Landroid/content/Context;)V
    .locals 14
    sget-object v0, Lcom/ache/replay/ErrorLog;->LOCK:Ljava/lang/Object;
    monitor-enter v0
    :try_start_prune
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->file(Landroid/content/Context;)Ljava/io/File;
    move-result-object v1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :prune_done
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    const-wide/32 v4, 0x240c8400
    sub-long/2addr v2, v4
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J
    move-result-wide v4
    cmp-long v6, v4, v2
    if-gez v6, :prune_read
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    goto :prune_done
    :prune_read
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;
    move-result-object v6
    invoke-static {v6}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B
    move-result-object v6
    new-instance v7, Ljava/lang/String;
    const-string v8, "UTF-8"
    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    const-string v6, "(?m)(?=^\u25b6 \u4f1a\u8bdd )"
    invoke-virtual {v7, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v9, 0x0
    :prune_next
    array-length v10, v6
    if-ge v9, v10, :prune_write
    aget-object v10, v6, v9
    const-string v11, "\u25b6 \u4f1a\u8bdd "
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :prune_keep
    const-string v11, " \u5f00\u59cb"
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v11
    const/4 v8, 0x5
    if-le v11, v8, :prune_keep
    invoke-virtual {v10, v8, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    invoke-static {v8, v4, v5}, Lcom/ache/replay/ErrorLog;->labelTime(Ljava/lang/String;J)J
    move-result-wide v12
    cmp-long v11, v12, v2
    if-gez v11, :prune_keep
    goto :prune_advance
    :prune_keep
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :prune_advance
    add-int/lit8 v9, v9, 0x1
    goto :prune_next
    :prune_write
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    const-string v8, "UTF-8"
    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v7
    new-instance v8, Ljava/io/FileOutputStream;
    const/4 v9, 0x0
    invoke-direct {v8, v1, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    invoke-virtual {v8, v7}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :prune_done
    :prune_release_start
    monitor-exit v0
    :prune_release_end
    return-void
    :prune_catch
    move-exception v1
    goto :prune_done
    :prune_catchall
    move-exception v1
    :prune_finally_start
    monitor-exit v0
    :prune_finally_end
    throw v1
    .catch Ljava/lang/Exception; {:try_start_prune .. :prune_done} :prune_catch
    .catchall {:try_start_prune .. :prune_done} :prune_catchall
    .catchall {:prune_release_start .. :prune_release_end} :prune_catchall
    .catchall {:prune_finally_start .. :prune_finally_end} :prune_catchall
.end method
.method private static labelTime(Ljava/lang/String;J)J
    .locals 7
    new-instance v0, Ljava/text/SimpleDateFormat;
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v2, "yyyy-MM-dd HH:mm:ss"
    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0xe
    if-ne v1, v2, :parse
    new-instance v1, Ljava/util/GregorianCalendar;
    invoke-direct {v1}, Ljava/util/GregorianCalendar;-><init>()V
    invoke-virtual {v1, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V
    const/4 v2, 1
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I
    move-result v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v5, "-"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v4
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J
    move-result-wide v5
    cmp-long v3, v5, p1
    if-lez v3, :legacy_done
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    const/4 v3, -1
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->add(II)V
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v5
    :legacy_done
    return-wide v5
    :parse
    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J
    move-result-wide v5
    return-wide v5
.end method
