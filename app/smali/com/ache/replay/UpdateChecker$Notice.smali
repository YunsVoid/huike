.class final Lcom/ache/replay/UpdateChecker$Notice;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/UpdateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Notice"
.end annotation


# instance fields
.field final text:Ljava/lang/String;

.field final title:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/ache/replay/UpdateChecker$Notice;->title:Ljava/lang/String;

    iput-object p2, p0, Lcom/ache/replay/UpdateChecker$Notice;->text:Ljava/lang/String;

    iput-object p3, p0, Lcom/ache/replay/UpdateChecker$Notice;->url:Ljava/lang/String;

    .line 49
    return-void
.end method
