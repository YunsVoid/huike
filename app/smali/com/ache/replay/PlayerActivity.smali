.class public Lcom/ache/replay/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/PlayerActivity$Icon;,
        Lcom/ache/replay/PlayerActivity$ClipAdapter;,
        Lcom/ache/replay/PlayerActivity$Info;
    }
.end annotation


# static fields
.field public static final EXTRA_PATH:Ljava/lang/String; = "path"

.field static final F:I = -0x1

.field static final PINK:I = -0x7f56

.field static final RATES:[F

.field static final W:I = -0x2


# instance fields
.field armed:Z

.field bottom:Landroid/widget/LinearLayout;

.field final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/io/File;",
            "Lcom/ache/replay/PlayerActivity$Info;",
            ">;"
        }
    .end annotation
.end field

.field clock:Landroid/widget/TextView;

.field controls:Landroid/widget/FrameLayout;

.field counter:Landroid/widget/TextView;

.field volatile dead:Z

.field desired:I

.field downX:F

.field downY:F

.field drag:Z

.field dragStart:I

.field drawer:Z

.field duration:I

.field epoch:I

.field final fade:Ljava/lang/Runnable;

.field final files:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field foreground:Z

.field final frames:Ljava/util/concurrent/ExecutorService;

.field gestures:Landroid/view/GestureDetector;

.field final hide:Ljava/lang/Runnable;

.field hint:Landroid/widget/TextView;

.field holding:Z

.field index:I

.field keys:Landroid/widget/LinearLayout;

.field lastSkip:J

.field locked:Z

.field menuOpen:Z

.field modal:Landroid/widget/FrameLayout;

.field next:Lcom/ache/replay/PlayerActivity$Icon;

.field overlay:Landroid/widget/FrameLayout;

.field final pending:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field play:Lcom/ache/replay/PlayerActivity$Icon;

.field player:Landroid/media/MediaPlayer;

.field position:I

.field prev:Lcom/ache/replay/PlayerActivity$Icon;

.field preview:Landroid/widget/LinearLayout;

.field previewBusy:Z

.field previewTime:Landroid/widget/TextView;

.field rate:F

.field restoreAt:I

.field revision:I

.field root:Landroid/widget/FrameLayout;

.field running:Z

.field final scans:Ljava/util/concurrent/ExecutorService;

.field seek:Landroid/widget/SeekBar;

.field speed:Landroid/widget/TextView;

.field thumb:Landroid/widget/ImageView;

.field final tick:Ljava/lang/Runnable;

.field title:Landroid/widget/TextView;

.field top:Landroid/widget/LinearLayout;

.field final ui:Landroid/os/Handler;

.field video:Landroid/widget/VideoView;

