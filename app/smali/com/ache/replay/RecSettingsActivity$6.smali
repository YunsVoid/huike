.class Lcom/ache/replay/RecSettingsActivity$6;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildDurations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$i2:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 366
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$6;->val$i2:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 369
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ache/replay/RecSettingsActivity;->access$002(Lcom/ache/replay/RecSettingsActivity;I)I

    .line 370
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/ache/replay/RecSettingsActivity;->access$102(I)I

    .line 371
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/Settings;->maxSecondsNow(Landroid/content/Context;)I

    move-result p1

    .line 372
    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$6;->val$i2:I

    .line 373
    if-le v0, p1, :cond_1

    .line 374
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {v0, p1}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 376
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/Settings;->getSecondsMode(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    .line 377
    const-string v0, "\u5185\u5b58"

    goto :goto_0

    :cond_0
    const-string v0, "\u5b58\u50a8\u4e0a\u9650"

    .line 378
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6309\u5f53\u524d\u753b\u8d28\u6700\u591a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u79d2\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u88c5\u4e0d\u4e0b\uff09\uff0c\u5df2\u8bbe\u4e3a "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u79d2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 379
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    .line 380
    goto :goto_1

    .line 381
    :cond_1
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/Settings;->getSeconds(Landroid/content/Context;)I

    move-result p1

    if-ne v0, p1, :cond_2

    .line 382
    return-void

    .line 384
    :cond_2
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$6;->val$i2:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 385
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$6;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->buildDurations()V

    .line 387
    :goto_1
    return-void
.end method
