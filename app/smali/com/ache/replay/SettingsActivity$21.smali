.class Lcom/ache/replay/SettingsActivity$21;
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

.field final synthetic val$groupIndex:I


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 905
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$21;->this$0:Lcom/ache/replay/SettingsActivity;

    iput p2, p0, Lcom/ache/replay/SettingsActivity$21;->val$groupIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 908
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$21;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget v0, p0, Lcom/ache/replay/SettingsActivity$21;->val$groupIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 909
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$21;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget v0, p0, Lcom/ache/replay/SettingsActivity$21;->val$groupIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 911
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$21;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$100(Lcom/ache/replay/SettingsActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget v0, p0, Lcom/ache/replay/SettingsActivity$21;->val$groupIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 913
    :goto_0
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$21;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/SettingsActivity;->access$200(Lcom/ache/replay/SettingsActivity;)V

    .line 914
    return-void
.end method
