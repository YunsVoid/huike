.class public final Lcom/ache/replay/AppearanceSlider;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.field private activity:Landroid/app/Activity;
.field private key:Ljava/lang/String;
.field private minimum:I
.field private label:Landroid/widget/TextView;
.field private title:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/AppearanceSlider;->activity:Landroid/app/Activity;
    iput-object p3, p0, Lcom/ache/replay/AppearanceSlider;->key:Ljava/lang/String;
    const/4 v0, 0x0
    const/16 v1, 0x50
    const/16 v2, 0x28
    const-string v3, "背景暗度 · "
    const-string v4, "card_opacity"
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :range
    const/16 v0, 0x46
    const/16 v1, 0x1e
    const/16 v2, 0x55
    const-string v3, "卡片不透明度 · "
    :range
    const-string v4, "ball_"
    invoke-virtual {p3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :range_done
    const/16 v0, 0xa
    const/16 v1, 0x5a
    const/16 v2, 0x5a
    const-string v3, "操作时不透明度 · "
    const-string v4, "ball_idle"
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :range_done
    const/16 v2, 0x23
    const-string v3, "静止时不透明度 · "
    :range_done
    const-string v4, "ball_size_dp"
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :size_done
    const/16 v0, 0x20
    const/16 v1, 0x60
    const/16 v2, 0x34
    const-string v3, "悬浮球大小 · "
    :size_done
    iput v0, p0, Lcom/ache/replay/AppearanceSlider;->minimum:I
    iput-object v3, p0, Lcom/ache/replay/AppearanceSlider;->title:Ljava/lang/String;
    invoke-static {p1, v3}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/ache/replay/AppearanceSlider;->label:Landroid/widget/TextView;
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/SeekBar;
    invoke-direct {v4, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setMax(I)V
    invoke-static {p1, p3, v2}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    sub-int/2addr v2, v0
    invoke-virtual {v4, v2}, Landroid/widget/SeekBar;->setProgress(I)V
    invoke-virtual {v4, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getProgress()I
    move-result v2
    const/4 v0, 0x0
    invoke-virtual {p0, v4, v2, v0}, Lcom/ache/replay/AppearanceSlider;->onProgressChanged(Landroid/widget/SeekBar;IZ)V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    iget v0, p0, Lcom/ache/replay/AppearanceSlider;->minimum:I
    add-int/2addr p2, v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/ache/replay/AppearanceSlider;->title:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v2, "%"
    iget-object v3, p0, Lcom/ache/replay/AppearanceSlider;->key:Ljava/lang/String;
    const-string v0, "ball_size_dp"
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :suffix_ready
    const-string v2, " dp"
    :suffix_ready
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/ache/replay/AppearanceSlider;->label:Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V
    if-eqz p3, :done
    iget-object v0, p0, Lcom/ache/replay/AppearanceSlider;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    iget-object v2, p0, Lcom/ache/replay/AppearanceSlider;->key:Ljava/lang/String;
    invoke-interface {v1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {v0}, Lcom/ache/replay/Appearance;->refresh(Landroid/app/Activity;)V
    :done
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method
.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method
