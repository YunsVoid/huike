.class Lcom/ache/replay/SettingsActivity$19;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildLogList()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;)V
    .locals 0

    .line 845
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 848
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$000(Lcom/ache/replay/SettingsActivity;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 849
    return-void

    .line 851
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result p1

    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/SettingsActivity;->access$000(Lcom/ache/replay/SettingsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 852
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->clear()V

    goto :goto_1

    .line 854
    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/SettingsActivity;->access$000(Lcom/ache/replay/SettingsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 855
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {v0}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 854
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 858
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$19;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$200(Lcom/ache/replay/SettingsActivity;)V

    .line 859
    return-void
.end method
