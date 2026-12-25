.class Lcom/ache/replay/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/MainActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 174
    iput-object p1, p0, Lcom/ache/replay/MainActivity$6;->this$0:Lcom/ache/replay/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 177
    iget-object p1, p0, Lcom/ache/replay/MainActivity$6;->this$0:Lcom/ache/replay/MainActivity;

    const-class v0, Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1, v0}, Lcom/ache/replay/MainActivity;->open(Ljava/lang/Class;)V

    .line 178
    return-void
.end method
