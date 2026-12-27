.class public final Lcom/ache/replay/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/UpdateChecker$Notice;
    }
.end annotation


# static fields
.field private static final DOWNLOAD_HELP:Ljava/lang/String; = "\u5982\u65e0\u6cd5\u4e0b\u8f7d\uff0c\u8bf7\u52a0\u5165\u4ea4\u6d41\u7fa4\u83b7\u53d6\u65b0\u7248\u672c\u3002"

.field private static final GROUP_URL:Ljava/lang/String; = "https://qm.qq.com/q/uchzisa2iI"

.field private static final INSTANCE:Lcom/ache/replay/UpdateChecker;

.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final JOIN_GROUP:Ljava/lang/String; = "\u52a0\u5165\u4ea4\u6d41\u7fa4"

.field private static final RELEASES:Ljava/lang/String; = "https://github.com/YunsVoid/huike/releases"

.field private static final REPO:Ljava/lang/String; = "YunsVoid/huike"

.field private static final TAG:Ljava/lang/String; = "HuikeUpdates"

.field private static final UI:Landroid/os/Handler;

.field private static registered:Z


# instance fields
.field private announcement:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private checked:Z

.field private dialog:Landroid/app/AlertDialog;

.field private fetching:Z

.field private home:Landroid/app/Activity;

.field private leavingForDownload:Z

.field private manual:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private pending:Lcom/ache/replay/UpdateChecker$Notice;

.field private reading:Z

.field private restoreOwner:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private restored:Lcom/ache/replay/UpdateChecker$Notice;

.field private resumed:Landroid/app/Activity;

.field private shown:Lcom/ache/replay/UpdateChecker$Notice;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ache/replay/UpdateChecker;->UI:Landroid/os/Handler;

    .line 42
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/UpdateChecker;->IO:Ljava/util/concurrent/ExecutorService;

    .line 43
    new-instance v0, Lcom/ache/replay/UpdateChecker;

    invoke-direct {v0}, Lcom/ache/replay/UpdateChecker;-><init>()V

    sput-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static checkNow(Landroid/app/Activity;)V
    .locals 2

    .line 226
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->register(Landroid/app/Activity;)V

    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iput-object p0, v0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    iput-object v1, v0, Lcom/ache/replay/UpdateChecker;->manual:Ljava/lang/Class;

    .line 227
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iget-boolean v0, v0, Lcom/ache/replay/UpdateChecker;->fetching:Z

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    invoke-static {p0, v0}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 228
    :cond_0
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    const/4 v1, 0x0

    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/ache/replay/UpdateChecker;->request(ZLjava/lang/String;)V

    .line 229
    return-void
.end method

