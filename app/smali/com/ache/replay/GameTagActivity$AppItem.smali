.class final Lcom/ache/replay/GameTagActivity$AppItem;
.super Ljava/lang/Object;
.source "GameTagActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/GameTagActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppItem"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 303
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    .line 304
    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$AppItem;->label:Ljava/lang/String;

    .line 305
    return-void
.end method
