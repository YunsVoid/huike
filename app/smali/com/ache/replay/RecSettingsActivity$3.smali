.class Lcom/ache/replay/RecSettingsActivity$3;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildQuality()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;

.field final synthetic val$idxRes:I


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$3;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iput p2, p0, Lcom/ache/replay/RecSettingsActivity$3;->val$idxRes:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 201
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$3;->this$0:Lcom/ache/replay/RecSettingsActivity;

    iget v0, p0, Lcom/ache/replay/RecSettingsActivity$3;->val$idxRes:I

    invoke-static {p1, v0}, Lcom/ache/replay/Settings;->setResIndex(Landroid/content/Context;I)V

    .line 202
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$3;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->refreshQuality()V

    .line 203
    return-void
.end method
