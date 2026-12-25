.class Lcom/ache/replay/SettingsActivity$23;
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

.field final synthetic val$arrow:Landroid/widget/TextView;

.field final synthetic val$childBox:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 970
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$23;->this$0:Lcom/ache/replay/SettingsActivity;

    iput-object p2, p0, Lcom/ache/replay/SettingsActivity$23;->val$childBox:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/ache/replay/SettingsActivity$23;->val$arrow:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 973
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$23;->val$childBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 974
    :goto_0
    iget-object v1, p0, Lcom/ache/replay/SettingsActivity$23;->val$childBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 975
    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$23;->val$arrow:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string p1, "\u25b8"

    goto :goto_1

    :cond_2
    const-string p1, "\u25be"

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 976
    return-void
.end method
