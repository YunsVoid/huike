.class Lcom/ache/replay/SettingsActivity$24;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->showLogEntry(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1033
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$24;->this$0:Lcom/ache/replay/SettingsActivity;

    iput-object p2, p0, Lcom/ache/replay/SettingsActivity$24;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1037
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$24;->this$0:Lcom/ache/replay/SettingsActivity;

    const-string p2, "clipboard"

    .line 1038
    invoke-virtual {p1, p2}, Lcom/ache/replay/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 1039
    const-string p2, "\u65e5\u5fd7"

    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$24;->val$text:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1040
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$24;->this$0:Lcom/ache/replay/SettingsActivity;

    const-string p2, "\u5df2\u590d\u5236\u8fd9\u4e00\u6761"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1042
    goto :goto_0

    .line 1041
    :catchall_0
    move-exception p1

    .line 1043
    :goto_0
    return-void
.end method
