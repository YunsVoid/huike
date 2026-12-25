.class final Lcom/ache/replay/AuthorQr;
.super Ljava/lang/Object;
.source "AuthorQr.java"


# static fields
.field private static final CHUNKS:[Ljava/lang/String;

.field private static sCache:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static bitmap()Landroid/graphics/Bitmap;
    .locals 6

    .line 34
    sget-object v0, Lcom/ache/replay/AuthorQr;->sCache:Landroid/graphics/Bitmap;

    .line 35
    if-eqz v0, :cond_0

    .line 36
    return-object v0

    .line 39
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    sget-object v1, Lcom/ache/replay/AuthorQr;->CHUNKS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 41
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 43
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 44
    array-length v1, v0

    invoke-static {v0, v3, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 45
    sput-object v0, Lcom/ache/replay/AuthorQr;->sCache:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    return-object v0

    .line 47
    :catchall_0
    move-exception v0

    .line 48
    const/4 v0, 0x0

    return-object v0
.end method
