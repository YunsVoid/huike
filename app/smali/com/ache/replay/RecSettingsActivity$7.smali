.class Lcom/ache/replay/RecSettingsActivity$7;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Lcom/ache/replay/Hos4$SlideBar$OnSlide;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildDurations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/RecSettingsActivity;


# direct methods
.method constructor <init>(Lcom/ache/replay/RecSettingsActivity;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$7;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSlide(IZ)V
    .locals 1

    .line 399
    iget-object p2, p0, Lcom/ache/replay/RecSettingsActivity$7;->this$0:Lcom/ache/replay/RecSettingsActivity;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/ache/replay/RecSettingsActivity;->access$002(Lcom/ache/replay/RecSettingsActivity;I)I

    .line 400
    const/4 p2, -0x1

    invoke-static {p2}, Lcom/ache/replay/RecSettingsActivity;->access$102(I)I

    .line 401
    iget-object p2, p0, Lcom/ache/replay/RecSettingsActivity$7;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p2, p1}, Lcom/ache/replay/Settings;->setSeconds(Landroid/content/Context;I)V

    .line 402
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$7;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->updateDurTip()V

    .line 403
    return-void
.end method
