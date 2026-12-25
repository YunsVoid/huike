.class Lcom/ache/replay/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->showPrivacyNoticeIfNeeded()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/MainActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/MainActivity;)V
    .locals 0

    .line 384
    iput-object p1, p0, Lcom/ache/replay/MainActivity$10;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 387
    iget-object p1, p0, Lcom/ache/replay/MainActivity$10;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {p1}, Lcom/ache/replay/MainActivity;->finish()V

    .line 388
    return-void
.end method
