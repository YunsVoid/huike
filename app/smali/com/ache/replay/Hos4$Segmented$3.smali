.class Lcom/ache/replay/Hos4$Segmented$3;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Lcom/ache/replay/Hos4$DragPick$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$Segmented;

.field final synthetic val$linearLayout:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1416
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$3;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iput-object p2, p0, Lcom/ache/replay/Hos4$Segmented$3;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public commit(IZ)V
    .locals 1

    .line 1424
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$3;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0, p2}, Lcom/ache/replay/Hos4$Segmented;->access$602(Lcom/ache/replay/Hos4$Segmented;Z)Z

    .line 1425
    iget-object p2, p0, Lcom/ache/replay/Hos4$Segmented$3;->this$0:Lcom/ache/replay/Hos4$Segmented;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V

    .line 1426
    iget-object p2, p0, Lcom/ache/replay/Hos4$Segmented$3;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {p2}, Lcom/ache/replay/Hos4$Segmented;->access$500(Lcom/ache/replay/Hos4$Segmented;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 1427
    return-void
.end method

.method public indexAt(F)I
    .locals 2

    .line 1419
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$3;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$500(Lcom/ache/replay/Hos4$Segmented;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/Hos4$Segmented$3;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {v0, p1}, Lcom/ache/replay/Hos4$DragPick;->indexAtX(Ljava/util/List;F)I

    move-result p1

    return p1
.end method