.field wasRunning:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const/16 v0, 0x9

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/ache/replay/PlayerActivity;->RATES:[F

    return-void

    :array_0
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x40800000    # 4.0f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    .line 29
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->frames:Ljava/util/concurrent/ExecutorService;

    .line 30
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    .line 44
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    .line 132
    new-instance v0, Lcom/ache/replay/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$1;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    .line 133
    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    .line 135
    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda6;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->fade:Ljava/lang/Runnable;

    return-void
.end method

.method static frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;
    .locals 7

    .line 195
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    mul-int/lit8 v0, p4, 0x9

    div-int/lit8 v6, v0, 0x10

    move-object v1, p0

    move-wide v2, p1

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 196
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 197
    :cond_1
    int-to-float p1, p4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    div-float p2, p1, p2

    const/high16 p3, 0x41100000    # 9.0f

    mul-float/2addr p1, p3

    const/high16 p3, 0x41800000    # 16.0f

    div-float/2addr p1, p3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p1, p3

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_2

    return-object p0

    .line 198
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p2, p2

    const/4 p3, 0x1

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    int-to-float p4, p4

    mul-float/2addr p4, p1

    float-to-int p1, p4

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0, p2, p1, p3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eq p1, p0, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object p1
.end method

.method static synthetic lambda$action$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$icon$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$onCreate$8(Ljava/io/File;)Z
    .locals 1

    .line 91
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$onCreate$9(Ljava/util/Map;Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 92
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static releaseReader(Landroid/media/MediaMetadataRetriever;)V
    .locals 0

    .line 193
    :try_start_0
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method


# virtual methods
.method action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1

    .line 52
    const/16 v0, 0xe

    invoke-virtual {p0, p2, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p3, 0x32

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, p2, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-object p2
.end method

.method add(Landroid/widget/FrameLayout;Landroid/view/View;III)V
    .locals 1

    .line 54
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p3, p4, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method apply()V
    .locals 4

    .line 119
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    goto :goto_1

    :cond_1
    :goto_0
    const/high16 v0, 0x40000000    # 2.0f

    .line 120
    :goto_1
    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-eqz v1, :cond_2

    goto :goto_4

    .line 121
    :cond_2
    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_0
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    new-instance v3, Landroid/media/PlaybackParams;

    invoke-direct {v3}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v3}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/PlaybackParams;->setPitch(F)Landroid/media/PlaybackParams;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    goto :goto_3

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    :try_start_1
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    new-instance v2, Landroid/media/PlaybackParams;

    invoke-direct {v2}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v2}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    :goto_2
    const-string v0, "\u6b64\u8bbe\u5907\u4e0d\u652f\u6301\u8be5\u500d\u901f\uff0c\u5df2\u6062\u590d\u6b63\u5e38\u64ad\u653e"

    const/16 v1, 0x76c

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    .line 123
    :goto_3
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    goto :goto_5

    .line 120
    :cond_3
    :goto_4
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    return-void

    .line 124
    :cond_4
    :goto_5
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    .line 125
    return-void
.end method

.method bg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 49
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method clips()V
    .locals 9

    .line 214
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->popup()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/high16 v2, 0x33000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 215
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x140

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 216
    :goto_0
    new-instance v8, Lcom/ache/replay/PlayerActivity$4;

    invoke-direct {v8, p0, p0}, Lcom/ache/replay/PlayerActivity$4;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;)V

    .line 220
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const v0, -0xceeece3

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/4 v6, -0x1

    const v7, 0x800005

    move-object v2, p0

    move-object v4, v8

    move v5, v1

    invoke-virtual/range {v2 .. v7}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    int-to-float v0, v1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 221
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7247\u6bb5  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-virtual {p0, v3, v4}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x800013

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p0, v2, v3}, Lcom/ache/replay/PlayerActivity;->flex(Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v3, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda20;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v4, "\u00d7"

    invoke-virtual {p0, v2, v4, v3}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {v8, v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 222
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x5

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    const/4 v6, 0x6

    invoke-virtual {p0, v6}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v0, v3, v6}, Landroid/widget/ListView;->setPadding(IIII)V

    invoke-virtual {v8, v2, v4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    new-instance v0, Lcom/ache/replay/PlayerActivity$ClipAdapter;

    invoke-direct {v0, p0, v1}, Lcom/ache/replay/PlayerActivity$ClipAdapter;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda21;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    const/16 v1, 0x24

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 223
    return-void
.end method

.method date(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 105
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method decodePreview()V
    .locals 5

    .line 184
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->previewBusy:Z

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v3, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 185
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->frames:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, v2, v1, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;II)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 192
    return-void
.end method

.method dismiss()V
    .locals 3

    .line 200
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method dp(I)I
    .locals 1

    .line 45
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method endDrag(Z)V
    .locals 3

    .line 174
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->dragStart:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    :goto_0
    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method endHold(Z)V
    .locals 3

    .line 167
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    .line 168
    const-string v1, ""

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->wasRunning:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0, v1, v0}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    goto :goto_0

    .line 169
    :cond_1
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    iput-boolean v2, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput-boolean v2, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    const-string p1, "2\u00d7   \u5df2\u9501\u5b9a"

    const/16 v1, 0x578

    invoke-virtual {p0, p1, v1}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    goto :goto_0

    .line 170
    :cond_2
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz p1, :cond_3

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    iput-boolean v2, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    const-string p1, "\u5df2\u6062\u590d 1\u00d7"

    const/16 v1, 0x384

    invoke-virtual {p0, p1, v1}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    goto :goto_0

    .line 171
    :cond_3
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->wasRunning:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0, v1, v0}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    .line 172
    :goto_0
    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    .line 173
    :cond_4
    return-void
.end method

