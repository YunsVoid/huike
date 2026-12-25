.class public Lcom/ache/replay/GameTagActivity;
.super Landroid/app/Activity;
.source "GameTagActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ache/replay/GameTagActivity$AppItem;,
        Lcom/ache/replay/GameTagActivity$AppPickAdapter;
    }
.end annotation


# instance fields
.field private countTip:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;

.field private nameInput:Landroid/widget/EditText;

.field private pkgInput:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/ache/replay/GameTagActivity;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/ache/replay/GameTagActivity;->addCurrent()V

    return-void
.end method

.method static synthetic access$100(Lcom/ache/replay/GameTagActivity;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/ache/replay/GameTagActivity;->refresh()V

    return-void
.end method

.method private addCurrent()V
    .locals 4

    .line 200
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity;->pkgInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 201
    iget-object v1, p0, Lcom/ache/replay/GameTagActivity;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 202
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    invoke-static {p0, v0, v1}, Lcom/ache/replay/GameTag;->addCustomGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6dfb\u52a0\u81ea\u5b9a\u4e49\u6e38\u620f\uff08\u5305\u540d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ache/replay/ErrorLog;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity;->pkgInput:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 210
    invoke-direct {p0}, Lcom/ache/replay/GameTagActivity;->refresh()V

    .line 211
    const-string v0, "\u5df2\u6dfb\u52a0\uff0c\u4e0b\u6b21\u5f55\u5230\u8fd9\u4e2a\u6e38\u620f\u5c31\u7528\u8fd9\u4e2a\u540d\u5b57"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 213
    :cond_1
    const-string v0, "\u5305\u540d\u683c\u5f0f\u4e0d\u5bf9\uff1a\u53ea\u80fd\u662f\u5b57\u6bcd/\u6570\u5b57/\u70b9/\u4e0b\u5212\u7ebf\uff0c\u5e76\u4e14\u81f3\u5c11\u542b\u4e00\u4e2a\u70b9"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 215
    :goto_0
    return-void

    .line 203
    :cond_2
    :goto_1
    const-string v0, "\u5305\u540d\u548c\u663e\u793a\u540d\u90fd\u8981\u586b"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 204
    return-void
.end method

.method private loadApps()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/ache/replay/GameTagActivity$AppItem;",
            ">;"
        }
    .end annotation

    .line 310
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 312
    :try_start_0
    invoke-virtual {p0}, Lcom/ache/replay/GameTagActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 313
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 314
    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 315
    nop

    .line 316
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 317
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 318
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 319
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v5, :cond_0

    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v5, :cond_1

    .line 320
    goto :goto_0

    .line 322
    :cond_1
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 323
    if-eqz v5, :cond_0

    invoke-virtual {p0}, Lcom/ache/replay/GameTagActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 324
    goto :goto_0

    .line 326
    :cond_2
    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 327
    invoke-virtual {v4, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 328
    new-instance v6, Lcom/ache/replay/GameTagActivity$AppItem;

    if-nez v4, :cond_3

    move-object v4, v5

    goto :goto_1

    :cond_3
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-direct {v6, v5, v4}, Lcom/ache/replay/GameTagActivity$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 329
    goto :goto_0

    .line 330
    :cond_4
    new-instance v1, Lcom/ache/replay/GameTagActivity$6;

    invoke-direct {v1, p0}, Lcom/ache/replay/GameTagActivity$6;-><init>(Lcom/ache/replay/GameTagActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    goto :goto_2

    .line 336
    :catchall_0
    move-exception v1

    .line 338
    :goto_2
    return-object v0
.end method

.method private lpWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 293
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private refresh()V
    .locals 14

    .line 218
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity;->countTip:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "内置识别规则："

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/ache/replay/GameTag;->builtinCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 款游戏。授权后，保存片段时会尝试匹配名称。识别不到的片段归入「未分类」。"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object v0, p0, Lcom/ache/replay/GameTagActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 221
    invoke-static {p0}, Lcom/ache/replay/GameTag;->customGameList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 222
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x655e56

    if-eqz v1, :cond_0

    .line 223
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 224
    const-string v1, "暂无自定义游戏"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 226
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    iget-object v1, p0, Lcom/ache/replay/GameTagActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    return-void

    .line 230
    :cond_0
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 231
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 232
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 234
    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 235
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 236
    if-lez v3, :cond_1

    .line 237
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 239
    :cond_1
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 240
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 242
    aget-object v10, v4, v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 244
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 247
    aget-object v11, v4, v1

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    const/high16 v11, 0x41300000    # 11.0f

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 249
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 250
    invoke-direct {p0}, Lcom/ache/replay/GameTagActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 251
    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {p0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 252
    invoke-virtual {v9, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v7, v1, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 255
    const-string v8, "\u5220\u9664"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 257
    const/16 v8, -0x3695

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 258
    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 259
    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v7, v8, v12, v10, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 260
    const v8, -0xe6e3e0

    invoke-static {p0, v8, v1, v11}, Lcom/ache/replay/Hos4;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 261
    invoke-static {v7, v9}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 262
    new-instance v8, Lcom/ache/replay/GameTagActivity$4;

    invoke-direct {v8, p0, v4}, Lcom/ache/replay/GameTagActivity$4;-><init>(Lcom/ache/replay/GameTagActivity;[Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    iget-object v4, p0, Lcom/ache/replay/GameTagActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 271
    :cond_2
    return-void
.end method


# virtual methods
.method public confirmRemove(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 276
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\u300d\uff1f"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 277
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "删除后恢复默认识别规则，已保存的片段不变。"

    .line 278
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    .line 279
    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u5220\u9664"

    new-instance v1, Lcom/ache/replay/GameTagActivity$5;

    invoke-direct {v1, p0, p1}, Lcom/ache/replay/GameTagActivity$5;-><init>(Lcom/ache/replay/GameTagActivity;Ljava/lang/String;)V

    .line 280
    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 287
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    goto :goto_0

    .line 288
    :catchall_0
    move-exception p1

    .line 290
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 41
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->glowBackground(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 44
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 45
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 46
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->screenWidthDp(Landroid/content/Context;)I

    move-result v4

    .line 47
    const/16 v5, 0x190

    const/16 v6, 0x10

    if-ge v4, v5, :cond_0

    .line 48
    move v4, v6

    goto :goto_0

    .line 50
    :cond_0
    const/16 v5, 0x258

    if-ge v4, v5, :cond_1

    const/16 v4, 0x18

    goto :goto_0

    :cond_1
    const/16 v4, 0x28

    .line 52
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->isLandscape(Landroid/content/Context;)Z

    move-result v5

    .line 53
    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    const/16 v6, 0x1e

    .line 54
    :goto_1
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 56
    int-to-float v8, v4

    .line 57
    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v10, v6

    invoke-static {v0, v10}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    add-int/lit8 v6, v6, 0x6

    int-to-float v6, v6

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v7, v9, v10, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 58
    if-eqz v5, :cond_3

    const/16 v5, 0x2f8

    goto :goto_2

    :cond_3
    const/16 v5, 0x230

    :goto_2
    invoke-static {v0, v5, v4}, Lcom/ache/replay/Hos4;->contentWidth(Landroid/content/Context;II)I

    move-result v4

    .line 59
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    const-string v6, "\u6e38\u620f\u8bc6\u522b"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    const-string v6, "同一应用优先使用自定义名称。修改只影响之后保存的片段。"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->subtitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 63
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GameTagActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 64
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 65
    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    const-string v6, "\u5185\u7f6e"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 69
    const/high16 v8, 0x41900000    # 18.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 70
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 71
    iput-object v10, v0, Lcom/ache/replay/GameTagActivity;->countTip:Landroid/widget/TextView;

    .line 72
    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    const v13, -0x655e56

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v10, v15, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 75
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const-string v6, "\u4ece\u5df2\u5b89\u88c5\u5e94\u7528\u91cc\u9009"

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 80
    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v10, v15, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 82
    const-string v8, "选择已安装的游戏，自动填入包名和应用名称。"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v8, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 86
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 88
    const-string v8, "\u9009\u62e9\u672c\u5730\u5e94\u7528"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    const/4 v10, -0x1

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    const/16 v15, 0x11

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 92
    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v3, v15, v9, v15, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 93
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 94
    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v3, v9}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 95
    new-instance v14, Lcom/ache/replay/GameTagActivity$1;

    invoke-direct {v14, v0}, Lcom/ache/replay/GameTagActivity$1;-><init>(Lcom/ache/replay/GameTagActivity;)V

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v14, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 102
    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 103
    invoke-virtual {v6, v3, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v3, "按包名添加"

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 108
    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v14, v15, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 109
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 110
    iput-object v6, v0, Lcom/ache/replay/GameTagActivity;->pkgInput:Landroid/widget/EditText;

    .line 111
    const-string v9, "\u5305\u540d\uff0c\u4f8b\u5982 com.example.mygame"

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 112
    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 113
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 114
    invoke-virtual {v6, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 115
    const/16 v9, 0x90

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 116
    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 117
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 119
    iput-object v6, v0, Lcom/ache/replay/GameTagActivity;->nameInput:Landroid/widget/EditText;

    .line 120
    const-string v9, "\u663e\u793a\u540d\uff0c\u4f8b\u5982 \u6211\u7684\u6e38\u620f"

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 122
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 123
    invoke-virtual {v6, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 124
    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 125
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GameTagActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 126
    const/high16 v14, 0x41000000    # 8.0f

    invoke-static {v0, v14}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 127
    invoke-virtual {v3, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 129
    const-string v9, "\u6dfb\u52a0"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 131
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 133
    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v12, 0x0

    invoke-virtual {v6, v12, v8, v12, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 134
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 135
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v6, v8}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 136
    new-instance v8, Lcom/ache/replay/GameTagActivity$2;

    invoke-direct {v8, v0}, Lcom/ache/replay/GameTagActivity$2;-><init>(Lcom/ache/replay/GameTagActivity;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 144
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v8, "包名是应用的唯一标识。不清楚包名时，可从已安装应用中选择。"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 148
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 149
    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v6, v8, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 150
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GameTagActivity;->lpWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 151
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    const-string v3, "自定义名称"

    invoke-static {v0, v3}, Lcom/ache/replay/Hos4;->groupLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 157
    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v3, v8, v9, v6, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 158
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    iput-object v6, v0, Lcom/ache/replay/GameTagActivity;->listBox:Landroid/widget/LinearLayout;

    .line 160
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 161
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    const-string v6, "\u5b8c\u6210"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 167
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 169
    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v6, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 170
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->primaryButton(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    const v6, 0x4479c000    # 999.0f

    invoke-static {v3, v6}, Lcom/ache/replay/Hos4;->tappable(Landroid/view/View;F)V

    .line 172
    new-instance v6, Lcom/ache/replay/GameTagActivity$3;

    invoke-direct {v6, v0}, Lcom/ache/replay/GameTagActivity$3;-><init>(Lcom/ache/replay/GameTagActivity;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v0, v9}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 180
    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v3

    .line 182
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 183
    const/high16 v8, 0x41b00000    # 22.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v0, v8}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 185
    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 189
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 192
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 193
    invoke-virtual {v0, v1}, Lcom/ache/replay/GameTagActivity;->setContentView(Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/ache/replay/PageMotion;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 194
    invoke-static {v0, v7}, Lcom/ache/replay/Hos4;->edgeToEdge(Landroid/app/Activity;Landroid/view/View;)V

    .line 195
    invoke-static/range {p0 .. p0}, Lcom/ache/replay/Hos4;->requestMaxRefreshRate(Landroid/app/Activity;)V

    .line 196
    invoke-direct/range {p0 .. p0}, Lcom/ache/replay/GameTagActivity;->refresh()V

    .line 197
    return-void
.end method

.method public showAppPicker()V
    .locals 13

    .line 343
    invoke-direct {p0}, Lcom/ache/replay/GameTagActivity;->loadApps()Ljava/util/ArrayList;

    move-result-object v0

    .line 344
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 345
    const-string v0, "\u6ca1\u8bfb\u5230\u5df2\u5b89\u88c5\u7684\u5e94\u7528"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 346
    return-void

    .line 348
    :cond_0
    const/4 v1, 0x1

    new-array v9, v1, [Z

    aput-boolean v1, v9, v2

    .line 349
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 350
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 351
    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 352
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 354
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 355
    const-string v4, "\u641c\u6e38\u620f\u540d / \u5305\u540d"

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 356
    const v4, -0x655e56

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 357
    const/4 v4, -0x1

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 358
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v10, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 359
    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 360
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 362
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 363
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v1, v2, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 365
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 368
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x43b40000    # 360.0f

    invoke-static {p0, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    new-instance v11, Lcom/ache/replay/GameTagActivity$AppPickAdapter;

    invoke-direct {v11, p0, v0}, Lcom/ache/replay/GameTagActivity$AppPickAdapter;-><init>(Lcom/ache/replay/GameTagActivity;Ljava/util/ArrayList;)V

    .line 370
    invoke-virtual {v2, v11}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 372
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 373
    const-string v4, "\u9009\u62e9\u672c\u5730\u5e94\u7528"

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 374
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    .line 375
    const-string v4, "\u5173\u95ed"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 376
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 378
    new-instance v12, Lcom/ache/replay/GameTagActivity$7;

    move-object v3, v12

    move-object v4, p0

    move-object v5, v11

    move-object v6, v10

    move-object v7, v9

    move-object v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/ache/replay/GameTagActivity$7;-><init>(Lcom/ache/replay/GameTagActivity;Lcom/ache/replay/GameTagActivity$AppPickAdapter;Landroid/widget/EditText;[ZLandroid/widget/TextView;)V

    .line 387
    new-instance v3, Lcom/ache/replay/GameTagActivity$8;

    invoke-direct {v3, p0, v9, v12}, Lcom/ache/replay/GameTagActivity$8;-><init>(Lcom/ache/replay/GameTagActivity;[ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    new-instance v1, Lcom/ache/replay/GameTagActivity$9;

    invoke-direct {v1, p0, v12}, Lcom/ache/replay/GameTagActivity$9;-><init>(Lcom/ache/replay/GameTagActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 408
    new-instance v1, Lcom/ache/replay/GameTagActivity$10;

    invoke-direct {v1, p0, v11, v0}, Lcom/ache/replay/GameTagActivity$10;-><init>(Lcom/ache/replay/GameTagActivity;Lcom/ache/replay/GameTagActivity$AppPickAdapter;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 423
    invoke-interface {v12}, Ljava/lang/Runnable;->run()V

    .line 424
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 425
    return-void
.end method

.method public onBackPressed()V
    .locals 0
    invoke-static {p0}, Lcom/ache/replay/PageMotion;->close(Landroid/app/Activity;)V
    return-void
.end method
