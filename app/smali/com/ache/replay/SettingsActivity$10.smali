.class Lcom/ache/replay/SettingsActivity$10;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lcom/ache/replay/Hos4$SlideBar$OnSlide;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/SettingsActivity;->buildBall(Landroid/widget/LinearLayout;)V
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

    .line 555
    iput-object p1, p0, Lcom/ache/replay/SettingsActivity$10;->this$0:Lcom/ache/replay/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSlide(IZ)V
    .locals 0

    .line 558
    iget-object p2, p0, Lcom/ache/replay/SettingsActivity$10;->this$0:Lcom/ache/replay/SettingsActivity;

    mul-int/lit8 p1, p1, 0xa

    invoke-static {p2, p1}, Lcom/ache/replay/Settings;->setBallAlpha(Landroid/content/Context;I)V

    .line 559
    return-void
.end method
