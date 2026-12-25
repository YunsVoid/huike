.class public final Lcom/ache/replay/Appearance;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private activity:Landroid/app/Activity;
.field private key:Ljava/lang/String;
.field public static card:I = 0xd9282124
.field public static surface:I = 0xff282124

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ache/replay/Appearance;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/ache/replay/Appearance;->key:Ljava/lang/String;
    return-void
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    const-string v0, "appearance_102"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1
    invoke-static {p0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 5
    const-string v0, "theme"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v0
    const v2, 0xffffb8d7
    const v3, 0xff422a4a
    const v4, 0xff272132
    const/4 v1, 0x2
    if-ne v0, v1, :green
    const v2, 0xffd4baff
    const v3, 0xff3b2b50
    const v4, 0xff27232e
    :green
    const/4 v1, 0x3
    if-ne v0, v1, :custom
    const v2, 0xffa4dfbb
    const v3, 0xff244333
    const v4, 0xff202a24
    :custom
    const/4 v1, 0x1
    if-ne v0, v1, :apply
    const-string v0, "custom_color"
    invoke-static {p0, v0, v2}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    const v0, 0xff000000
    or-int/2addr v2, v0
    const/4 v0, 0x3
    new-array v0, v0, [F
    invoke-static {v2, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V
    const/4 v1, 0x2
    const v3, 0x3e99999a
    aput v3, v0, v1
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v3
    const v4, 0x3e19999a
    aput v4, v0, v1
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v4
    :apply
    sput v2, Lcom/ache/replay/M3;->primary:I
    sput v2, Lcom/ache/replay/Hos4;->ACCENT:I
    sput v2, Lcom/ache/replay/Hos4;->TXT_ACCENT:I
    sput v3, Lcom/ache/replay/M3;->primaryContainer:I
    sput v3, Lcom/ache/replay/M3;->secondaryContainer:I
    sput v3, Lcom/ache/replay/M3;->tertiaryContainer:I
    const v1, 0xff21171c
    sput v1, Lcom/ache/replay/M3;->onPrimary:I
    const v1, 0xfff7edf2
    sput v1, Lcom/ache/replay/M3;->onPrimaryContainer:I
    sput v1, Lcom/ache/replay/M3;->onSecondaryContainer:I
    sput v1, Lcom/ache/replay/M3;->onTertiaryContainer:I
    sput v4, Lcom/ache/replay/Appearance;->surface:I
    invoke-static {v4, v2}, Lcom/ache/replay/GlassUi;->palette(II)V
    invoke-static {v4, v2}, Lcom/ache/replay/SettingsUi;->palette(II)V
    const-string v0, "card_opacity"
    const/16 v1, 0x55
    invoke-static {p0, v0, v1}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v0
    const/16 v1, 0x46
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I
    move-result v0
    const/16 v1, 0x64
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    mul-int/lit16 v0, v0, 0xff
    div-int/lit8 v0, v0, 0x64
    shl-int/lit8 v0, v0, 0x18
    const v1, 0xffffff
    and-int/2addr v4, v1
    or-int/2addr v4, v0
    sput v4, Lcom/ache/replay/Appearance;->card:I
    return-void
.end method

.method public static darken(Landroid/widget/ImageView;)V
    .locals 3
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "background_darkness"
    const/16 v2, 0x28
    invoke-static {v0, v1, v2}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v0
    const/4 v1, 0x0
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I
    move-result v0
    const/16 v1, 0x50
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    mul-int/lit16 v0, v0, 0xff
    div-int/lit8 v0, v0, 0x64
    shl-int/lit8 v0, v0, 0x18
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {p0, v0, v1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public static addControls(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 4
    const-string v0, "配色与背景"
    invoke-static {p0, v0}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v0, "theme"
    const-string v1, "主题配色"
    const/4 v2, 0x0
    invoke-static {p0, p1, v0, v1, v2}, Lcom/ache/replay/Appearance;->row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    const-string v0, "custom_color"
    const-string v1, "自定义配色"
    const/4 v2, 0x0
    invoke-static {p0, p1, v0, v1, v2}, Lcom/ache/replay/Appearance;->row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    const-string v0, "background_darkness"
    new-instance v1, Lcom/ache/replay/AppearanceSlider;
    invoke-direct {v1, p0, p1, v0}, Lcom/ache/replay/AppearanceSlider;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "card_opacity"
    new-instance v1, Lcom/ache/replay/AppearanceSlider;
    invoke-direct {v1, p0, p1, v0}, Lcom/ache/replay/AppearanceSlider;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    return-void
.end method

.method private static row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4
    invoke-static {p0, p2, p4}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v1
    const-string v1, "点击选择"
    const-string v2, "theme"
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :make
    invoke-static {p0, p2, p4}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    const-string v1, "樱花粉"
    const/4 v3, 0x2
    if-ne v2, v3, :green
    const-string v1, "薰衣紫"
    :green
    const/4 v3, 0x3
    if-ne v2, v3, :custom_label
    const-string v1, "薄荷绿"
    :custom_label
    const/4 v3, 0x1
    if-ne v2, v3, :make
    const-string v1, "自定义"
    :make
    new-instance v0, Lcom/ache/replay/Appearance;
    invoke-direct {v0, p0, p2}, Lcom/ache/replay/Appearance;-><init>(Landroid/app/Activity;Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-static {p0, p3, v1, v2, v0}, Lcom/ache/replay/Hos4;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget-object v0, p0, Lcom/ache/replay/Appearance;->activity:Landroid/app/Activity;
    iget-object v1, p0, Lcom/ache/replay/Appearance;->key:Ljava/lang/String;
    const-string v2, "theme"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :dark
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Lcom/ache/replay/Appearance;->get(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    const/4 v3, 0x2
    if-lt v2, v3, :next_green
    if-eq v2, v3, :select_green
    const/4 v2, 0x0
    goto :save
    :next_green
    const/4 v2, 0x2
    goto :save
    :select_green
    const/4 v2, 0x3
    goto :save
    :dark
    invoke-static {v0}, Lcom/ache/replay/ColorWheel;->show(Landroid/app/Activity;)V
    return-void
    :save
    invoke-static {v0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {v0}, Lcom/ache/replay/Appearance;->init(Landroid/content/Context;)V
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    return-void
.end method

.method public static signature(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {p0}, Lcom/ache/replay/Appearance;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v1
    new-instance v2, Ljava/util/TreeMap;
    invoke-direct {v2, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-static {p0}, Lcom/ache/replay/Settings;->getBgImageUri(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v1
    const-string v2, "|crop_uri="
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "bg_crop_uri"
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v2, "|x="
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "bg_crop_x"
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v2, "|y="
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "bg_crop_y"
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v2, "|zoom="
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "bg_crop_zoom"
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static refresh(Landroid/app/Activity;)V
    .locals 2
    sget v1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I
    invoke-static {p0}, Lcom/ache/replay/Appearance;->init(Landroid/content/Context;)V
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static {v0}, Lcom/ache/replay/Hos4;->refreshGlass(Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/ache/replay/Appearance;->refreshText(Landroid/view/View;I)V
    invoke-static {v0}, Lcom/ache/replay/Appearance;->refreshBackground(Landroid/view/View;)V
    return-void
.end method

.method public static refreshText(Landroid/view/View;I)V
    .locals 3
    instance-of v0, p0, Landroid/widget/TextView;
    if-eqz v0, :children_text
    move-object v0, p0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v1
    if-ne v1, p1, :children_text
    sget v1, Lcom/ache/replay/Hos4;->TXT_ACCENT:I
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :children_text
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :done_text
    check-cast p0, Landroid/view/ViewGroup;
    const/4 v0, 0x0
    :loop_text
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done_text
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static {v2, p1}, Lcom/ache/replay/Appearance;->refreshText(Landroid/view/View;I)V
    add-int/lit8 v0, v0, 0x1
    goto :loop_text
    :done_text
    return-void
.end method

.method private static refreshBackground(Landroid/view/View;)V
    .locals 3
    instance-of v0, p0, Lcom/ache/replay/BackgroundView;
    if-eqz v0, :children
    move-object v0, p0
    check-cast v0, Landroid/widget/ImageView;
    invoke-static {v0}, Lcom/ache/replay/Appearance;->darken(Landroid/widget/ImageView;)V
    :children
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :done
    check-cast p0, Landroid/view/ViewGroup;
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static {v2}, Lcom/ache/replay/Appearance;->refreshBackground(Landroid/view/View;)V
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method
