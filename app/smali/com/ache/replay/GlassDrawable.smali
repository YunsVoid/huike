.class public final Lcom/ache/replay/GlassDrawable;
.super Landroid/graphics/drawable/GradientDrawable;
.source "GlassDrawable.java"

.field private role:I
.field private tint:I
.field private applied:I

.method public constructor <init>(FI)V
    .locals 3
    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V
    iput p2, p0, Lcom/ache/replay/GlassDrawable;->tint:I
    not-int v0, p2
    iput v0, p0, Lcom/ache/replay/GlassDrawable;->applied:I
    const v0, 0xffffff
    and-int v1, p2, v0
    sget v2, Lcom/ache/replay/Appearance;->surface:I
    and-int/2addr v2, v0
    if-ne v1, v2, :container
    const/4 v0, 0x1
    iput v0, p0, Lcom/ache/replay/GlassDrawable;->role:I
    goto :ready
    :container
    sget v0, Lcom/ache/replay/M3;->primaryContainer:I
    if-ne p2, v0, :primary
    const/4 v0, 0x2
    iput v0, p0, Lcom/ache/replay/GlassDrawable;->role:I
    goto :ready
    :primary
    sget v0, Lcom/ache/replay/M3;->primary:I
    if-ne p2, v0, :ready
    const/4 v0, 0x3
    iput v0, p0, Lcom/ache/replay/GlassDrawable;->role:I
    :ready
    invoke-direct {p0}, Lcom/ache/replay/GlassDrawable;->refresh()V
    return-void
.end method

.method private refresh()V
    .locals 6
    iget v0, p0, Lcom/ache/replay/GlassDrawable;->tint:I
    iget v1, p0, Lcom/ache/replay/GlassDrawable;->role:I
    const/4 v2, 0x1
    if-ne v1, v2, :container
    sget v0, Lcom/ache/replay/Appearance;->card:I
    goto :apply
    :container
    const/4 v2, 0x2
    if-ne v1, v2, :primary
    sget v0, Lcom/ache/replay/M3;->primaryContainer:I
    const v2, 0xffffff
    and-int/2addr v0, v2
    const/high16 v2, -0x18000000
    or-int/2addr v0, v2
    goto :apply
    :primary
    const/4 v2, 0x3
    if-ne v1, v2, :apply
    sget v0, Lcom/ache/replay/M3;->primary:I
    :apply
    iget v1, p0, Lcom/ache/replay/GlassDrawable;->applied:I
    if-eq v0, v1, :done
    iput v0, p0, Lcom/ache/replay/GlassDrawable;->applied:I
    # A gentle white lift at the top, preserving the requested alpha.
    const v1, 0xfefefe
    const v3, 0xffffff
    and-int v4, v0, v3
    sub-int/2addr v3, v4
    and-int/2addr v3, v1
    ushr-int/lit8 v3, v3, 0x1
    and-int/2addr v3, v1
    ushr-int/lit8 v3, v3, 0x1
    and-int/2addr v3, v1
    ushr-int/lit8 v3, v3, 0x1
    add-int/2addr v4, v3
    const/high16 v1, -0x1000000
    and-int/2addr v1, v0
    or-int/2addr v4, v1
    filled-new-array {v4, v0}, [I
    move-result-object v1
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V
    const/4 v1, 0x1
    const v2, 0x24ffffff
    invoke-virtual {p0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    :done
    return-void
.end method

.method public isStateful()Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method

.method protected onStateChange([I)Z
    .locals 4
    const/4 v0, 0x0
    const v1, 0x24ffffff
    :loop
    array-length v2, p1
    if-ge v0, v2, :apply
    aget v2, p1, v0
    const v3, 0x10100a7
    if-ne v2, v3, :next
    const v1, 0x66ffffff
    goto :apply
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :apply
    const/4 v0, 0x1
    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 0
    invoke-direct {p0}, Lcom/ache/replay/GlassDrawable;->refresh()V
    invoke-super {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method
