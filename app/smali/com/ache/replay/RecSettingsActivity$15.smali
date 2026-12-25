.class Lcom/ache/replay/RecSettingsActivity$15;
.super Ljava/lang/Object;
.source "RecSettingsActivity.java"

# interfaces
.implements Lcom/ache/replay/Hos4$SlideBar$OnSlide;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/RecSettingsActivity;->buildStorage()V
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

    .line 725
    iput-object p1, p0, Lcom/ache/replay/RecSettingsActivity$15;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSlide(IZ)V
    .locals 1

    .line 728
    iget-object v0, p0, Lcom/ache/replay/RecSettingsActivity$15;->this$0:Lcom/ache/replay/RecSettingsActivity;

    mul-int/lit16 p1, p1, 0x400

    invoke-static {v0, p1}, Lcom/ache/replay/Settings;->setMaxMb(Landroid/content/Context;I)V

    .line 729
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$15;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-virtual {p1}, Lcom/ache/replay/RecSettingsActivity;->refreshStorage()V

    .line 730
    if-eqz p2, :cond_0

    .line 731
    iget-object p1, p0, Lcom/ache/replay/RecSettingsActivity$15;->this$0:Lcom/ache/replay/RecSettingsActivity;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->cleanOldClips(Landroid/content/Context;)V

    .line 733
    :cond_0
    return-void
.end method
