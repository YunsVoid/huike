.class public Lcom/ache/replay/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.java"


# static fields
.field public static final EXTRA_PATH:Ljava/lang/String; = "path"


# instance fields
.field private mBottomBar:Landroid/view/View;

.field private mControlsShown:Z

.field private mDragging:Z

.field private mPlayBtn:Landroid/widget/TextView;

.field private mSeek:Landroid/widget/SeekBar;

.field private mTime:Landroid/widget/TextView;

.field private mTitle:Landroid/widget/TextView;

.field private mTopBar:Landroid/view/View;

.field private mUi:Landroid/os/Handler;

.field private mVideo:Landroid/widget/VideoView;

.field private final tickRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 30
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->mDragging:Z

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->mControlsShown:Z

    .line 32
    new-instance v0, Lcom/ache/replay/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$1;-><init>(Lcom/ache/replay/PlayerActivity;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/PlayerActivity;)Landroid/widget/VideoView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ache/replay/PlayerActivity;)Landroid/widget/TextView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ache/replay/PlayerActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$302(Lcom/ache/replay/PlayerActivity;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/ache/replay/PlayerActivity;->mDragging:Z

    return p1
.end method

.method private buildBottomBar()Landroid/view/View;
    .locals 8

    .line 138
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 139
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 140
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v4, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 141
    const/high16 v1, 0x1a000000

    const v2, 0x22ffffff

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {p0, v4, v1, v2}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 144
    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 145
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    iput-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    .line 147
    const-string v5, "\u275a\u275a"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 150
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 152
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, -0x1

    invoke-static {p0, v6, v2, v5}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 154
    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const v7, 0x4479c000    # 999.0f

    invoke-static {v5, v7}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 155
    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/ache/replay/PlayerActivity$7;

    invoke-direct {v7, p0}, Lcom/ache/replay/PlayerActivity$7;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v5, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    .line 163
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v4, v2, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 164
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 165
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 166
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    invoke-direct {p0, v2}, Lcom/ache/replay/PlayerActivity;->tintSeek(Landroid/widget/SeekBar;)V

    .line 168
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 169
    iput-object v2, p0, Lcom/ache/replay/PlayerActivity;->mTime:Landroid/widget/TextView;

    .line 170
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 171
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->mTime:Landroid/widget/TextView;

    const v3, -0x655e56

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    iget-object v2, p0, Lcom/ache/replay/PlayerActivity;->mTime:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    new-instance v2, Lcom/ache/replay/PlayerActivity$8;

    invoke-direct {v2, p0}, Lcom/ache/replay/PlayerActivity$8;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 195
    invoke-static {p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    .line 196
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 197
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 198
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    return-object v0
.end method

.method private buildTopBar(Ljava/io/File;)Landroid/view/View;
    .locals 8

    .line 103
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 106
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    const/high16 v2, 0x1a000000

    const v3, 0x22ffffff

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v5, v2, v3}, Lcom/ache/replay/Hos4;->glass(Landroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v3, "\u2039 \u8fd4\u56de"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 113
    const v4, 0x4479c000    # 999.0f

    invoke-static {v2, v4}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 114
    new-instance v4, Lcom/ache/replay/PlayerActivity$6;

    invoke-direct {v4, p0}, Lcom/ache/replay/PlayerActivity$6;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    iput-object v2, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    .line 123
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/ache/replay/GameTag;->parseGame(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 125
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    const v2, -0x655e56

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 127
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 128
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 129
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTitle:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 131
    const-string v1, "      "

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 133
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    return-object v0
.end method

.method private fmt(I)Ljava/lang/String;
    .locals 2

    .line 275
    if-gez p1, :cond_0

    .line 276
    const/4 p1, 0x0

    .line 278
    :cond_0
    div-int/lit16 p1, p1, 0x3e8

    .line 279
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v1, p1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p1, p1, 0x3c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%d:%02d"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private tintSeek(Landroid/widget/SeekBar;)V
    .locals 2

    .line 204
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 205
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget v1, Lcom/ache/replay/Hos4;->ACCENT:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 207
    :cond_0
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 208
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget v0, Lcom/ache/replay/Hos4;->ACCENT:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    :cond_1
    goto :goto_0

    .line 210
    :catchall_0
    move-exception p1

    .line 212
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 43
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object p1, v0

    .line 44
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 49
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    .line 50
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 51
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 52
    new-instance v1, Landroid/widget/VideoView;

    invoke-direct {v1, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    .line 53
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 54
    const/16 v3, 0x11

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 55
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 57
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    new-instance v3, Lcom/ache/replay/PlayerActivity$2;

    invoke-direct {v3, p0}, Lcom/ache/replay/PlayerActivity$2;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/VideoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-direct {p0, p1}, Lcom/ache/replay/PlayerActivity;->buildTopBar(Ljava/io/File;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->mTopBar:Landroid/view/View;

    .line 64
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 65
    const/16 v3, 0x30

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 66
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->mTopBar:Landroid/view/View;

    invoke-virtual {v0, v3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    invoke-direct {p0}, Lcom/ache/replay/PlayerActivity;->buildBottomBar()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/ache/replay/PlayerActivity;->mBottomBar:Landroid/view/View;

    .line 68
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 69
    const/16 v1, 0x50

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 70
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->mBottomBar:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    invoke-virtual {p0, v0}, Lcom/ache/replay/PlayerActivity;->setContentView(Landroid/view/View;)V

    .line 72
    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 73
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    new-instance v0, Lcom/ache/replay/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$3;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 81
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    new-instance v0, Lcom/ache/replay/PlayerActivity$4;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$4;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 93
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    new-instance v0, Lcom/ache/replay/PlayerActivity$5;

    invoke-direct {v0, p0}, Lcom/ache/replay/PlayerActivity$5;-><init>(Lcom/ache/replay/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 100
    return-void

    .line 45
    :cond_2
    :goto_1
    const-string p1, "片段文件不存在，可能已导出到相册。"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 46
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->finish()V

    .line 47
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 323
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 324
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    .line 325
    if-eqz v0, :cond_0

    .line 326
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    .line 329
    if-eqz v0, :cond_1

    .line 331
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    goto :goto_0

    .line 332
    :catchall_0
    move-exception v0

    .line 335
    :cond_1
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 305
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 306
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    .line 307
    if-eqz v0, :cond_1

    .line 309
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    :cond_0
    goto :goto_0

    .line 312
    :catchall_0
    move-exception v0

    .line 315
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    .line 316
    if-eqz v0, :cond_2

    .line 317
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 319
    :cond_2
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 284
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 285
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    .line 286
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 288
    :try_start_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 290
    goto :goto_0

    .line 289
    :catchall_0
    move-exception v0

    .line 296
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    .line 297
    if-eqz v0, :cond_1

    .line 298
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 299
    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 301
    :cond_1
    return-void
.end method

.method public tick()V
    .locals 5

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 239
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    .line 240
    const-wide/16 v1, 0x190

    if-eqz v0, :cond_3

    iget-boolean v3, p0, Lcom/ache/replay/PlayerActivity;->mDragging:Z

    if-eqz v3, :cond_0

    goto :goto_0

    .line 247
    :cond_0
    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v0

    .line 248
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v3}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v3

    .line 249
    if-lez v0, :cond_1

    .line 250
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 251
    iget-object v4, p0, Lcom/ache/replay/PlayerActivity;->mSeek:Landroid/widget/SeekBar;

    invoke-virtual {v4, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 253
    :cond_1
    invoke-virtual {p0, v3, v0}, Lcom/ache/replay/PlayerActivity;->updateTimeText(II)V

    .line 254
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 255
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 257
    :cond_2
    return-void

    .line 241
    :cond_3
    :goto_0
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 244
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mUi:Landroid/os/Handler;

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 245
    return-void

    .line 242
    :cond_5
    :goto_1
    return-void
.end method

.method public toggleControls()V
    .locals 6

    .line 228
    iget-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->mControlsShown:Z

    .line 229
    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/ache/replay/PlayerActivity;->mControlsShown:Z

    .line 230
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 231
    :goto_0
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->mTopBar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0xb4

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 232
    iget-object v3, p0, Lcom/ache/replay/PlayerActivity;->mBottomBar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 233
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mTopBar:Landroid/view/View;

    iget-boolean v3, p0, Lcom/ache/replay/PlayerActivity;->mControlsShown:Z

    invoke-virtual {v0, v3}, Landroid/view/View;->setClickable(Z)V

    .line 234
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mTopBar:Landroid/view/View;

    iget-boolean v3, p0, Lcom/ache/replay/PlayerActivity;->mControlsShown:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    .line 235
    return-void
.end method

.method public togglePlay()V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 218
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const-string v1, "\u275a\u275a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity;->tick()V

    goto :goto_0

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    .line 222
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const-string v1, "\u25b6"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :goto_0
    return-void
.end method

.method public updateTime()V
    .locals 2

    .line 261
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/ache/replay/PlayerActivity;->updateTimeText(II)V

    .line 262
    return-void
.end method

.method public updateTimeText(II)V
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity;->mTime:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " / "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0, p2}, Lcom/ache/replay/PlayerActivity;->fmt(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mVideo:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 268
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const-string p2, "\u25b6"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity;->mPlayBtn:Landroid/widget/TextView;

    const-string p2, "\u275a\u275a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    :goto_0
    return-void
.end method
