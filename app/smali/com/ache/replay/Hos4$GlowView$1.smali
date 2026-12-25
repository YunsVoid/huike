.class Lcom/ache/replay/Hos4$GlowView$1;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$GlowView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$GlowView;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$GlowView;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 263
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$GlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ache/replay/Settings;->bgSpeedPhase(Landroid/content/Context;)F

    move-result v0

    .line 264
    nop

    .line 265
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    .line 266
    iget-object v1, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-static {v1}, Lcom/ache/replay/Hos4$GlowView;->access$000(Lcom/ache/replay/Hos4$GlowView;)[Lcom/ache/replay/Hos4$GlowView$Blob;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    .line 267
    invoke-virtual {v5, v0}, Lcom/ache/replay/Hos4$GlowView$Blob;->advance(F)V

    .line 266
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 269
    :cond_0
    iget-object v1, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-static {v1}, Lcom/ache/replay/Hos4$GlowView;->access$100(Lcom/ache/replay/Hos4$GlowView;)[Lcom/ache/replay/Hos4$GlowView$Blob;

    move-result-object v1

    .line 270
    array-length v3, v1

    .line 271
    :goto_1
    if-ge v2, v3, :cond_1

    .line 272
    aget-object v4, v1, v2

    invoke-virtual {v4, v0}, Lcom/ache/replay/Hos4$GlowView$Blob;->advance(F)V

    .line 273
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 275
    :cond_1
    const/4 v2, 0x1

    .line 277
    :cond_2
    if-eqz v2, :cond_3

    .line 278
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-virtual {v0}, Lcom/ache/replay/Hos4$GlowView;->invalidate()V

    .line 280
    :cond_3
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    invoke-static {v0}, Lcom/ache/replay/Hos4$GlowView;->access$200(Lcom/ache/replay/Hos4$GlowView;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 281
    iget-object v0, p0, Lcom/ache/replay/Hos4$GlowView$1;->this$0:Lcom/ache/replay/Hos4$GlowView;

    const-wide/16 v1, 0x21

    invoke-virtual {v0, p0, v1, v2}, Lcom/ache/replay/Hos4$GlowView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 283
    :cond_4
    return-void
.end method
