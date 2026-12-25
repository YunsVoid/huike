.class public final Lcom/ache/replay/Hos4$DragPick;
.super Ljava/lang/Object;
.source "Hos4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/Hos4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DragPick"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/Hos4$DragPick$Host;
    }
.end annotation


# instance fields
.field private final container:Landroid/view/View;

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final host:Lcom/ache/replay/Hos4$DragPick$Host;

.field private last:I

.field private final slop:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/ache/replay/Hos4$DragPick$Host;)V
    .locals 1

    .line 892
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 883
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/Hos4$DragPick;->last:I

    .line 893
    iput-object p1, p0, Lcom/ache/replay/Hos4$DragPick;->container:Landroid/view/View;

    .line 894
    iput-object p2, p0, Lcom/ache/replay/Hos4$DragPick;->host:Lcom/ache/replay/Hos4$DragPick$Host;

    .line 895
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/ache/replay/Hos4$DragPick;->slop:I

    .line 896
    return-void
.end method

.method private disallow(Z)V
    .locals 1

    .line 947
    iget-object v0, p0, Lcom/ache/replay/Hos4$DragPick;->container:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 948
    iget-object v0, p0, Lcom/ache/replay/Hos4$DragPick;->container:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 950
    :cond_0
    return-void
.end method

.method public static indexAtX(Ljava/util/List;F)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;F)I"
        }
    .end annotation

    .line 962
    nop

    .line 963
    nop

    .line 964
    const/4 v0, -0x1

    const/4 v1, 0x0

    move v2, v0

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    .line 965
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 966
    invoke-virtual {v4}, Landroid/widget/TextView;->getVisibility()I

    move-result v5

    if-nez v5, :cond_2

    .line 967
    if-gez v2, :cond_0

    .line 968
    move v2, v1

    .line 970
    :cond_0
    invoke-virtual {v4}, Landroid/widget/TextView;->getLeft()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_1

    invoke-virtual {v4}, Landroid/widget/TextView;->getRight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_1

    .line 971
    return v1

    .line 973
    :cond_1
    move v3, v1

    .line 964
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 976
    :cond_3
    if-gez v2, :cond_4

    .line 977
    return v0

    .line 979
    :cond_4
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getLeft()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_5

    goto :goto_1

    :cond_5
    move v2, v3

    :goto_1
    return v2
.end method

.method private pick(F)V
    .locals 2

    .line 953
    iget-object v0, p0, Lcom/ache/replay/Hos4$DragPick;->host:Lcom/ache/replay/Hos4$DragPick$Host;

    invoke-interface {v0, p1}, Lcom/ache/replay/Hos4$DragPick$Host;->indexAt(F)I

    move-result p1

    .line 954
    if-ltz p1, :cond_1

    iget v0, p0, Lcom/ache/replay/Hos4$DragPick;->last:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 957
    :cond_0
    iput p1, p0, Lcom/ache/replay/Hos4$DragPick;->last:I

    .line 958
    iget-object v0, p0, Lcom/ache/replay/Hos4$DragPick;->host:Lcom/ache/replay/Hos4$DragPick$Host;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lcom/ache/replay/Hos4$DragPick$Host;->commit(IZ)V

    .line 959
    return-void

    .line 955
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onIntercept(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 899
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 908
    :pswitch_0
    return v1

    .line 910
    :pswitch_1
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 911
    return v2

    .line 913
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/ache/replay/Hos4$DragPick;->downX:F

    sub-float/2addr v0, v3

    .line 914
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/ache/replay/Hos4$DragPick;->downY:F

    sub-float/2addr v3, v4

    .line 915
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/ache/replay/Hos4$DragPick;->slop:I

    int-to-float v5, v5

    cmpg-float v4, v4, v5

    if-lez v4, :cond_2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_1

    goto :goto_0

    .line 918
    :cond_1
    iput-boolean v2, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    .line 919
    invoke-direct {p0, v2}, Lcom/ache/replay/Hos4$DragPick;->disallow(Z)V

    .line 920
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/ache/replay/Hos4$DragPick;->pick(F)V

    .line 921
    return v2

    .line 916
    :cond_2
    :goto_0
    return v1

    .line 901
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/ache/replay/Hos4$DragPick;->downX:F

    .line 902
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/Hos4$DragPick;->downY:F

    .line 903
    iput-boolean v1, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    .line 904
    const/4 p1, -0x1

    iput p1, p0, Lcom/ache/replay/Hos4$DragPick;->last:I

    .line 905
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onTouch(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 926
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 942
    return v2

    .line 937
    :pswitch_0
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    if-eqz v0, :cond_0

    .line 938
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/ache/replay/Hos4$DragPick;->pick(F)V

    .line 940
    :cond_0
    return v1

    .line 931
    :pswitch_1
    iget-boolean p1, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    .line 932
    iput-boolean v2, p0, Lcom/ache/replay/Hos4$DragPick;->dragging:Z

    .line 933
    const/4 v0, -0x1

    iput v0, p0, Lcom/ache/replay/Hos4$DragPick;->last:I

    .line 934
    invoke-direct {p0, v2}, Lcom/ache/replay/Hos4$DragPick;->disallow(Z)V

    .line 935
    return p1

    .line 928
    :pswitch_2
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
