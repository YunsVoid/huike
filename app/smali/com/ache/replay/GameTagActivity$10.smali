.class Lcom/ache/replay/GameTagActivity$10;
.super Ljava/lang/Object;
.source "GameTagActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameTagActivity;->showAppPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameTagActivity;

.field final synthetic val$alertDialogCreate:Landroid/app/AlertDialog;

.field final synthetic val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameTagActivity;Lcom/ache/replay/GameTagActivity$AppPickAdapter;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 408
    iput-object p1, p0, Lcom/ache/replay/GameTagActivity$10;->this$0:Lcom/ache/replay/GameTagActivity;

    iput-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    iput-object p3, p0, Lcom/ache/replay/GameTagActivity$10;->val$alertDialogCreate:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 411
    iget-object p1, p0, Lcom/ache/replay/GameTagActivity$10;->val$appPickAdapter:Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    invoke-virtual {p1, p3}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;->getItem(I)Lcom/ache/replay/GameTagActivity$AppItem;

    move-result-object p1

    .line 412
    if-nez p1, :cond_0

    .line 413
    return-void

    .line 415
    :cond_0
    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->this$0:Lcom/ache/replay/GameTagActivity;

    iget-object p3, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    iget-object p4, p1, Lcom/ache/replay/GameTagActivity$AppItem;->label:Ljava/lang/String;

    invoke-static {p2, p3, p4}, Lcom/ache/replay/GameTag;->addCustomGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 416
    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->this$0:Lcom/ache/replay/GameTagActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u6dfb\u52a0\u81ea\u5b9a\u4e49\u6e38\u620f\uff08\u5305\u540d "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p4, p1, Lcom/ache/replay/GameTagActivity$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "\uff09"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 417
    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->this$0:Lcom/ache/replay/GameTagActivity;

    invoke-static {p2}, Lcom/ache/replay/GameTagActivity;->access$100(Lcom/ache/replay/GameTagActivity;)V

    .line 418
    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->val$alertDialogCreate:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 419
    iget-object p2, p0, Lcom/ache/replay/GameTagActivity$10;->this$0:Lcom/ache/replay/GameTagActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u5df2\u6dfb\u52a0\u300c"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p1, p1, Lcom/ache/replay/GameTagActivity$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\u300d"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 421
    :cond_1
    return-void
.end method
