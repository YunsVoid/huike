.class Lcom/ache/replay/SettingsActivity$18;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildGameTagCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;)V
    .locals 0

    .line 780
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$18;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 784
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$18;->this$0:Lcom/ache/replay/SettingsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/ache/replay/SettingsActivity$18;->this$0:Lcom/ache/replay/SettingsActivity;

    const-class v2, Lcom/ache/replay/GameTagActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/ache/replay/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 786
    goto :goto_0

    .line 785
    :catchall_0
    move-exception p1

    .line 787
    :goto_0
    return-void
.end method
