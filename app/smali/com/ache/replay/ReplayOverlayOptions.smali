.class final Lcom/ache/replay/ReplayOverlayOptions;
.super Ljava/lang/Object;
.source "ReplayOverlayOptions.java"


# static fields
.field static final BUBBLE_ENABLED:Ljava/lang/String; = "saving_speech_enabled"

.field static final BUBBLE_SIZE:Ljava/lang/String; = "saving_speech_size"

.field static final BUTTON_SIZE:Ljava/lang/String; = "quick_clip_button_size"

.field static final MAX_BUTTON_SIZE:I = 0x87

.field static final MAX_SECONDS:I = 0x708

.field static final MAX_SIZE:I = 0x8c

.field static final MIN_BUTTON_SIZE:I = 0x4b

.field static final MIN_SECONDS:I = 0x5

.field static final MIN_SIZE:I = 0x50

.field static final SECONDS:Ljava/lang/String; = "quick_clip_seconds"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bubbleEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 29
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "saving_speech_enabled"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static bubbleSize(Landroid/content/Context;)I
    .locals 2

    .line 33
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "saving_speech_size"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x8c

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x50

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static buttonSize(Landroid/content/Context;)I
    .locals 2

    .line 25
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "quick_clip_button_size"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x87

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x4b

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 17
    const-string v0, "appearance_102"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static seconds(Landroid/content/Context;)I
    .locals 2

    .line 21
    invoke-static {p0}, Lcom/ache/replay/ReplayOverlayOptions;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "quick_clip_seconds"

    const/16 v1, 0x3c

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x708

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x5

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method
