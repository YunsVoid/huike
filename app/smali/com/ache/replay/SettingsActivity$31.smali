.class Lcom/ache/replay/SettingsActivity$31;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->exportErrorLog()V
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

    .line 1222
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$31;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1225
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$31;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/ErrorLog;->clear(Landroid/content/Context;)V

    .line 1226
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$31;->this$0:Lcom/ache/replay/SettingsActivity;

    const-string p2, "\u5df2\u6e05\u7a7a"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1227
    return-void
.end method
