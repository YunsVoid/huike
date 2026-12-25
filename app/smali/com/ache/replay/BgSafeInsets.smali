.class public Lcom/ache/replay/BgSafeInsets;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnApplyWindowInsetsListener;

.field private left:I
.field private top:I
.field private right:I
.field private bottom:I
.field private includeTop:Z

.method public constructor <init>(Landroid/view/View;Z)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-boolean p2, p0, Lcom/ache/replay/BgSafeInsets;->includeTop:Z
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    iput v0, p0, Lcom/ache/replay/BgSafeInsets;->left:I
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I
    move-result v0
    iput v0, p0, Lcom/ache/replay/BgSafeInsets;->top:I
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I
    move-result v0
    iput v0, p0, Lcom/ache/replay/BgSafeInsets;->right:I
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I
    move-result v0
    iput v0, p0, Lcom/ache/replay/BgSafeInsets;->bottom:I
    return-void
.end method

.method public static install(Landroid/view/View;Z)V
    .locals 1
    new-instance v0, Lcom/ache/replay/BgSafeInsets;
    invoke-direct {v0, p0, p1}, Lcom/ache/replay/BgSafeInsets;-><init>(Landroid/view/View;Z)V
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
    invoke-virtual {p0}, Landroid/view/View;->requestApplyInsets()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 8
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I
    move-result v0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v1
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I
    move-result v2
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result v3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v5, 0x1c
    if-lt v4, v5, :padding
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;
    move-result-object v4
    if-eqz v4, :padding
    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I
    move-result v5
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetTop()I
    move-result v5
    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetRight()I
    move-result v5
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I
    move-result v5
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I
    move-result v3
    :padding
    iget-boolean v4, p0, Lcom/ache/replay/BgSafeInsets;->includeTop:Z
    if-nez v4, :top
    const/4 v1, 0x0
    :top
    iget v4, p0, Lcom/ache/replay/BgSafeInsets;->left:I
    add-int/2addr v0, v4
    iget v4, p0, Lcom/ache/replay/BgSafeInsets;->top:I
    add-int/2addr v1, v4
    iget v4, p0, Lcom/ache/replay/BgSafeInsets;->right:I
    add-int/2addr v2, v4
    iget v4, p0, Lcom/ache/replay/BgSafeInsets;->bottom:I
    add-int/2addr v3, v4
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    return-object p2
.end method
