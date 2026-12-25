.class Lcom/ache/replay/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->startCard()Landroid/view/View;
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

    .line 456
    iput-object p1, p0, Lcom/ache/replay/MainActivity$12;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 459
    iget-object p1, p0, Lcom/ache/replay/MainActivity$12;->this$0:Lcom/ache/replay/MainActivity;

    invoke-virtual {p1}, Lcom/ache/replay/MainActivity;->onStartTapped()V

    .line 460
    return-void
.end method