.method flex(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4

    .line 53
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method fmt(I)Ljava/lang/String;
    .locals 2

    .line 47
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    div-int/lit16 p1, p1, 0x3e8

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v1, p1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p1, p1, 0x3c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%02d:%02d"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method game(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 104
    invoke-static {p1}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\u672a\u5206\u7c7b"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "(?i)\\.mp4$"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method hintHold()V
    .locals 2

    .line 165
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    if-eqz v0, :cond_0

    const-string v0, "2\u00d7   \u677e\u624b\u9501\u5b9a"

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz v0, :cond_1

    const-string v0, "2\u00d7   \u677e\u5f00\u6062\u590d 1\u00d7 \u00b7 \u4e0b\u6ed1\u9501\u5b9a"

    goto :goto_0

    :cond_1
    const-string v0, "2\u00d7   \u4e0b\u6ed1\u9501\u5b9a"

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    return-void
.end method

.method icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;
    .locals 1

    .line 55
    new-instance v0, Lcom/ache/replay/PlayerActivity$Icon;

    invoke-direct {v0, p0, p2}, Lcom/ache/replay/PlayerActivity$Icon;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/lang/String;)V

    new-instance p2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda26;

    invoke-direct {p2, p3}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda26;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Lcom/ache/replay/PlayerActivity$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p2, 0x2e

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p2

    invoke-virtual {p1, v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-object v0
.end method

.method immersive()V
    .locals 2

    .line 95
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method inspect(Ljava/io/File;)Lcom/ache/replay/PlayerActivity$Info;
    .locals 8

    .line 226
    const-string v0, "frame-rate"

    const-string v1, " \u00b7 "

    new-instance v2, Lcom/ache/replay/PlayerActivity$Info;

    invoke-direct {v2}, Lcom/ache/replay/PlayerActivity$Info;-><init>()V

    new-instance v3, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v3}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 227
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/ache/replay/PlayerActivity$Info;->duration:Ljava/lang/String;

    .line 228
    const/16 v4, 0x12

    invoke-virtual {v3, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0x13

    invoke-virtual {v3, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "p"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    .line 229
    const/4 v4, 0x2

    const/16 v5, 0x104

    const-wide/16 v6, 0x0

    invoke-static {v3, v6, v7, v4, v5}, Lcom/ache/replay/PlayerActivity;->frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v2, Lcom/ache/replay/PlayerActivity$Info;->cover:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 230
    :catchall_0
    move-exception p1

    invoke-static {v3}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    throw p1

    :catch_0
    move-exception v4

    :goto_0
    invoke-static {v3}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    .line 231
    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {v3, v4}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v5

    const-string v6, "mime"

    invoke-virtual {v5, v6}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "video/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\u5e27"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    throw p1

    :catch_1
    move-exception v0

    :cond_1
    :goto_2
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v1, ""

    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-float p1, v3

    const/high16 v1, 0x49800000    # 1048576.0f

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " MB"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/ache/replay/PlayerActivity$Info;->details:Ljava/lang/String;

    return-object v2
.end method

.method jump(I)V
    .locals 3

    .line 127
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    int-to-long v0, v0

    const/4 v2, 0x3

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/MediaPlayer;->seekTo(JI)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_0
    :goto_0
    iget p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->progress(I)V

    return-void
.end method

.method labels()V
    .locals 5

    .line 106
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->date(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->counter:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->index:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->prev:Lcom/ache/replay/PlayerActivity$Icon;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    const/4 v2, 0x0

    if-lez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ache/replay/PlayerActivity$Icon;->setEnabled(Z)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->next:Lcom/ache/replay/PlayerActivity$Icon;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/2addr v1, v3

    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Lcom/ache/replay/PlayerActivity$Icon;->setEnabled(Z)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->prev:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->prev:Lcom/ache/replay/PlayerActivity$Icon;

    invoke-virtual {v1}, Lcom/ache/replay/PlayerActivity$Icon;->isEnabled()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ea3d70a    # 0.32f

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    invoke-virtual {v0, v1}, Lcom/ache/replay/PlayerActivity$Icon;->setAlpha(F)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->next:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->next:Lcom/ache/replay/PlayerActivity$Icon;

    invoke-virtual {v1}, Lcom/ache/replay/PlayerActivity$Icon;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    invoke-virtual {v0, v2}, Lcom/ache/replay/PlayerActivity$Icon;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$clips$21$com-ache-replay-PlayerActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 222
    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$decodePreview$18$com-ache-replay-PlayerActivity(ILandroid/graphics/Bitmap;I)V
    .locals 1

    .line 188
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->previewBusy:Z

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 190
    :cond_1
    iget p2, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    if-ne p3, p2, :cond_2

    iget p2, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    if-eq p1, p2, :cond_3

    :cond_2
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->decodePreview()V

    :cond_3
    return-void

    .line 188
    :cond_4
    :goto_0
    return-void
.end method

.method synthetic lambda$decodePreview$19$com-ache-replay-PlayerActivity(Ljava/io/File;II)V
    .locals 5

    .line 186
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 187
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    int-to-long v1, p2

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    const/4 p1, 0x3

    const/16 v3, 0x168

    invoke-static {v0, v1, v2, p1, v3}, Lcom/ache/replay/PlayerActivity;->frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    throw p1

    :catch_0
    move-exception p1

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    const/4 p1, 0x0

    .line 188
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;-><init>(Lcom/ache/replay/PlayerActivity;ILandroid/graphics/Bitmap;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 191
    return-void
.end method

.method synthetic lambda$load$12$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;)V
    .locals 1

    .line 112
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    if-lez v0, :cond_1

    const/4 p2, 0x1

    :cond_1
    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    if-lez p1, :cond_2

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    :cond_2
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method synthetic lambda$load$13$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;)V
    .locals 0

    .line 113
    iget p2, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-eq p1, p2, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    iget p2, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    iput p2, p0, Lcom/ache/replay/PlayerActivity;->position:I

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method synthetic lambda$load$14$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;II)Z
    .locals 0

    .line 114
    iget p2, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    iget-object p2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    const-string p1, "\u65e0\u6cd5\u64ad\u653e\u6b64\u7247\u6bb5\uff0c\u5f55\u5236\u53ef\u80fd\u66fe\u4e2d\u65ad"

    const/16 p2, 0xa28

    invoke-virtual {p0, p1, p2}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$new$15$com-ache-replay-PlayerActivity()V
    .locals 2

    .line 133
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$16$com-ache-replay-PlayerActivity()V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$onCreate$10$com-ache-replay-PlayerActivity([Ljava/io/File;Ljava/io/File;)V
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_1
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->labels()V

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->clips()V

    :cond_2
    return-void
.end method

.method synthetic lambda$onCreate$11$com-ache-replay-PlayerActivity(Ljava/io/File;)V
    .locals 7

    .line 91
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda22;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, v1}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda23;-><init>(Ljava/util/Map;)V

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 93
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, v0, p1}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda24;-><init>(Lcom/ache/replay/PlayerActivity;[Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onCreate$2$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 85
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 85
    const/16 v0, -0x2710

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->skip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 85
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->skip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 85
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-ache-replay-PlayerActivity(Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$7$com-ache-replay-PlayerActivity(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 89
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->layoutControls()V

    :cond_1
    return-void
.end method

.method synthetic lambda$rates$20$com-ache-replay-PlayerActivity(F)V
    .locals 1

    .line 204
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    return-void
.end method

.method synthetic lambda$setupGestures$17$com-ache-replay-PlayerActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 154
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 155
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->downY:F

    sub-float/2addr p2, v0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-ltz p2, :cond_0

    move p2, v2

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    if-eq v0, p2, :cond_1

    iput-boolean p2, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->hintHold()V

    .line 156
    :cond_1
    if-eq p1, v2, :cond_2

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2

    const/4 p2, 0x5

    if-ne p1, p2, :cond_4

    :cond_2
    if-eq p1, v2, :cond_3

    move v1, v2

    :cond_3
    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->endHold(Z)V

    .line 157
    :cond_4
    return v2
.end method

.method layoutControls()V
    .locals 7

    .line 98
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_1

    const/16 v2, 0x11

    goto :goto_0

    :cond_1
    const/16 v2, 0x51

    :goto_0
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    const/16 v3, 0x62

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    :goto_1
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    if-eqz v0, :cond_3

    const/16 v1, 0x38

    goto :goto_2

    :cond_3
    const/16 v1, 0x32

    :goto_2
    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    const/4 v4, 0x6

    div-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_3
    const/4 v3, 0x5

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v6, 0x2

    if-ne v2, v6, :cond_4

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    add-int/2addr v6, v1

    goto :goto_4

    :cond_4
    move v6, v1

    :goto_4
    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 100
    :cond_5
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_6

    const/16 v0, 0x30

    goto :goto_5

    :cond_6
    const/16 v0, 0x4a

    :goto_5
    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    return-void
.end method

.method load()V
    .locals 7

    .line 110
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->release()V

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    const-string v3, "00:00 / --:--"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->labels()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    .line 111
    new-instance v2, Landroid/widget/VideoView;

    invoke-direct {v2, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/16 v6, 0x11

    invoke-direct {v4, v5, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v2, v1}, Landroid/widget/VideoView;->setFocusable(Z)V

    .line 112
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 113
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 114
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 115
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    .line 116
    return-void
.end method

.method notice(Ljava/lang/String;I)V
    .locals 3

    .line 136
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->fade:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    if-lez p2, :cond_1

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->fade:Ljava/lang/Runnable;

    int-to-long v1, p2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method now()I
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    :goto_0
    return v0
.end method

.method public onBackPressed()V
    .locals 2

    .line 103
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getRequestedOrientation()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->rotate()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->finish()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 74
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v1, "path"

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v6, v1

    .line 75
    const/4 v7, 0x0

    if-eqz v6, :cond_3

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 76
    :cond_1
    if-eqz p1, :cond_2

    const-string v1, "ms"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    const-string v1, "run"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    const-string v1, "rate"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    const-string v1, "lock"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    .line 77
    :cond_2
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 78
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->setContentView(Landroid/view/View;)V

    .line 79
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    const/4 v4, -0x1

    const/16 v5, 0x11

    const/4 v3, -0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 80
    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v3, -0x50000000

    filled-new-array {v3, v7}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    const/16 v8, 0x10

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/16 v9, 0xc

    invoke-virtual {p0, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v7, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    const/4 v4, -0x2

    const/16 v5, 0x30

    const/4 v3, -0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 81
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda8;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u8fd4\u56de"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    const/16 v0, 0xf

    const-string v10, ""

    invoke-virtual {p0, v10, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    const v1, 0x800013

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->flex(Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-virtual {p0, v10, v9}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->counter:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->counter:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    const/4 v11, 0x1

    invoke-virtual {p0, v11}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v3, -0x30000000

    filled-new-array {v3, v7}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v7, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    const/16 v5, 0x50

    const/4 v3, -0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 83
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const/16 v1, -0x7f56

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const/4 v12, -0x1

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, v7}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const/16 v2, 0x28

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 84
    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    const/16 v2, 0x2e

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v0, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {p0, v10, v9}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->flex(Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda11;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u500d\u901f"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/ache/replay/PlayerActivity;->speed:Landroid/widget/TextView;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda12;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u7247\u6bb5"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda13;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u65cb\u8f6c"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    .line 85
    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/16 v5, 0x11

    const/4 v3, -0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda14;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u4e0a\u4e00\u6bb5"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->prev:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda15;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u540e\u900010\u79d2"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda16;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u64ad\u653e"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->play:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda17;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u524d\u8fdb10\u79d2"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda18;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u4e0b\u4e00\u6bb5"

    invoke-virtual {p0, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->next:Lcom/ache/replay/PlayerActivity$Icon;

    .line 86
    invoke-virtual {p0, v11}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    const v1, -0x25efede6

    const/16 v11, 0x8

    invoke-virtual {p0, v1, v11}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    const/16 v2, 0x76

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x42

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {p0, v10, v9}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    const/16 v7, 0x14

    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    const/16 v5, 0x53

    const/4 v3, -0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 87
    const/16 v0, 0xd

    invoke-virtual {p0, v10, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const v1, -0x77efefe5

    invoke-virtual {p0, v1, v7}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const/4 v4, -0x2

    const/16 v5, 0x31

    const/4 v3, -0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda19;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/4 v4, -0x1

    const/16 v5, 0x11

    const/4 v3, -0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v11}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda9;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 90
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->setupGestures()V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->load()V

    .line 91
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda10;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 94
    return-void

    .line 75
    :cond_3
    :goto_1
    const-string v0, "\u7247\u6bb5\u6587\u4ef6\u4e0d\u5b58\u5728\uff0c\u53ef\u80fd\u5df2\u5bfc\u51fa\u5230\u76f8\u518c\u3002"

    invoke-static {p0, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 140
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->frames:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->release()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->endHold(Z)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->release()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 137
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->immersive()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->load()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 139
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "path"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ms"

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "run"

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "rate"

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string v0, "lock"

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 96
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->immersive()V

    :cond_0
    return-void
.end method

.method popup()V
    .locals 2

    .line 201
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    return-void
.end method

.method progress(I)V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " / "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method rateText(F)Ljava/lang/String;
    .locals 3

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    float-to-int v1, p1

    int-to-float v2, v1

    cmpl-float v2, p1, v2

    if-nez v2, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u00d7"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method rates()V
    .locals 11

    .line 202
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->popup()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const v2, -0xae4e4da

    const/16 v3, 0xf

    invoke-virtual {p0, v2, v3}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 203
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/16 v3, 0xa

    const/4 v4, 0x3

    if-ge v2, v4, :cond_3

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v6, v0

    :goto_1
    if-ge v6, v4, :cond_2

    .line 204
    sget-object v7, Lcom/ache/replay/PlayerActivity;->RATES:[F

    mul-int/lit8 v8, v2, 0x3

    add-int/2addr v8, v6

    aget v7, v7, v8

    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->rateText(F)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda25;

    invoke-direct {v9, p0, v7}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda25;-><init>(Lcom/ache/replay/PlayerActivity;F)V

    invoke-virtual {p0, v5, v8, v9}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v8

    .line 205
    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/16 v10, 0x38

    invoke-virtual {p0, v10}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-boolean v9, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz v9, :cond_0

    const/high16 v9, 0x40000000    # 2.0f

    goto :goto_2

    :cond_0
    iget v9, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    :goto_2
    cmpl-float v7, v7, v9

    if-nez v7, :cond_1

    const v7, 0x29ff80aa

    invoke-virtual {p0, v7, v3}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, -0x7f56

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 207
    :cond_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800055

    const/4 v4, -0x2

    invoke-direct {v0, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 208
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getTop()I

    move-result v5

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getTop()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    add-int/2addr v4, v3

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 209
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    iget v4, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    const/16 v5, 0xa0

    invoke-virtual {p0, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_4

    .line 210
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 212
    :cond_4
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    return-void
.end method

.method release()V
    .locals 3

    .line 108
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->revision:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->stopPlayback()V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    :cond_0
    return-void
.end method

.method requestPreview(I)V
    .locals 6

    .line 176
    iput p1, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    rem-int/lit16 v3, p1, 0x3e8

    div-int/lit8 v3, v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, ".%02d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x58

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 178
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-double v2, v2

    int-to-double v4, p1

    mul-double/2addr v2, v4

    const/4 p1, 0x1

    iget v4, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-double v4, p1

    div-double/2addr v2, v4

    double-to-int p1, v2

    add-int/2addr v1, p1

    .line 179
    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p1

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    const/16 v3, 0x7f

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    sub-int/2addr v2, v3

    const/16 v3, 0x3d

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->previewBusy:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->decodePreview()V

    .line 181
    :cond_0
    return-void
.end method

.method rotate()V
    .locals 1

    .line 102
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    :goto_0
    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method row(Z)Landroid/widget/LinearLayout;
    .locals 1

    .line 50
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method setupGestures()V
    .locals 2

    .line 142
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/ache/replay/PlayerActivity$2;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$2;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->gestures:Landroid/view/GestureDetector;

    .line 153
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda7;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 159
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    new-instance v1, Lcom/ache/replay/PlayerActivity$3;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$3;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 164
    return-void
.end method

.method show()V
    .locals 4

    .line 134
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc80

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method skip(I)V
    .locals 6

    .line 130
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ache/replay/PlayerActivity;->lastSkip:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1c2

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->position:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v2

    :goto_0
    add-int/2addr v2, p1

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    iput-wide v0, p0, Lcom/ache/replay/PlayerActivity;->lastSkip:J

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2bc

    invoke-virtual {p0, p1, v0}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method switchClip(I)V
    .locals 1

    .line 107
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    iput p1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->load()V

    :cond_2
    :goto_0
    return-void
.end method

.method sync()V
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->play:Lcom/ache/replay/PlayerActivity$Icon;

    invoke-virtual {v0}, Lcom/ache/replay/PlayerActivity$Icon;->invalidate()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->play:Lcom/ache/replay/PlayerActivity$Icon;

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v1, :cond_0

    const-string v1, "\u6682\u505c"

    goto :goto_0

    :cond_0
    const-string v1, "\u64ad\u653e"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ache/replay/PlayerActivity$Icon;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->speed:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz v1, :cond_1

    const-string v1, "2\u00d7"

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2

    const-string v1, "\u500d\u901f"

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->rateText(F)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->speed:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    if-eqz v1, :cond_3

    const/16 v1, -0x7f56

    goto :goto_2

    :cond_3
    const/4 v1, -0x1

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setKeepScreenOn(Z)V

    return-void
.end method

.method text(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 51
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object v0
.end method

.method toggle()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->load()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    if-lt v0, v2, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    :cond_1
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method wide()Z
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
