.class Lcom/ache/replay/SettingsActivity$22;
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

.field final synthetic val$full:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 957
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$22;->this$0:Lcom/ache/replay/SettingsActivity;

    iput-object p2, p0, Lcom/ache/replay/SettingsActivity$22;->val$full:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 960
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$22;->this$0:Lcom/ache/replay/SettingsActivity;

    iget-object v0, p0, Lcom/ache/replay/SettingsActivity$22;->val$full:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/ache/replay/SettingsActivity;->access$300(Lcom/ache/replay/SettingsActivity;Ljava/lang/String;)V

    .line 961
    return-void
.end method