.method public static checkOnLaunch(Landroid/app/Activity;)V
    .locals 3

    .line 214
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->valid(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "replay_privacy"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "acked_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 215
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->register(Landroid/app/Activity;)V

    .line 216
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iput-object p0, v0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    .line 217
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iput-object p0, v0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    .line 218
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iput-boolean v1, v0, Lcom/ache/replay/UpdateChecker;->leavingForDownload:Z

    .line 219
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iget-boolean v0, v0, Lcom/ache/replay/UpdateChecker;->checked:Z

    if-nez v0, :cond_1

    .line 220
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/ache/replay/UpdateChecker;->checked:Z

    .line 221
    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/ache/replay/UpdateChecker;->request(ZLjava/lang/String;)V

    .line 223
    :cond_1
    sget-object p0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    invoke-direct {p0}, Lcom/ache/replay/UpdateChecker;->present()V

    .line 224
    return-void

    .line 214
    :cond_2
    :goto_0
    return-void
.end method

.method private complete(ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;Z)V
    .locals 5

    .line 129
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->announcement:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->manual:Ljava/lang/Class;

    .line 130
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    .line 131
    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    iput-boolean v2, p0, Lcom/ache/replay/UpdateChecker;->reading:Z

    iput-object v3, p0, Lcom/ache/replay/UpdateChecker;->announcement:Ljava/lang/Class;

    goto :goto_1

    :cond_1
    iput-boolean v2, p0, Lcom/ache/replay/UpdateChecker;->fetching:Z

    iput-object v3, p0, Lcom/ache/replay/UpdateChecker;->manual:Ljava/lang/Class;

    .line 132
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_2

    const-string v4, "announcement "

    goto :goto_2

    :cond_2
    const-string v4, "version "

    :goto_2
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p4, :cond_3

    const-string v4, "unavailable"

    goto :goto_3

    :cond_3
    if-nez p3, :cond_4

    const-string v4, "none"

    goto :goto_3

    :cond_4
    const-string v4, "available"

    :goto_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "HuikeUpdates"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    invoke-static {v1}, Lcom/ache/replay/UpdateChecker;->valid(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v2, v0, :cond_9

    .line 134
    if-nez p3, :cond_7

    if-eqz p4, :cond_5

    const-string p2, "\u6682\u65f6\u65e0\u6cd5\u83b7\u53d6\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    goto :goto_4

    :cond_5
    if-eqz p1, :cond_6

    const-string p2, "\u6682\u65e0\u516c\u544a"

    goto :goto_4

    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u5df2\u662f\u6700\u65b0\u7248 \u00b7 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_4
    invoke-static {v1, p2}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_5

    .line 135
    :cond_7
    iget-object p2, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    if-nez p2, :cond_8

    invoke-direct {p0, v1, p3}, Lcom/ache/replay/UpdateChecker;->display(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V

    .line 136
    :cond_8
    :goto_5
    if-nez p1, :cond_b

    iput-object v3, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    goto :goto_6

    .line 137
    :cond_9
    if-eqz p1, :cond_a

    if-eqz v0, :cond_a

    if-eqz p3, :cond_a

    iget-object p2, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-nez p2, :cond_a

    iget-boolean p2, p0, Lcom/ache/replay/UpdateChecker;->checked:Z

    if-eqz p2, :cond_a

    .line 138
    iput-object p3, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v0, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    goto :goto_6

    .line 139
    :cond_a
    if-nez p1, :cond_b

    iget-boolean p1, p0, Lcom/ache/replay/UpdateChecker;->checked:Z

    if-eqz p1, :cond_b

    if-eqz p3, :cond_b

    iput-object p3, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    .line 140
    :cond_b
    :goto_6
    invoke-direct {p0}, Lcom/ache/replay/UpdateChecker;->present()V

    .line 141
    return-void
.end method

.method private display(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V
    .locals 6

    .line 175
    invoke-direct {p0, p1, p2}, Lcom/ache/replay/UpdateChecker;->message(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 176
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p2, Lcom/ache/replay/UpdateChecker$Notice;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 177
    iget-object v2, p2, Lcom/ache/replay/UpdateChecker$Notice;->url:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const-string v2, "\u77e5\u9053\u4e86"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 178
    :cond_0
    new-instance v2, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V

    const-string v4, "\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v1, v4, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v4, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;)V

    .line 179
    const-string v5, "\u53d1\u5e03\u9875"

    invoke-virtual {v2, v5, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 180
    const-string v4, "\u7a0d\u540e"

    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 181
    :goto_0
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 182
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->setOwnerActivity(Landroid/app/Activity;)V

    .line 183
    new-instance p1, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/UpdateChecker;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 186
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 187
    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker;->shown:Lcom/ache/replay/UpdateChecker$Notice;

    .line 188
    invoke-static {v1}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 189
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 190
    if-eqz p1, :cond_1

    .line 191
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 192
    const p2, 0x3f3851ec    # 0.72f

    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    .line 194
    :cond_1
    const p1, 0x102000b

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 195
    if-eqz p1, :cond_2

    .line 196
    const/16 p2, 0xf6

    const/16 v1, 0xf1

    invoke-static {p2, v1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    instance-of v0, v0, Landroid/text/Spanned;

    if-eqz v0, :cond_2

    .line 198
    invoke-static {p2, v1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 199
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 202
    :cond_2
    return-void
.end method

.method private static fetch(ZLjava/lang/String;Z)Lcom/ache/replay/UpdateChecker$Notice;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 99
    if-eqz p0, :cond_0

    const-string v0, "announcement.json"

    goto :goto_0

    :cond_0
    const-string v0, "version.json"

    :goto_0
    invoke-static {v0, p2}, Lcom/ache/replay/UpdateChecker;->read(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    .line 100
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 101
    const-string p0, "enabled"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 102
    :cond_1
    const-string p0, "content"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Lcom/ache/replay/UpdateChecker$Notice;

    const-string v1, "title"

    const-string v2, "\u56de\u523b\u516c\u544a"

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0, v0}, Lcom/ache/replay/UpdateChecker$Notice;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p1

    :goto_1
    return-object v0

    .line 105
    :cond_3
    const-string p0, "versionName"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 106
    const-string v1, "url"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "note"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 107
    const-string v2, "https://github.com/YunsVoid/huike/releases/download/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 108
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[vV]?[0-9]+(\\.[0-9]+)*/[A-Za-z0-9_-][A-Za-z0-9._-]*\\.apk"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 109
    invoke-static {p0, p1}, Lcom/ache/replay/UpdateChecker;->newer(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance v0, Lcom/ache/replay/UpdateChecker$Notice;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53d1\u73b0\u65b0\u7248\u672c \u00b7 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p2, v1}, Lcom/ache/replay/UpdateChecker$Notice;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object v0

    .line 108
    :cond_5
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method private message(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)Ljava/lang/CharSequence;
    .locals 3

    .line 155
    iget-object v0, p2, Lcom/ache/replay/UpdateChecker$Notice;->text:Ljava/lang/String;

    .line 156
    iget-object p2, p2, Lcom/ache/replay/UpdateChecker$Notice;->url:Ljava/lang/String;

    const-string v1, "\u5982\u65e0\u6cd5\u4e0b\u8f7d\uff0c\u8bf7\u52a0\u5165\u4ea4\u6d41\u7fa4\u83b7\u53d6\u65b0\u7248\u672c\u3002"

    if-eqz p2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 157
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5982\u65e0\u6cd5\u4e0b\u8f7d\uff0c\u8bf7\u52a0\u5165\u4ea4\u6d41\u7fa4\u83b7\u53d6\u65b0\u7248\u672c\u3002\n\n"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    move-object v0, p2

    .line 159
    :cond_1
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    .line 160
    const/4 v1, -0x1

    if-ne p2, v1, :cond_2

    return-object v0

    .line 161
    :cond_2
    const-string v1, "\u52a0\u5165\u4ea4\u6d41\u7fa4"

    invoke-virtual {v0, v1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p2

    .line 162
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 163
    new-instance v0, Lcom/ache/replay/UpdateChecker$1;

    invoke-direct {v0, p0, p1}, Lcom/ache/replay/UpdateChecker$1;-><init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;)V

    .line 171
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, p2

    .line 163
    const/16 v1, 0x21

    invoke-virtual {v2, v0, p2, p1, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 172
    return-object v2
.end method

.method static newer(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 90
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->parts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/ache/replay/UpdateChecker;->parts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 91
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    array-length v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 92
    new-instance v2, Ljava/math/BigInteger;

    array-length v3, p0

    const-string v4, "0"

    if-ge v1, v3, :cond_0

    aget-object v3, p0, v1

    goto :goto_1

    :cond_0
    move-object v3, v4

    :goto_1
    invoke-direct {v2, v3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/math/BigInteger;

    array-length v5, p1

    if-ge v1, v5, :cond_1

    aget-object v4, p1, v1

    :cond_1
    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v2

    .line 93
    if-eqz v2, :cond_3

    if-lez v2, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 91
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 95
    :cond_4
    return v0
.end method

.method private open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 147
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {v0, v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {p1, v0}, Lcom/ache/replay/BrowserDownload;->open(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 148
    iget-object p2, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-ne p1, p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/ache/replay/UpdateChecker;->leavingForDownload:Z

    .line 150
    sget-object p2, Lcom/ache/replay/UpdateChecker;->UI:Landroid/os/Handler;

    new-instance v0, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda4;-><init>(Lcom/ache/replay/UpdateChecker;Landroid/app/Activity;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    goto :goto_1

    :catch_0
    move-exception p2

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u6d4f\u89c8\u5668\uff0c\u53ef\u901a\u8fc7\u4ea4\u6d41\u7fa4\u83b7\u53d6\u65b0\u7248\u672c"

    invoke-static {p1, p2}, Lcom/ache/replay/UpdateChecker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 153
    :goto_1
    return-void
.end method

.method private static parts(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 86
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x100

    if-gt v0, v1, :cond_0

    const-string v0, "[vV]?[0-9]+(\\.[0-9]+)*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    const-string v0, "^[vV]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private present()V
    .locals 3

    .line 204
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->valid(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 205
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    iget-object v1, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    invoke-direct {p0, v1, v0}, Lcom/ache/replay/UpdateChecker;->display(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V

    goto :goto_0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    iget-object v2, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    invoke-static {v0}, Lcom/ache/replay/UpdateChecker;->valid(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->reading:Z

    if-nez v0, :cond_1

    .line 207
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    iget-object v1, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    invoke-direct {p0, v1, v0}, Lcom/ache/replay/UpdateChecker;->display(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;)V

    goto :goto_1

    .line 206
    :cond_1
    :goto_0
    nop

    .line 209
    :goto_1
    return-void
.end method

.method private static read(Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    const-string v0, "UTF-8"

    if-eqz p1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.github.com/repos/YunsVoid/huike/contents/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "?ref=main&"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 62
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://raw.githubusercontent.com/YunsVoid/huike/main/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "?"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 63
    :goto_0
    new-instance v1, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "_fresh="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 65
    const/16 v1, 0x1388

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 66
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 67
    const-string v2, "Cache-Control"

    const-string v3, "no-cache, no-store"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v2, "User-Agent"

    const-string v3, "Huike-Android"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_8

    .line 70
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 71
    const/16 v4, 0x1000

    :try_start_2
    new-array v4, v4, [B

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x2710

    add-long/2addr v5, v7

    .line 73
    :goto_1
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_2

    .line 74
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    add-int/2addr v8, v7

    const/high16 v9, 0x100000

    if-gt v8, v9, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    cmp-long v8, v8, v5

    if-gtz v8, :cond_1

    .line 75
    invoke-virtual {v3, v4, v1, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 74
    :cond_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 77
    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 78
    if-nez p1, :cond_4

    .line 81
    :try_start_3
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_3

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 82
    :cond_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 78
    return-object v4

    .line 79
    :cond_4
    :try_start_5
    const-string p1, "base64"

    const-string v5, "encoding"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 80
    new-instance p1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "content"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-direct {v5, v1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 81
    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v2, :cond_5

    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 82
    :cond_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 80
    return-object p1

    .line 79
    :cond_6
    :try_start_8
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 70
    :catchall_0
    move-exception p1

    :try_start_9
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_a
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v2, :cond_7

    :try_start_b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw p1

    .line 69
    :cond_8
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 82
    :catchall_4
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method private static register(Landroid/app/Activity;)V
    .locals 1

    .line 211
    sget-boolean v0, Lcom/ache/replay/UpdateChecker;->registered:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/ache/replay/UpdateChecker;->registered:Z

    .line 212
    :cond_0
    return-void
.end method

.method private request(ZLjava/lang/String;)V
    .locals 2

    .line 113
    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->reading:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->fetching:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 114
    :cond_1
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    iput-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->reading:Z

    goto :goto_1

    :cond_2
    iput-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->fetching:Z

    .line 115
    :goto_1
    if-eqz p1, :cond_3

    const-string v0, "announcement start"

    goto :goto_2

    :cond_3
    const-string v0, "version start"

    :goto_2
    const-string v1, "HuikeUpdates"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    sget-object v0, Lcom/ache/replay/UpdateChecker;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda0;-><init>(Lcom/ache/replay/UpdateChecker;ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 126
    return-void
.end method

.method public static showAnnouncement(Landroid/app/Activity;)V
    .locals 2

    .line 231
    invoke-static {p0}, Lcom/ache/replay/UpdateChecker;->register(Landroid/app/Activity;)V

    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    iput-object p0, v0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    sget-object v0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    iput-object p0, v0, Lcom/ache/replay/UpdateChecker;->announcement:Ljava/lang/Class;

    .line 232
    sget-object p0, Lcom/ache/replay/UpdateChecker;->INSTANCE:Lcom/ache/replay/UpdateChecker;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ache/replay/UpdateChecker;->request(ZLjava/lang/String;)V

    .line 233
    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 144
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static valid(Landroid/app/Activity;)Z
    .locals 1

    .line 143
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method synthetic lambda$display$4$com-ache-replay-UpdateChecker(Landroid/app/Activity;Lcom/ache/replay/UpdateChecker$Notice;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 178
    iget-object p2, p2, Lcom/ache/replay/UpdateChecker$Notice;->url:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/ache/replay/UpdateChecker;->open(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$display$5$com-ache-replay-UpdateChecker(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 179
    const-string p2, "https://github.com/YunsVoid/huike/releases/latest"

    invoke-direct {p0, p1, p2}, Lcom/ache/replay/UpdateChecker;->open(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$display$6$com-ache-replay-UpdateChecker(Landroid/content/DialogInterface;)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker;->shown:Lcom/ache/replay/UpdateChecker$Notice;

    invoke-direct {p0}, Lcom/ache/replay/UpdateChecker;->present()V

    .line 185
    :cond_0
    return-void
.end method

.method synthetic lambda$open$3$com-ache-replay-UpdateChecker(Landroid/app/Activity;)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/UpdateChecker;->leavingForDownload:Z

    :cond_0
    return-void
.end method

.method synthetic lambda$request$0$com-ache-replay-UpdateChecker(ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;)V
    .locals 1

    .line 120
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ache/replay/UpdateChecker;->complete(ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;Z)V

    return-void
.end method

.method synthetic lambda$request$1$com-ache-replay-UpdateChecker(ZLjava/lang/String;)V
    .locals 2

    .line 124
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/ache/replay/UpdateChecker;->complete(ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;Z)V

    return-void
.end method

.method synthetic lambda$request$2$com-ache-replay-UpdateChecker(ZLjava/lang/String;)V
    .locals 6

    .line 117
    const/4 v0, 0x2

    new-array v1, v0, [Z

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-boolean v3, v1, v2

    .line 119
    :try_start_0
    invoke-static {p1, p2, v3}, Lcom/ache/replay/UpdateChecker;->fetch(ZLjava/lang/String;Z)Lcom/ache/replay/UpdateChecker$Notice;

    move-result-object v3

    .line 120
    sget-object v4, Lcom/ache/replay/UpdateChecker;->UI:Landroid/os/Handler;

    new-instance v5, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, p1, p2, v3}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda5;-><init>(Lcom/ache/replay/UpdateChecker;ZLjava/lang/String;Lcom/ache/replay/UpdateChecker$Notice;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    return-void

    .line 122
    :catch_0
    move-exception v3

    .line 117
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    :cond_0
    sget-object v0, Lcom/ache/replay/UpdateChecker;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/ache/replay/UpdateChecker$$ExternalSyntheticLambda6;-><init>(Lcom/ache/replay/UpdateChecker;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 259
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 3

    .line 246
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 247
    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->shown:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v0, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->shown:Lcom/ache/replay/UpdateChecker$Notice;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 252
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-ne p1, v0, :cond_2

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/UpdateChecker;->checked:Z

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    .line 253
    :cond_2
    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_5

    .line 254
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->manual:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v0, v2, :cond_3

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->manual:Ljava/lang/Class;

    .line 255
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->announcement:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v0, v2, :cond_4

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->announcement:Ljava/lang/Class;

    .line 256
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    if-ne v0, p1, :cond_5

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->restored:Lcom/ache/replay/UpdateChecker$Notice;

    iput-object v1, p0, Lcom/ache/replay/UpdateChecker;->restoreOwner:Ljava/lang/Class;

    .line 258
    :cond_5
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 235
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    .line 236
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    invoke-static {p1}, Lcom/ache/replay/UpdateChecker;->checkOnLaunch(Landroid/app/Activity;)V

    .line 237
    :cond_0
    invoke-direct {p0}, Lcom/ache/replay/UpdateChecker;->present()V

    .line 238
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 261
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 260
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/ache/replay/UpdateChecker;->home:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/UpdateChecker;->resumed:Landroid/app/Activity;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ache/replay/UpdateChecker;->dialog:Landroid/app/AlertDialog;

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/ache/replay/UpdateChecker;->leavingForDownload:Z

    if-nez p1, :cond_0

    .line 242
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/UpdateChecker;->checked:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/UpdateChecker;->pending:Lcom/ache/replay/UpdateChecker$Notice;

    .line 244
    :cond_0
    return-void
.end method
