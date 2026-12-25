.class Lcom/ache/replay/SettingsActivity$30;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildAboutCard()Landroid/widget/LinearLayout;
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

    .line 1179
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$30;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1182
    iget-object p1, p0, Lcom/ache/replay/SettingsActivity$30;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/UpdateChecker;->checkNow(Landroid/app/Activity;)V

    .line 1183
    return-void
.end method
