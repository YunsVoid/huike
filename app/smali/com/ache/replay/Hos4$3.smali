.class Lcom/ache/replay/Hos4$3;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$paddingBottom:I

.field final synthetic val$paddingLeft:I

.field final synthetic val$paddingRight:I

.field final synthetic val$paddingTop:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1032
    iput p1, p0, Lcom/ache/replay/Hos4$3;->val$paddingLeft:I

    iput p2, p0, Lcom/ache/replay/Hos4$3;->val$paddingTop:I

    iput p3, p0, Lcom/ache/replay/Hos4$3;->val$paddingRight:I

    iput p4, p0, Lcom/ache/replay/Hos4$3;->val$paddingBottom:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    .line 1037
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1038
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 1039
    iget v1, v0, Landroid/graphics/Insets;->top:I

    .line 1040
    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    .line 1041
    goto :goto_0

    .line 1042
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 1043
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    .line 1045
    :goto_0
    iget v2, p0, Lcom/ache/replay/Hos4$3;->val$paddingLeft:I

    iget v3, p0, Lcom/ache/replay/Hos4$3;->val$paddingTop:I

    add-int/2addr v3, v1

    iget v1, p0, Lcom/ache/replay/Hos4$3;->val$paddingRight:I

    iget v4, p0, Lcom/ache/replay/Hos4$3;->val$paddingBottom:I

    add-int/2addr v4, v0

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1046
    return-object p2
.end method
