.class Lcom/ache/replay/SettingsActivity$20;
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

    .line 868
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$20;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 871
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$20;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/SettingsActivity;->exportSelected()V

    .line 872
    return-void
.end method
