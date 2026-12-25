.class public Lcom/ache/replay/BgCrop;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private activity:Landroid/app/Activity;
.field private dialog:Landroid/app/Dialog;
.field private image:Lcom/ache/replay/BackgroundView;
.field private uri:Ljava/lang/String;
.field private save:Landroid/view/View;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 10
    new-instance v0, Lcom/ache/replay/BgCrop;
    invoke-direct {v0}, Lcom/ache/replay/BgCrop;-><init>()V
    iput-object p0, v0, Lcom/ache/replay/BgCrop;->activity:Landroid/app/Activity;
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/ache/replay/BgCrop;->uri:Ljava/lang/String;
    new-instance v1, Landroid/app/Dialog;
    const v2, 0x103000a
    invoke-direct {v1, p0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    iput-object v1, v0, Lcom/ache/replay/BgCrop;->dialog:Landroid/app/Dialog;
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    new-instance v3, Lcom/ache/replay/BackgroundView;
    invoke-direct {v3, p0}, Lcom/ache/replay/BackgroundView;-><init>(Landroid/content/Context;)V
    iput-object v3, v0, Lcom/ache/replay/BgCrop;->image:Lcom/ache/replay/BackgroundView;
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_start
    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    if-eqz v4, :error
    const/4 v4, 0x1
    iput-boolean v4, v3, Lcom/ache/replay/BackgroundView;->editable:Z
    const/high16 v5, 0x3f000000
    iput v5, v3, Lcom/ache/replay/BackgroundView;->cropX:F
    iput v5, v3, Lcom/ache/replay/BackgroundView;->cropY:F
    const/high16 v5, 0x3f800000
    iput v5, v3, Lcom/ache/replay/BackgroundView;->zoom:F
    const/4 v5, -0x1
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v6, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const v4, 0xcc181818
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V
    const/high16 v4, 0x41800000
    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V
    const/4 v4, 0x0
    invoke-static {v3, v4}, Lcom/ache/replay/BgSafeInsets;->install(Landroid/view/View;Z)V
    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v6, "拖动调整位置，用滑杆缩放。保存后，启动页和应用内会使用这张背景。"
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/SeekBar;
    invoke-direct {v4, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    const/16 v6, 0x12c
    invoke-virtual {v4, v6}, Landroid/widget/SeekBar;->setMax(I)V
    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/Button;
    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "保存背景"
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iput-object v4, v0, Lcom/ache/replay/BgCrop;->save:Landroid/view/View;
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/Button;
    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "取消"
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -0x2
    const/16 v7, 0x50
    invoke-direct {v4, v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v3
    invoke-static {v3}, Lcom/ache/replay/BgCrop;->fullscreen(Landroid/view/Window;)V
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    invoke-virtual {v3, v5, v5}, Landroid/view/Window;->setLayout(II)V
    return-void
    :failed
    move-exception v1
    :error
    const-string v1, "无法打开图片，请重新选择"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public static fullscreen(Landroid/view/Window;)V
    .locals 3
    const/16 v0, 0x400
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 0x700
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1e
    if-lt v0, v1, :cutout
    const/4 v1, 0x0
    invoke-virtual {p0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V
    :cutout
    const/16 v1, 0x1c
    if-lt v0, v1, :done
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
    const/4 v2, 0x1
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    iget-object v0, p0, Lcom/ache/replay/BgCrop;->save:Landroid/view/View;
    if-ne p1, v0, :dismiss
    iget-object v0, p0, Lcom/ache/replay/BgCrop;->activity:Landroid/app/Activity;
    iget-object v1, p0, Lcom/ache/replay/BgCrop;->uri:Ljava/lang/String;
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "bg_crop_uri"
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v3, "bg_image_uri"
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    iget-object v1, p0, Lcom/ache/replay/BgCrop;->image:Lcom/ache/replay/BackgroundView;
    const-string v3, "bg_crop_x"
    iget v4, v1, Lcom/ache/replay/BackgroundView;->cropX:F
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    const-string v3, "bg_crop_y"
    iget v4, v1, Lcom/ache/replay/BackgroundView;->cropY:F
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    const-string v3, "bg_crop_zoom"
    iget v4, v1, Lcom/ache/replay/BackgroundView;->zoom:F
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v1
    if-eqz v1, :save_failed
    iget-object v1, p0, Lcom/ache/replay/BgCrop;->dialog:Landroid/app/Dialog;
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    return-void
    :save_failed
    const-string v1, "保存失败，请重试"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
    :dismiss
    iget-object v0, p0, Lcom/ache/replay/BgCrop;->dialog:Landroid/app/Dialog;
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2
    int-to-float p2, p2
    const/high16 v0, 0x42c80000
    div-float/2addr p2, v0
    const/high16 v0, 0x3f800000
    add-float/2addr p2, v0
    iget-object v1, p0, Lcom/ache/replay/BgCrop;->image:Lcom/ache/replay/BackgroundView;
    iput p2, v1, Lcom/ache/replay/BackgroundView;->zoom:F
    invoke-virtual {v1}, Lcom/ache/replay/BackgroundView;->updateCrop()V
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
