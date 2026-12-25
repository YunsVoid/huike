.class Lcom/ache/replay/Changelog$1;
.super Ljava/lang/Object;
.source "Changelog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Changelog;->showHistory(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$iIndex:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lcom/ache/replay/Changelog$1;->val$activity:Landroid/app/Activity;

    iput p2, p0, Lcom/ache/replay/Changelog$1;->val$iIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 252
    iget-object p1, p0, Lcom/ache/replay/Changelog$1;->val$activity:Landroid/app/Activity;

    iget v0, p0, Lcom/ache/replay/Changelog$1;->val$iIndex:I

    invoke-static {p1, v0}, Lcom/ache/replay/Changelog;->showVersion(Landroid/app/Activity;I)V

    .line 253
    return-void
.end method
