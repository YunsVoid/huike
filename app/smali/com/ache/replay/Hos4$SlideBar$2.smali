.class Lcom/ache/replay/Hos4$SlideBar$2;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$SlideBar;-><init>(Landroid/content/Context;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$SlideBar;


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$SlideBar;)V
    .locals 0

    .line 1696
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$2;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1699
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$2;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/ache/replay/Hos4$SlideBar;->layoutThumb(Z)V

    .line 1700
    return-void
.end method
