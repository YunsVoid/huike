.class Lcom/ache/replay/Hos4$1;
.super Landroid/graphics/drawable/Drawable;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->m3RowBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lcom/ache/replay/Hos4$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 606
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/Hos4$1;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 610
    invoke-virtual {p0}, Lcom/ache/replay/Hos4$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 611
    iget-object v1, p0, Lcom/ache/replay/Hos4$1;->p:Landroid/graphics/Paint;

    const v2, -0xd4cfc9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 612
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/ache/replay/Hos4$1;->val$context:Landroid/content/Context;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/ache/replay/Hos4$1;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 613
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 625
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 617
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 621
    return-void
.end method
