.class final Lcom/ache/replay/PlayerActivity$Icon;
.super Landroid/view/View;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Icon"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final p:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/ache/replay/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/PlayerActivity;Ljava/lang/String;)V
    .locals 2

    .line 78
    iput-object p1, p0, Lcom/ache/replay/PlayerActivity$Icon;->this$0:Lcom/ache/replay/PlayerActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 77
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    .line 78
    iput-object p2, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity$Icon;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/ache/replay/PlayerActivity$Icon;->setFocusable(Z)V

    invoke-virtual {p1}, Lcom/ache/replay/PlayerActivity;->feedback()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ache/replay/PlayerActivity$Icon;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .line 79
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 81
    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity$Icon;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity$Icon;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42380000    # 46.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity$Icon;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/ache/replay/PlayerActivity$Icon;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 82
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v1, "\u64ad\u653e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40200000    # 2.5f

    const/high16 v4, -0x1000000

    invoke-virtual {v0, v3, v9, v9, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x39000000

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41900000    # 18.0f

    iget-object v3, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v9, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 85
    :goto_0
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 86
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v2, "\u8fd4\u56de"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v6, -0x3f000000    # -8.0f

    const/high16 v7, 0x41000000    # 8.0f

    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, -0x3f800000    # -4.0f

    invoke-virtual {v0, v1, v9}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 87
    :cond_1
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v3, "\u5220\u9664\u5f53\u524d\u89c6\u9891"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 88
    const/high16 v4, -0x3f400000    # -6.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x3ef00000    # -9.0f

    const/high16 v2, -0x3f400000    # -6.0f

    const/high16 v3, 0x41100000    # 9.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, -0x3ef00000    # -9.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x3fc00000    # -3.0f

    const/high16 v2, -0x3ef00000    # -9.0f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 89
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, -0x3f200000    # -7.0f

    const/high16 v2, -0x3f400000    # -6.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41100000    # 9.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 90
    const/high16 v4, 0x40a00000    # 5.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x40000000    # -2.0f

    const/high16 v2, -0x40000000    # -2.0f

    const/high16 v3, -0x40000000    # -2.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 92
    :cond_2
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v3, "\u65cb\u8f6c"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    move v6, v0

    :goto_1
    const/4 v0, 0x4

    if-ge v6, v0, :cond_9

    const/high16 v4, -0x3ef00000    # -9.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x3ee00000    # -10.0f

    const/high16 v2, -0x3ef00000    # -9.0f

    const/high16 v3, -0x3f800000    # -4.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, -0x3fc00000    # -3.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3ee00000    # -10.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 93
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v10, "10"

    invoke-virtual {v0, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, -0x40800000    # -1.0f

    if-eqz v0, :cond_5

    .line 94
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v1, "\u540e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 95
    :cond_4
    const/4 v7, 0x0

    iget-object v8, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x3ee00000    # -10.0f

    const/high16 v2, -0x3ef00000    # -9.0f

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x0

    const/high16 v6, 0x43970000    # 302.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    const/high16 v4, -0x3ec00000    # -12.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, -0x3f000000    # -8.0f

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, -0x3f000000    # -8.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 96
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x40a00000    # 5.0f

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v9, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 97
    :cond_5
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->this$0:Lcom/ache/replay/PlayerActivity;

    iget-boolean v0, v0, Lcom/ache/replay/PlayerActivity;->running:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v4, 0x41000000    # 8.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x3f800000    # -4.0f

    const/high16 v2, -0x3f000000    # -8.0f

    const/high16 v3, -0x3f800000    # -4.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 98
    :cond_6
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    const-string v2, "\u4e0a"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_7
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, -0x3f200000    # -7.0f

    const/high16 v3, 0x41000000    # 8.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v0, -0x40000000    # -2.0f

    invoke-virtual {p1, v0, v9}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_8
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, -0x3f600000    # -5.0f

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 99
    :cond_9
    :goto_2
    iget-object v0, p0, Lcom/ache/replay/PlayerActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 100
    return-void
.end method
