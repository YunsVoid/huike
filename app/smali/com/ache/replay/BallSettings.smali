.class public Lcom/ache/replay/BallSettings;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field activity:Landroid/app/Activity;
.field reset:Z
.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/BallSettings;->activity:Landroid/app/Activity;
    iput-boolean p2, p0, Lcom/ache/replay/BallSettings;->reset:Z
    return-void
.end method
.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5
    new-instance v0, Lcom/ache/replay/FloatBallView;
    invoke-direct {v0, p0}, Lcom/ache/replay/FloatBallView;-><init>(Landroid/content/Context;)V
    const/high16 v1, 0x42a00000
    invoke-static {p0, v1}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual {p1, v0, v1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V
    const-string v1, "选择悬浮窗图标"
    const-string v2, "完整显示原图，保留比例与透明背景"
    const/4 v3, 0x0
    new-instance v4, Lcom/ache/replay/BallSettings;
    invoke-direct {v4, p0, v3}, Lcom/ache/replay/BallSettings;-><init>(Landroid/app/Activity;Z)V
    invoke-static {p0, v1, v2, v3, v4}, Lcom/ache/replay/Hos4;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "恢复默认图标"
    const-string v2, "移除自选图标"
    const/4 v3, 0x1
    new-instance v4, Lcom/ache/replay/BallSettings;
    invoke-direct {v4, p0, v3}, Lcom/ache/replay/BallSettings;-><init>(Landroid/app/Activity;Z)V
    const/4 v3, 0x0
    invoke-static {p0, v1, v2, v3, v4}, Lcom/ache/replay/Hos4;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v0, "ball_size_dp"
    new-instance v1, Lcom/ache/replay/AppearanceSlider;
    invoke-direct {v1, p0, p1, v0}, Lcom/ache/replay/AppearanceSlider;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "ball_active"
    new-instance v1, Lcom/ache/replay/AppearanceSlider;
    invoke-direct {v1, p0, p1, v0}, Lcom/ache/replay/AppearanceSlider;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "ball_idle"
    new-instance v1, Lcom/ache/replay/AppearanceSlider;
    invoke-direct {v1, p0, p1, v0}, Lcom/ache/replay/AppearanceSlider;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "松手后恢复静止透明度；靠边时约 3 秒后收起。"
    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v0, 0x1
    invoke-static {p0, p1, v0}, Lcom/ache/replay/UnifiedBallSettings;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 3
    iget-object v0, p0, Lcom/ache/replay/BallSettings;->activity:Landroid/app/Activity;
    iget-boolean v1, p0, Lcom/ache/replay/BallSettings;->reset:Z
    if-eqz v1, :pick
    invoke-static {v0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "ball_icon"
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
    :pick
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.intent.category.OPENABLE"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "image/*"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v2, 0x41
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v2, 0x410
    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method
.method public static result(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 3
    const/16 v0, 0x410
    if-ne p1, v0, :done
    const/4 v0, -0x1
    if-ne p2, v0, :done
    if-eqz p3, :done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :done
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v2, 0x1
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    invoke-static {p0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "ball_icon"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :failed
    :done
    return-void
    :failed
    move-exception v0
    const-string v0, "无法读取此图片，请重新选择"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method
