.class Lcom/ache/replay/OverlayToast$1;
.super Ljava/lang/Object;
.source "OverlayToast.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/OverlayToast;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLandroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 88
    invoke-static {}, Lcom/ache/replay/OverlayToast;->hide()V

    .line 89
    return-void
.end method
