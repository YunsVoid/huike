.class public Lcom/ache/replay/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/PlayerActivity$Icon;,
        Lcom/ache/replay/PlayerActivity$ClipAdapter;,
        Lcom/ache/replay/PlayerActivity$Info;,
        Lcom/ache/replay/PlayerActivity$ClipCard;
    }
.end annotation


# static fields
.field public static final EXTRA_PATH:Ljava/lang/String; = "path"

.field static final F:I = -0x1

.field static final PANEL:I = -0xe7e6dd

.field static final PANEL_DIM:F = 0.48f

.field static final PANEL_RADIUS:I = 0x16

.field static final PINK:I = -0x7f56

.field static final RATES:[F

.field static final SECONDARY:I = -0x36372d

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

.field cancellingSeek:Z

.field clipGrid:Landroid/widget/ListView;

.field clock:Landroid/widget/TextView;

.field controls:Landroid/widget/FrameLayout;

.field counter:Landroid/widget/TextView;

.field volatile dead:Z

.field final decodeNext:Ljava/lang/Runnable;

.field decodeScheduled:Z

.field deleteDialog:Landroid/app/Dialog;

.field deletedClip:Z

.field desired:I

.field displayedPreview:Landroid/graphics/Bitmap;

.field downX:F

.field downY:F

.field drag:Z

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

.field preview:Landroid/widget/FrameLayout;

.field final previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

.field previewTime:Landroid/widget/TextView;

.field rate:F

.field resumeAfterDrag:Z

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

.field warmPreview:Landroid/graphics/Bitmap;

.field wasRunning:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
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

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    .line 35
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    .line 36
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->frames:Ljava/util/concurrent/ExecutorService;

    .line 37
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    .line 38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->pending:Ljava/util/HashSet;

    .line 50
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    .line 54
    new-instance v0, Lcom/ache/replay/PlayerPreviewQueue;

    invoke-direct {v0}, Lcom/ache/replay/PlayerPreviewQueue;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    .line 58
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    .line 255
    new-instance v0, Lcom/ache/replay/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$2;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->tick:Ljava/lang/Runnable;

    .line 256
    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda6;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    .line 258
    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda7;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->fade:Ljava/lang/Runnable;

    .line 345
    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda8;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->decodeNext:Ljava/lang/Runnable;

    return-void
.end method

.method static frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;
    .locals 6

    .line 381
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 382
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 383
    :cond_1
    int-to-float p1, p4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_2

    return-object p0

    .line 384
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

    .line 72
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$deleteCurrent$16(Ljava/io/File;)Z
    .locals 0

    .line 220
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$dialogButton$15(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 201
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$icon$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 75
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$onCreate$8(Ljava/io/File;)Z
    .locals 1

    .line 132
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

    .line 133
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

    .line 379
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

    .line 72
    const/16 v0, 0xe

    invoke-virtual {p0, p2, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->feedback()Landroid/graphics/drawable/RippleDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p3, 0x32

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, p2, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-object p2
.end method

.method add(Landroid/widget/FrameLayout;Landroid/view/View;III)V
    .locals 1

    .line 74
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p3, p4, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method apply()V
    .locals 4

    .line 242
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz v0, :cond_3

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

    .line 243
    :goto_1
    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-nez v1, :cond_2

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    return-void

    .line 244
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

    .line 245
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

    .line 246
    :goto_3
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 247
    :cond_3
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    .line 248
    return-void
.end method

.method bg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 63
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method clipText(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 463
    invoke-virtual {p0, p1, p2}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p1

    const p2, 0x800013

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p1
.end method

.method clips()V
    .locals 15

    .line 401
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->popup()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const v2, 0x42f4cccc    # 122.399994f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 402
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v1

    .line 403
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 404
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v3

    .line 405
    if-eqz v3, :cond_0

    .line 406
    invoke-virtual {v3}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v5

    .line 407
    invoke-virtual {v3}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v6

    invoke-virtual {v3}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v7

    .line 406
    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 408
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_0

    .line 409
    invoke-virtual {v3}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v3

    .line 410
    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, v3, Landroid/graphics/Insets;->left:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, v2, Landroid/graphics/Rect;->top:I

    iget v6, v2, Landroid/graphics/Rect;->right:I

    iget v7, v3, Landroid/graphics/Insets;->right:I

    .line 411
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 410
    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 414
    :cond_0
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    iget v4, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    iget v4, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v4

    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    sub-int/2addr v3, v5

    .line 415
    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    iget v6, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v6

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    sub-int/2addr v5, v6

    .line 416
    if-lez v3, :cond_5

    if-gtz v5, :cond_1

    goto/16 :goto_3

    .line 417
    :cond_1
    if-eqz v1, :cond_2

    .line 418
    const/16 v6, 0x118

    invoke-virtual {p0, v6}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xd0

    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v7

    int-to-float v8, v3

    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_0

    :cond_2
    const/16 v6, 0x1e0

    invoke-virtual {p0, v6}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    .line 417
    :goto_0
    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 419
    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const/16 v6, 0x78

    invoke-virtual {p0, v6}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v6

    div-int/lit8 v7, v5, 0x3

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 420
    :goto_1
    new-instance v6, Lcom/ache/replay/PlayerActivity$5;

    invoke-direct {v6, p0, p0, v5, v1}, Lcom/ache/replay/PlayerActivity$5;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;IZ)V

    .line 440
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 441
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->panelBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 442
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_4

    const/16 v1, 0x35

    goto :goto_2

    :cond_4
    const/16 v1, 0x51

    :goto_2
    const/4 v7, -0x2

    invoke-direct {v5, v3, v7, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 443
    iget v1, v2, Landroid/graphics/Rect;->left:I

    const/16 v8, 0x8

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v9

    add-int/2addr v1, v9

    iget v9, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    add-int/2addr v9, v10

    iget v10, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v11

    add-int/2addr v10, v11

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v11

    add-int/2addr v2, v11

    invoke-virtual {v5, v1, v9, v10, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 444
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v6, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    const/4 v9, 0x2

    invoke-virtual {p0, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v11

    invoke-virtual {p0, v9}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v5, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 447
    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v5

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v1, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    const-string v10, "\u7247\u6bb5"

    const/16 v12, 0x12

    const/4 v13, -0x1

    invoke-virtual {p0, v10, v12, v13}, Lcom/ache/replay/PlayerActivity;->clipText(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const/4 v12, 0x0

    invoke-virtual {v10, v12, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v5, v10, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 449
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget v12, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/2addr v12, v0

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " / "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v12, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0xc

    const v14, -0x36372d

    invoke-virtual {p0, v10, v12, v14}, Lcom/ache/replay/PlayerActivity;->clipText(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v5, v10, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 450
    new-instance v5, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda23;

    invoke-direct {v5, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda23;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v10, "\u00d7"

    invoke-virtual {p0, v2, v10, v5}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v10, 0x41c00000    # 24.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v10, "\u5173\u95ed\u7247\u6bb5\u5217\u8868"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 451
    invoke-virtual {v6, v2, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 452
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v5, -0xcdccbf

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v6, v2, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 454
    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    div-int/2addr v3, v9

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 455
    new-instance v4, Landroid/widget/ListView;

    invoke-direct {v4, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    const/4 v5, 0x6

    invoke-virtual {p0, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 456
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    invoke-virtual {v4, v0}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 457
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v10

    invoke-virtual {p0, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v8

    invoke-virtual {p0, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v10, v8, v5}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 458
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    new-instance v4, Lcom/ache/replay/PlayerActivity$ClipAdapter;

    invoke-direct {v4, p0, v3, v2}, Lcom/ache/replay/PlayerActivity$ClipAdapter;-><init>(Lcom/ache/replay/PlayerActivity;II)V

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 460
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

    iget v2, p0, Lcom/ache/replay/PlayerActivity;->index:I

    div-int/2addr v2, v9

    invoke-virtual {v0, v2, v1}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 461
    return-void

    .line 416
    :cond_5
    :goto_3
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    return-void
.end method

.method confirmDelete()V
    .locals 16

    .line 154
    move-object/from16 v6, p0

    iget-boolean v0, v6, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_2

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    if-nez v0, :cond_2

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 155
    :cond_0
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, v6, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/io/File;

    .line 156
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, v6}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 158
    iput-object v8, v6, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    .line 159
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 160
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v6, v9}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v6, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-virtual {v6, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    const/16 v5, 0xa

    invoke-virtual {v6, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, v2, v4, v1, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 162
    const/4 v1, -0x1

    const/4 v11, -0x2

    invoke-virtual {v10, v0, v1, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;II)V

    .line 163
    const-string v2, "\u5220\u9664\u5f53\u524d\u89c6\u9891\uff1f"

    const/4 v4, 0x3

    invoke-virtual {v6, v2, v3, v1, v4}, Lcom/ache/replay/PlayerActivity;->dialogText(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 164
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, v2, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Lcom/ache/replay/PlayerActivity;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v6, v7}, Lcom/ache/replay/PlayerActivity;->date(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    const/4 v12, 0x2

    invoke-virtual {v6, v2, v3, v1, v12}, Lcom/ache/replay/PlayerActivity;->dialogText(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 166
    invoke-virtual {v6, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v2, v14, v13, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 167
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/16 v13, 0xc

    const v15, -0x36372d

    invoke-virtual {v6, v2, v13, v15, v12}, Lcom/ache/replay/PlayerActivity;->dialogText(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 168
    const-string v2, "\u5220\u9664\u540e\u65e0\u6cd5\u6062\u590d\u3002"

    const/16 v13, -0x443c

    invoke-virtual {v6, v2, v3, v13, v4}, Lcom/ache/replay/PlayerActivity;->dialogText(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 169
    const/16 v3, 0x8

    invoke-virtual {v6, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v14, v3, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 170
    invoke-virtual {v6, v14}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v13

    invoke-virtual {v6, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v13, v14, v2, v14, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v13, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 171
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda31;

    invoke-direct {v5, v8}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda31;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u53d6\u6d88"

    const v3, -0x141d13

    const v4, -0xdae2d7

    move-object/from16 v0, p0

    move-object v1, v13

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->dialogButton(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/Runnable;)V

    .line 172
    new-instance v5, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda32;

    invoke-direct {v5, v6, v8, v7}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda32;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/app/Dialog;Ljava/io/File;)V

    const-string v2, "\u5220\u9664"

    const v3, -0xb3dbd3

    const/16 v4, -0x3c34

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->dialogButton(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/Runnable;)V

    .line 173
    invoke-virtual {v8, v10}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 174
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 175
    const/high16 v1, 0x41b00000    # 22.0f

    const v2, -0xde7e6dd

    invoke-static {v6, v1, v2}, Lcom/ache/replay/Hos4;->liquid(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 176
    invoke-virtual {v0, v12}, Landroid/view/Window;->addFlags(I)V

    const v1, 0x3ef5c28f    # 0.48f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 177
    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v6, v1}, Lcom/ache/replay/PlayerActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 178
    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, v6, v8, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda33;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/app/Dialog;Landroid/view/Window;)V

    .line 183
    new-instance v3, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;

    invoke-direct {v3, v6, v1, v2}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda34;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/view/WindowManager;Ljava/util/function/Consumer;)V

    invoke-virtual {v8, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 187
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 188
    const/16 v3, 0x148

    invoke-virtual {v6, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    iget-object v4, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    const/16 v5, 0x20

    invoke-virtual {v6, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v0, v3, v11}, Landroid/view/Window;->setLayout(II)V

    .line 189
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v0, v3, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Landroid/view/WindowManager;->addCrossWindowBlurEnabledListener(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 190
    :cond_1
    return-void

    .line 154
    :cond_2
    :goto_0
    return-void
.end method

.method date(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 150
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
    .locals 10

    .line 358
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ache/replay/PlayerPreviewQueue;->take(J)Lcom/ache/replay/PlayerPreviewQueue$Request;

    move-result-object v6

    .line 359
    if-nez v6, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->schedulePreview()V

    return-void

    .line 360
    :cond_0
    iget v9, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    const/16 v0, 0x140

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x280

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 361
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    .line 362
    xor-int/lit8 v7, v0, 0x1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/io/File;

    .line 363
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->frames:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;Lcom/ache/replay/PlayerPreviewQueue$Request;ZII)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 378
    return-void
.end method

.method deleteCurrent(Ljava/io/File;)V
    .locals 4

    .line 208
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 210
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_1

    move v2, v0

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v2

    move v2, v1

    .line 211
    :goto_0
    if-nez v2, :cond_2

    const-string p1, "\u5220\u9664\u5931\u8d25\uff0c\u7247\u6bb5\u4ecd\u4fdd\u7559\u5728\u5217\u8868\u4e2d"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 212
    :cond_2
    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->deletedClip:Z

    .line 213
    const/4 v2, -0x1

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->setResult(I)V

    .line 214
    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    .line 215
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->release()V

    .line 216
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v2, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    nop

    .line 218
    move p1, v1

    move v2, p1

    :goto_1
    iget v3, p0, Lcom/ache/replay/PlayerActivity;->index:I

    if-ge p1, v3, :cond_4

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 219
    :cond_4
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v3, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 220
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    new-instance v3, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 221
    const-string p1, "\u5df2\u5220\u9664\u5f53\u524d\u89c6\u9891"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 222
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->finish()V

    return-void

    .line 223
    :cond_5
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    .line 224
    iput v1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    .line 225
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    .line 226
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->load()V

    .line 227
    return-void

    .line 208
    :cond_6
    :goto_2
    return-void
.end method

.method dialogButton(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/Runnable;)V
    .locals 8

    .line 197
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 198
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {v0, p4}, Landroid/widget/Button;->setTextColor(I)V

    const/16 p2, 0x30

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 199
    const/4 p2, 0x4

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p4

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p4, v1, p2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 200
    new-instance p2, Landroid/graphics/drawable/InsetDrawable;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const p4, 0x32ffffff

    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    const/16 v1, 0xe

    invoke-virtual {p0, p3, v1}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    const/4 v1, 0x0

    invoke-direct {v3, p4, p3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/4 p3, 0x7

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v7

    const/4 v4, 0x0

    move-object v2, p2

    invoke-direct/range {v2 .. v7}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 201
    new-instance p2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda24;

    invoke-direct {p2, p5}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda24;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 203
    const/16 p3, 0x40

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setMinWidth(I)V

    const p3, 0x800015

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lez p3, :cond_0

    const/16 p3, 0xa

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 205
    :cond_0
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    return-void
.end method

.method dialogText(Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 0

    .line 192
    invoke-virtual {p0, p1, p2, p3}, Lcom/ache/replay/PlayerActivity;->clipText(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 193
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 194
    return-object p1
.end method

.method dismiss()V
    .locals 3

    .line 386
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ache/replay/PlayerActivity;->clipGrid:Landroid/widget/ListView;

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

.method displayPreview(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 323
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->displayedPreview:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->layoutPreview()V

    .line 324
    return-void
.end method

.method dp(I)I
    .locals 1

    .line 59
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
    .locals 2

    .line 307
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    return-void

    .line 308
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->resetPreviewRequests()V

    .line 309
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->displayPreview(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 310
    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-nez p1, :cond_1

    goto :goto_0

    .line 312
    :cond_1
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->resumeAfterDrag:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-nez p1, :cond_2

    move v0, v1

    .line 313
    :cond_2
    iget p1, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->jump(I)V

    .line 314
    if-eqz v0, :cond_4

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    if-ge p1, v0, :cond_4

    iput-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    goto :goto_1

    .line 310
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->progress(I)V

    .line 316
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    .line 317
    return-void
.end method

.method endHold(Z)V
    .locals 3

    .line 299
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    .line 300
    const-string v1, ""

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->wasRunning:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0, v1, v0}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    goto :goto_0

    .line 301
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

    .line 302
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

    .line 303
    :cond_3
    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->wasRunning:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0, v1, v0}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    .line 304
    :goto_0
    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->armed:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    .line 305
    :cond_4
    return-void
.end method

.method feedback()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 71
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x45ffffff    # 8191.9995f

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, -0x1

    const/16 v3, 0xc

    invoke-virtual {p0, v2, v3}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method flex(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4

    .line 73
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

    .line 61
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

    .line 149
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

    .line 297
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

    .line 75
    new-instance v0, Lcom/ache/replay/PlayerActivity$Icon;

    invoke-direct {v0, p0, p2}, Lcom/ache/replay/PlayerActivity$Icon;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/lang/String;)V

    new-instance p2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda29;

    invoke-direct {p2, p3}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda29;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Lcom/ache/replay/PlayerActivity$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p2, 0x30

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p3

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p2

    invoke-virtual {p1, v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-object v0
.end method

.method immersive()V
    .locals 2

    .line 140
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method inspect(Ljava/io/File;)Lcom/ache/replay/PlayerActivity$Info;
    .locals 5

    .line 467
    new-instance v0, Lcom/ache/replay/PlayerActivity$Info;

    invoke-direct {v0}, Lcom/ache/replay/PlayerActivity$Info;-><init>()V

    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 468
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 p1, 0x9

    invoke-virtual {v1, p1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/ache/replay/PlayerActivity$Info;->duration:Ljava/lang/String;

    .line 469
    const/4 p1, 0x2

    const/16 v2, 0x104

    const-wide/16 v3, 0x0

    invoke-static {v1, v3, v4, p1, v2}, Lcom/ache/replay/PlayerActivity;->frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lcom/ache/replay/PlayerActivity$Info;->cover:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 470
    :catchall_0
    move-exception p1

    invoke-static {v1}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    throw p1

    :catch_0
    move-exception p1

    :goto_0
    invoke-static {v1}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    .line 471
    return-object v0
.end method

.method jump(I)V
    .locals 3

    .line 250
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

    .line 151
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

.method synthetic lambda$confirmDelete$12$com-ache-replay-PlayerActivity(Landroid/app/Dialog;Ljava/io/File;)V
    .locals 0

    .line 172
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->deleteCurrent(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$confirmDelete$13$com-ache-replay-PlayerActivity(Landroid/app/Dialog;Landroid/view/Window;Ljava/lang/Boolean;)V
    .locals 1

    .line 179
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 180
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, -0x26e7e6dd

    goto :goto_0

    :cond_1
    const p1, -0xde7e6dd

    :goto_0
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0, p1}, Lcom/ache/replay/Hos4;->liquid(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 181
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p1, v0, :cond_3

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x16

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p2, p1}, Landroid/view/Window;->setBackgroundBlurRadius(I)V

    .line 182
    :cond_3
    return-void
.end method

.method synthetic lambda$confirmDelete$14$com-ache-replay-PlayerActivity(Landroid/view/WindowManager;Ljava/util/function/Consumer;Landroid/content/DialogInterface;)V
    .locals 1

    .line 184
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p3, v0, :cond_0

    invoke-interface {p1, p2}, Landroid/view/WindowManager;->removeCrossWindowBlurEnabledListener(Ljava/util/function/Consumer;)V

    .line 185
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    .line 186
    :cond_1
    return-void
.end method

.method synthetic lambda$decodePreview$24$com-ache-replay-PlayerActivity(Lcom/ache/replay/PlayerPreviewQueue$Request;Landroid/graphics/Bitmap;IZ)V
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerPreviewQueue;->complete(Lcom/ache/replay/PlayerPreviewQueue$Request;)Z

    move-result p1

    .line 370
    if-eqz p2, :cond_2

    .line 371
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-ne p3, v0, :cond_0

    if-eqz p4, :cond_0

    iput-object p2, p0, Lcom/ache/replay/PlayerActivity;->warmPreview:Landroid/graphics/Bitmap;

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->displayedPreview:Landroid/graphics/Bitmap;

    if-nez p1, :cond_2

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->displayPreview(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 372
    :cond_0
    iget-boolean p4, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-nez p4, :cond_1

    iget p4, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-ne p3, p4, :cond_1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity;->displayPreview(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 373
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 375
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->schedulePreview()V

    .line 376
    return-void
.end method

.method synthetic lambda$decodePreview$25$com-ache-replay-PlayerActivity(Ljava/io/File;Lcom/ache/replay/PlayerPreviewQueue$Request;ZII)V
    .locals 6

    .line 364
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 365
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    iget p1, p2, Lcom/ache/replay/PlayerPreviewQueue$Request;->time:I

    int-to-long v1, p1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    .line 366
    if-eqz p3, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 365
    :goto_0
    invoke-static {v0, v1, v2, p1, p4}, Lcom/ache/replay/PlayerActivity;->frame(Landroid/media/MediaMetadataRetriever;JII)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 367
    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    throw p1

    :catch_0
    move-exception p1

    invoke-static {v0}, Lcom/ache/replay/PlayerActivity;->releaseReader(Landroid/media/MediaMetadataRetriever;)V

    const/4 p1, 0x0

    :goto_1
    move-object v3, p1

    .line 368
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance p4, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;

    move-object v0, p4

    move-object v1, p0

    move-object v2, p2

    move v4, p5

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda30;-><init>(Lcom/ache/replay/PlayerActivity;Lcom/ache/replay/PlayerPreviewQueue$Request;Landroid/graphics/Bitmap;IZ)V

    invoke-virtual {p1, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    return-void
.end method

.method synthetic lambda$load$17$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;)V
    .locals 1

    .line 235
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

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    if-lez p1, :cond_3

    iget p1, p0, Lcom/ache/replay/PlayerActivity;->position:I

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->queuePreview(I)V

    :cond_3
    return-void
.end method

.method synthetic lambda$load$18$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;)V
    .locals 0

    .line 236
    iget p2, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    if-eq p1, p2, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    iget p2, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    iput p2, p0, Lcom/ache/replay/PlayerActivity;->position:I

    iget-boolean p2, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez p2, :cond_1

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->holding:Z

    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    return-void
.end method

.method synthetic lambda$load$19$com-ache-replay-PlayerActivity(ILandroid/media/MediaPlayer;II)Z
    .locals 0

    .line 237
    iget p2, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    const/4 p3, 0x1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    invoke-virtual {p0, p3}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    iget-object p2, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->show()V

    const-string p1, "\u65e0\u6cd5\u64ad\u653e\u6b64\u7247\u6bb5\uff0c\u5f55\u5236\u53ef\u80fd\u66fe\u4e2d\u65ad"

    const/16 p2, 0xa28

    invoke-virtual {p0, p1, p2}, Lcom/ache/replay/PlayerActivity;->notice(Ljava/lang/String;I)V

    :cond_0
    return p3
.end method

.method synthetic lambda$new$20$com-ache-replay-PlayerActivity()V
    .locals 2

    .line 256
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$21$com-ache-replay-PlayerActivity()V
    .locals 3

    .line 258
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

.method synthetic lambda$new$23$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 345
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->decodeScheduled:Z

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->decodePreview()V

    return-void
.end method

.method synthetic lambda$onCreate$10$com-ache-replay-PlayerActivity([Ljava/io/File;)V
    .locals 6

    .line 134
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 136
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 137
    :cond_2
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 138
    :cond_3
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->index:I

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->labels()V

    iget-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->drawer:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->clips()V

    :cond_4
    return-void

    .line 134
    :cond_5
    :goto_1
    return-void
.end method

.method synthetic lambda$onCreate$11$com-ache-replay-PlayerActivity(Ljava/io/File;)V
    .locals 6

    .line 132
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    new-instance v0, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda25;-><init>()V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 133
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda26;-><init>(Ljava/util/Map;)V

    invoke-static {p1, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 134
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda27;-><init>(Lcom/ache/replay/PlayerActivity;[Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 138
    return-void
.end method

.method synthetic lambda$onCreate$2$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 119
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 119
    const/16 v0, -0x2710

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->skip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 119
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->skip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-ache-replay-PlayerActivity()V
    .locals 1

    .line 119
    iget v0, p0, Lcom/ache/replay/PlayerActivity;->index:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->switchClip(I)V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-ache-replay-PlayerActivity(Landroid/view/View;)V
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$7$com-ache-replay-PlayerActivity(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 130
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

.method synthetic lambda$rates$26$com-ache-replay-PlayerActivity(F)V
    .locals 1

    .line 390
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->locked:Z

    iput p1, p0, Lcom/ache/replay/PlayerActivity;->rate:F

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->dismiss()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->apply()V

    return-void
.end method

.method synthetic lambda$setupGestures$22$com-ache-replay-PlayerActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 277
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 278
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

    .line 279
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

    .line 280
    :cond_4
    return v2
.end method

.method layoutControls()V
    .locals 8

    .line 143
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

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
    const/16 v3, 0x6c

    invoke-virtual {p0, v3}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    :goto_1
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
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

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    sub-int/2addr v3, v5

    const/4 v5, 0x5

    div-int/2addr v3, v5

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_3
    if-ge v2, v5, :cond_5

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v7, 0x2

    if-ne v2, v7, :cond_4

    invoke-virtual {p0, v4}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v7

    add-int/2addr v7, v1

    goto :goto_4

    :cond_4
    move v7, v1

    :goto_4
    iput v7, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 145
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

    .line 146
    return-void
.end method

.method layoutPreview()V
    .locals 10

    .line 326
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->drag:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->displayedPreview:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 327
    :cond_0
    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v0

    .line 328
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getTop()I

    move-result v2

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v3

    sub-int/2addr v2, v3

    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v2, v3

    .line 329
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->displayedPreview:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->displayedPreview:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 330
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->wide()Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x140

    goto :goto_0

    :cond_1
    const/16 v5, 0x110

    :goto_0
    invoke-virtual {p0, v5}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v5

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    sub-int/2addr v6, v3

    int-to-float v2, v2

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 331
    if-gtz v2, :cond_2

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void

    .line 332
    :cond_2
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 333
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getTop()I

    move-result v5

    sub-int/2addr v3, v5

    add-int/2addr v3, v0

    .line 334
    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v5

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v6}, Landroid/widget/SeekBar;->getLeft()I

    move-result v6

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v6}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v6

    add-int/2addr v5, v6

    .line 335
    iget v6, p0, Lcom/ache/replay/PlayerActivity;->desired:I

    int-to-float v6, v6

    iget v7, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    const/4 v8, 0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 336
    iget-object v7, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v7}, Landroid/widget/SeekBar;->getLayoutDirection()I

    move-result v7

    if-ne v7, v8, :cond_3

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v6, v7, v6

    .line 337
    :cond_3
    iget-object v7, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v7}, Landroid/widget/SeekBar;->getWidth()I

    move-result v7

    iget-object v9, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v9}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v9

    sub-int/2addr v7, v9

    iget-object v9, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v9}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v9

    sub-int/2addr v7, v9

    int-to-float v7, v7

    mul-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v5, v6

    .line 338
    int-to-float v6, v2

    div-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 339
    iget v6, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v6, v2, :cond_4

    iget v6, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v6, v4, :cond_4

    iget v6, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v6, v3, :cond_5

    .line 340
    :cond_4
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    :cond_5
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    sub-int/2addr v3, v0

    sub-int/2addr v3, v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    .line 343
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 344
    return-void

    .line 326
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method load()V
    .locals 7

    .line 233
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

    .line 234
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

    .line 235
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 236
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 237
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ache/replay/PlayerActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 238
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

    .line 239
    return-void
.end method

.method notice(Ljava/lang/String;I)V
    .locals 3

    .line 259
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

    .line 249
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

    .line 148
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
    .locals 16

    .line 103
    move-object/from16 v6, p0

    move-object/from16 v0, p1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v1, "path"

    if-nez v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v7, v1

    .line 104
    const/4 v8, 0x0

    if-eqz v7, :cond_3

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 105
    :cond_1
    const/4 v9, -0x1

    if-eqz v0, :cond_2

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/ache/replay/PlayerActivity;->position:I

    const-string v1, "run"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v6, Lcom/ache/replay/PlayerActivity;->running:Z

    const-string v1, "rate"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v6, Lcom/ache/replay/PlayerActivity;->rate:F

    const-string v1, "lock"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v6, Lcom/ache/replay/PlayerActivity;->locked:Z

    const-string v1, "deletedClip"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v6, Lcom/ache/replay/PlayerActivity;->deletedClip:Z

    iget-boolean v0, v6, Lcom/ache/replay/PlayerActivity;->deletedClip:Z

    if-eqz v0, :cond_2

    invoke-virtual {v6, v9}, Lcom/ache/replay/PlayerActivity;->setResult(I)V

    .line 106
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 107
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0}, Lcom/ache/replay/PlayerActivity;->setContentView(Landroid/view/View;)V

    .line 108
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    const/4 v4, -0x1

    const/16 v5, 0x11

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 109
    invoke-virtual {v6, v8}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v3, -0x50000000

    filled-new-array {v3, v8}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    const/4 v10, 0x6

    invoke-virtual {v6, v10}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    const/16 v11, 0x10

    invoke-virtual {v6, v11}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/16 v12, 0xc

    invoke-virtual {v6, v12}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v8, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    const/4 v4, -0x2

    const/16 v5, 0x30

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 110
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda10;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u8fd4\u56de"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    const/16 v0, 0xf

    const-string v13, ""

    invoke-virtual {v6, v13, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    const v1, 0x800013

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v6, v0, v1}, Lcom/ache/replay/PlayerActivity;->flex(Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-virtual {v6, v13, v12}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->counter:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->counter:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->top:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda14;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u5220\u9664\u5f53\u524d\u89c6\u9891"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    .line 111
    const/4 v14, 0x1

    invoke-virtual {v6, v14}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v3, -0x30000000

    filled-new-array {v3, v8}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v12}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v6, v12}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    const/4 v15, 0x5

    invoke-virtual {v6, v15}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v8, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    const/16 v5, 0x50

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 112
    new-instance v0, Lcom/ache/replay/PlayerActivity$1;

    invoke-direct {v0, v6, v6}, Lcom/ache/replay/PlayerActivity$1;-><init>(Lcom/ache/replay/PlayerActivity;Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    .line 117
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const-string v1, "\u64ad\u653e\u8fdb\u5ea6"

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const/16 v5, -0x7f56

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, v8}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    const/16 v2, 0x30

    invoke-virtual {v6, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 118
    invoke-virtual {v6, v8}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v0, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {v6, v13, v12}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v0, v1}, Lcom/ache/replay/PlayerActivity;->flex(Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda15;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u500d\u901f"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/ache/replay/PlayerActivity;->speed:Landroid/widget/TextView;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda16;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u7247\u6bb5"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda17;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u65cb\u8f6c"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    .line 119
    invoke-virtual {v6, v8}, Lcom/ache/replay/PlayerActivity;->row(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->controls:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/16 v9, 0x11

    const/4 v3, -0x2

    move-object/from16 v0, p0

    move v11, v5

    move v5, v9

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda18;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u4e0a\u4e00\u6bb5"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->prev:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda19;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u540e\u900010\u79d2"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda20;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u64ad\u653e"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->play:Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda21;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u524d\u8fdb10\u79d2"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda22;-><init>(Lcom/ache/replay/PlayerActivity;)V

    const-string v2, "\u4e0b\u4e00\u6bb5"

    invoke-virtual {v6, v0, v2, v1}, Lcom/ache/replay/PlayerActivity;->icon(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ache/replay/PlayerActivity$Icon;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->next:Lcom/ache/replay/PlayerActivity$Icon;

    .line 120
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v8, v12}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v14}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 121
    invoke-virtual {v6, v8, v12}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v14}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 123
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->thumb:Landroid/widget/ImageView;

    const/4 v4, -0x1

    const/16 v5, 0x11

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    .line 124
    const/16 v0, 0xb

    invoke-virtual {v6, v13, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    invoke-virtual {v6, v15}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {v6, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v6, v15}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    const/high16 v1, -0x48000000

    invoke-virtual {v6, v1, v10}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800055

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 126
    invoke-virtual {v6, v15}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v15}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->previewTime:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    const/4 v4, -0x2

    const/16 v5, 0x53

    const/4 v3, -0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->preview:Landroid/widget/FrameLayout;

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 128
    const/16 v0, 0xd

    invoke-virtual {v6, v13, v0}, Lcom/ache/replay/PlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const v1, -0x77efefe5

    const/16 v2, 0x14

    invoke-virtual {v6, v1, v2}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v6, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v6, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v6, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v6, v8}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    const/4 v4, -0x2

    const/16 v5, 0x31

    const/4 v3, -0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 129
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda11;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    const/4 v4, -0x1

    const/16 v5, 0x11

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ache/replay/PlayerActivity;->add(Landroid/widget/FrameLayout;Landroid/view/View;III)V

    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 130
    iget-object v0, v6, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, v6}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda12;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 131
    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->setupGestures()V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->load()V

    .line 132
    iget-object v1, v6, Lcom/ache/replay/PlayerActivity;->scans:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, v6, v0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda13;-><init>(Lcom/ache/replay/PlayerActivity;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 139
    return-void

    .line 104
    :cond_3
    :goto_1
    const-string v0, "\u7247\u6bb5\u6587\u4ef6\u4e0d\u5b58\u5728\uff0c\u53ef\u80fd\u5df2\u5bfc\u51fa\u5230\u76f8\u518c\u3002"

    invoke-static {v6, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual/range {p0 .. p0}, Lcom/ache/replay/PlayerActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 263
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

    .line 261
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->foreground:Z

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->deleteDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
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

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->now()I

    move-result v0

    iput v0, p0, Lcom/ache/replay/PlayerActivity;->position:I

    :cond_1
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->release()V

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->sync()V

    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 260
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

    .line 262
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->files:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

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

    const-string v0, "deletedClip"

    iget-boolean v1, p0, Lcom/ache/replay/PlayerActivity;->deletedClip:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 141
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->immersive()V

    :cond_0
    return-void
.end method

.method panelBackground()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 65
    const v0, -0xe7e6dd

    const/16 v1, 0x16

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 66
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v2, 0x37ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 67
    return-object v0
.end method

.method popup()V
    .locals 2

    .line 387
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

    .line 251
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

.method queuePreview(I)V
    .locals 3

    .line 350
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->duration:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x64

    mul-int/lit8 p1, p1, 0x64

    invoke-virtual {v0, p1}, Lcom/ache/replay/PlayerPreviewQueue;->offer(I)V

    .line 351
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->schedulePreview()V

    .line 352
    return-void
.end method

.method rateText(F)Ljava/lang/String;
    .locals 3

    .line 62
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

    .line 388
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

    .line 389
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

    .line 390
    sget-object v7, Lcom/ache/replay/PlayerActivity;->RATES:[F

    mul-int/lit8 v8, v2, 0x3

    add-int/2addr v8, v6

    aget v7, v7, v8

    invoke-virtual {p0, v7}, Lcom/ache/replay/PlayerActivity;->rateText(F)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda28;

    invoke-direct {v9, p0, v7}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda28;-><init>(Lcom/ache/replay/PlayerActivity;F)V

    invoke-virtual {p0, v5, v8, v9}, Lcom/ache/replay/PlayerActivity;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v8

    .line 391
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

    .line 389
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 393
    :cond_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800055

    const/4 v4, -0x2

    invoke-direct {v0, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v4

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 394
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

    .line 395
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

    .line 396
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->keys:Landroid/widget/LinearLayout;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p0, v2}, Lcom/ache/replay/PlayerActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 398
    :cond_4
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->modal:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    return-void
.end method

.method release()V
    .locals 3

    .line 229
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->endDrag(Z)V

    iget v1, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ache/replay/PlayerActivity;->epoch:I

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->resetPreviewRequests()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->warmPreview:Landroid/graphics/Bitmap;

    .line 230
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

    .line 231
    :cond_0
    return-void
.end method

.method requestPreview(I)V
    .locals 5

    .line 319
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

    .line 320
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->layoutPreview()V

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity;->queuePreview(I)V

    .line 321
    return-void
.end method

.method resetPreviewRequests()V
    .locals 2

    .line 347
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    invoke-virtual {v0}, Lcom/ache/replay/PlayerPreviewQueue;->reset()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->decodeNext:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->decodeScheduled:Z

    .line 348
    return-void
.end method

.method rotate()V
    .locals 1

    .line 147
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

    .line 69
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method schedulePreview()V
    .locals 4

    .line 354
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->previewQueue:Lcom/ache/replay/PlayerPreviewQueue;

    invoke-virtual {v0}, Lcom/ache/replay/PlayerPreviewQueue;->dueAt()J

    move-result-wide v0

    .line 355
    iget-boolean v2, p0, Lcom/ache/replay/PlayerActivity;->dead:Z

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/ache/replay/PlayerActivity;->decodeScheduled:Z

    if-nez v2, :cond_0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->decodeNext:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->decodeScheduled:Z

    .line 356
    :cond_0
    return-void
.end method

.method setupGestures()V
    .locals 2

    .line 265
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/ache/replay/PlayerActivity$3;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$3;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->gestures:Landroid/view/GestureDetector;

    .line 276
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->overlay:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$$ExternalSyntheticLambda9;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 282
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->seek:Landroid/widget/SeekBar;

    new-instance v1, Lcom/ache/replay/PlayerActivity$4;

    invoke-direct {v1, p0}, Lcom/ache/replay/PlayerActivity$4;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 296
    return-void
.end method

.method show()V
    .locals 4

    .line 257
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

    .line 253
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

    .line 152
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

    .line 240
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

    .line 70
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

    .line 252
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

    .line 60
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
