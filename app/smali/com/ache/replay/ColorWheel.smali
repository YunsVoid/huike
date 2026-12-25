.class public final Lcom/ache/replay/ColorWheel;
.super Landroid/view/View;
.implements Landroid/content/DialogInterface$OnClickListener;
.field private activity:Landroid/app/Activity;
.field private paint:Landroid/graphics/Paint;
.field private hue:Landroid/graphics/Shader;
.field private saturation:Landroid/graphics/Shader;
.field private hsv:[F
.field private cx:F
.field private cy:F
.field private radius:F
.field private dialog:Landroid/app/AlertDialog;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/ache/replay/ColorWheel;->activity:Landroid/app/Activity;
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/ache/replay/ColorWheel;->paint:Landroid/graphics/Paint;
    const/4 v0, 0x3
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/ache/replay/ColorWheel;->hsv:[F
    const-string v1, "custom_color"
    sget v2, Lcom/ache/replay/M3;->primary:I
    invoke-static {p1, v1, v2}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v1
    invoke-static {v1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V
    const/4 v1, 0x2
    const/high16 v2, 0x3f800000
    aput v2, v0, v1
    const-string v0, "配色色轮：沿圆周选择色相，向圆心降低饱和度"
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 5
    new-instance v0, Lcom/ache/replay/ColorWheel;
    invoke-direct {v0, p0}, Lcom/ache/replay/ColorWheel;-><init>(Landroid/app/Activity;)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/high16 v2, 0x438c0000
    invoke-static {p0, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, -0x1
    invoke-virtual {v1, v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V
    new-instance v2, Landroid/app/AlertDialog$Builder;
    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v3, "自定义配色"
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    move-result-object v1
    iput-object v1, v0, Lcom/ache/replay/ColorWheel;->dialog:Landroid/app/AlertDialog;
    invoke-static {v1}, Lcom/ache/replay/Hos4;->glassify(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 9
    int-to-float v1, p1
    int-to-float v2, p2
    const/high16 v0, 0x40000000
    div-float/2addr v1, v0
    div-float/2addr v2, v0
    iput v1, p0, Lcom/ache/replay/ColorWheel;->cx:F
    iput v2, p0, Lcom/ache/replay/ColorWheel;->cy:F
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F
    move-result v3
    const v0, 0x3f59999a
    mul-float/2addr v3, v0
    iput v3, p0, Lcom/ache/replay/ColorWheel;->radius:F
    const/4 v0, 0x7
    new-array v4, v0, [I
    fill-array-data v4, :colors
    new-instance v0, Landroid/graphics/SweepGradient;
    const/4 v5, 0x0
    invoke-direct {v0, v1, v2, v4, v5}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V
    iput-object v0, p0, Lcom/ache/replay/ColorWheel;->hue:Landroid/graphics/Shader;
    new-instance v0, Landroid/graphics/RadialGradient;
    const/4 v4, -0x1
    const v5, 0xffffff
    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V
    iput-object v0, p0, Lcom/ache/replay/ColorWheel;->saturation:Landroid/graphics/Shader;
    return-void
    :colors
    .array-data 4
        0xffff0000
        0xffffff00
        0xff00ff00
        0xff00ffff
        0xff0000ff
        0xffff00ff
        0xffff0000
    .end array-data
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    iget-object v4, p0, Lcom/ache/replay/ColorWheel;->paint:Landroid/graphics/Paint;
    iget-object v0, p0, Lcom/ache/replay/ColorWheel;->hue:Landroid/graphics/Shader;
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    iget v1, p0, Lcom/ache/replay/ColorWheel;->cx:F
    iget v2, p0, Lcom/ache/replay/ColorWheel;->cy:F
    iget v3, p0, Lcom/ache/replay/ColorWheel;->radius:F
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    iget-object v0, p0, Lcom/ache/replay/ColorWheel;->saturation:Landroid/graphics/Shader;
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/4 v0, 0x0
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    iget-object v0, p0, Lcom/ache/replay/ColorWheel;->hsv:[F
    const/4 v5, 0x1
    aget v5, v0, v5
    mul-float/2addr v3, v5
    const/4 v5, 0x0
    aget v5, v0, v5
    float-to-double v6, v5
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v6
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D
    move-result-wide v8
    double-to-float v5, v8
    mul-float/2addr v5, v3
    add-float/2addr v1, v5
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    double-to-float v5, v8
    mul-float/2addr v5, v3
    add-float/2addr v2, v5
    const/4 v5, -0x1
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v3, 0x41500000
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v3, 0x41100000
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 0x3
    if-eq v0, v1, :release
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, p0, Lcom/ache/replay/ColorWheel;->cx:F
    sub-float/2addr v1, v3
    iget v3, p0, Lcom/ache/replay/ColorWheel;->cy:F
    sub-float/2addr v2, v3
    float-to-double v4, v2
    float-to-double v6, v1
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v4
    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v4
    double-to-float v3, v4
    const/high16 v4, 0x43b40000
    add-float/2addr v3, v4
    rem-float/2addr v3, v4
    iget-object v8, p0, Lcom/ache/replay/ColorWheel;->hsv:[F
    const/4 v9, 0x0
    aput v3, v8, v9
    mul-float/2addr v1, v1
    mul-float/2addr v2, v2
    add-float/2addr v1, v2
    float-to-double v4, v1
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    double-to-float v1, v4
    iget v2, p0, Lcom/ache/replay/ColorWheel;->radius:F
    div-float/2addr v1, v2
    const/high16 v2, 0x3f800000
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F
    move-result v1
    const/4 v9, 0x1
    aput v1, v8, v9
    invoke-static {v8}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static {v2}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    const-string v5, "custom_color"
    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v5, "theme"
    const/4 v6, 0x1
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v4, p0, Lcom/ache/replay/ColorWheel;->activity:Landroid/app/Activity;
    invoke-static {v4}, Lcom/ache/replay/Appearance;->refresh(Landroid/app/Activity;)V
    iget-object v4, p0, Lcom/ache/replay/ColorWheel;->dialog:Landroid/app/AlertDialog;
    if-eqz v4, :dialog_refreshed
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v4
    invoke-static {v4}, Lcom/ache/replay/Hos4;->refreshGlass(Landroid/view/View;)V
    :dialog_refreshed
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    if-eq v0, v9, :release
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :done
    invoke-interface {v0, v9}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto :done
    :release
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :done
    const/4 v0, 0x1
    return v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    iget-object v0, p0, Lcom/ache/replay/ColorWheel;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    iget-object v2, p0, Lcom/ache/replay/ColorWheel;->hsv:[F
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v2
    const-string v3, "custom_color"
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v3, "theme"
    const/4 v2, 0x1
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {v0}, Lcom/ache/replay/Appearance;->init(Landroid/content/Context;)V
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    return-void
.end method
