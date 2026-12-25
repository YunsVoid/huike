.class public final synthetic Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/GlassUi$Wallpaper;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Ljava/util/ArrayList;

.field public final synthetic f$3:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/GlassUi$Wallpaper;Landroid/content/SharedPreferences;Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/GlassUi$Wallpaper;

    iput-object p2, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$3:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$0:Lcom/ache/replay/GlassUi$Wallpaper;

    iget-object v1, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/ache/replay/GlassUi$$ExternalSyntheticLambda0;->f$3:Landroid/view/ViewGroup;

    invoke-static {v0, v1, v2, v3}, Lcom/ache/replay/GlassUi;->lambda$install$2(Lcom/ache/replay/GlassUi$Wallpaper;Landroid/content/SharedPreferences;Ljava/util/ArrayList;Landroid/view/ViewGroup;)Z

    move-result v0

    return v0
.end method
