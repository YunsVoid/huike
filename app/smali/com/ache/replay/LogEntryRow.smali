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
    invoke-virtual {v0}, Lcom/ache/replay/SettingsActivity;->buildLogList()Landroid/view/View;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/ache/replay/LogDialogs;->reports(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method