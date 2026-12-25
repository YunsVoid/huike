.class Lcom/ache/replay/PlayerActivity$7;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/PlayerActivity;->buildBottomBar()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$7;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$7;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->togglePlay()V

    .line 159
    return-void
.end method
