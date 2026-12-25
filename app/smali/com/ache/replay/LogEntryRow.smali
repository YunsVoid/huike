.class final Lcom/ache/replay/LogEntryRow;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lcom/ache/replay/SettingsActivity;

.method constructor <init>(Lcom/ache/replay/SettingsActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/LogEntryRow;->activity:Lcom/ache/replay/SettingsActivity;
    return-void
.end method

.method static create(Lcom/ache/replay/SettingsActivity;)Landroid/view/View;
    .locals 5
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/ache/replay/ErrorLog;->parseSessions(Landroid/content/Context;)Ljava/util/List;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/List;->size()I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "错误报告（近 7 天 · 共 "
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, " 条） ›"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x42400000
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V
    const/16 v1, 0x13
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    sget v1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v1, Lcom/ache/replay/LogEntryRow;
    invoke-direct {v1, p0}, Lcom/ache/replay/LogEntryRow;-><init>(Lcom/ache/replay/SettingsActivity;)V
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    iget-object v0, p0, Lcom/ache/replay/LogEntryRow;->activity:Lcom/ache/replay/SettingsActivity;
    new-instance v1, Landroid/widget/ScrollView;
    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0}, Lcom/ache/replay/SettingsActivity;->buildLogList()Landroid/view/View;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    new-instance v2, Landroid/app/AlertDialog$Builder;
    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v3, "错误报告 · 近 7 天"
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const-string v3, "关闭"
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method