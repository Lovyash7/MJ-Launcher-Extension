.class final Lgit/artdeell/mojo/ext/browser/InstallDialog;
.super Ljava/lang/Object;
.source "InstallDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;,
        Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;
    }
.end annotation


# static fields
.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final UI:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 34
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lgit/artdeell/mojo/ext/browser/InstallDialog;->IO:Ljava/util/concurrent/ExecutorService;

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/InstallDialog;->UI:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    return-void
.end method

.method static synthetic access$000(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/List;)V
    .locals 0

    .prologue
    .line 33
    invoke-static {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->loadDeps(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;)Z
    .locals 1

    .prologue
    .line 33
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->dead(Landroid/app/Activity;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .prologue
    .line 33
    invoke-static/range {p0 .. p8}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->build(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 33
    sget-object v0, Lgit/artdeell/mojo/ext/browser/InstallDialog;->UI:Landroid/os/Handler;

    return-object v0
.end method

.method private static build(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lorg/json/JSONObject;",
            "I",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 301
    const/4 v1, 0x1

    move/from16 v0, p2

    if-ne v0, v1, :cond_1

    const/4 v1, 0x1

    move v8, v1

    .line 302
    :goto_0
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 303
    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 304
    const-string v1, "background_material_dark"

    const v2, -0xcfcfd0

    move-object/from16 v0, p0

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    .line 305
    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 304
    invoke-static {v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->flatBorder(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 306
    const/high16 v1, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 308
    new-instance v1, Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 309
    new-instance v11, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 310
    const/4 v2, 0x1

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 311
    invoke-virtual {v1, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 312
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    invoke-static/range {p0 .. p2}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->header(Landroid/app/Activity;Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 316
    const-string v1, "name"

    const-string v2, "version_number"

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p3

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 317
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Versi: "

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p4, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "   \u00b7   MC "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v0, p4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    .line 318
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x0

    .line 317
    move-object/from16 v0, p0

    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 319
    const/4 v2, 0x0

    const/high16 v3, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 320
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 323
    if-eqz v8, :cond_3

    .line 324
    const-string v1, "Modpack akan dipasang sebagai instance baru memakai pemasang modpack bawaan launcher. Progresnya tampil di bagian bawah layar utama launcher."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    .line 326
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x0

    .line 324
    move-object/from16 v0, p0

    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 327
    const/4 v2, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 328
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 350
    :cond_0
    move-object/from16 v0, p0

    invoke-static {v0, v10}, Lgit/artdeell/mojo/ext/browser/PxDialog;->base(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/app/Dialog;

    move-result-object v3

    .line 351
    new-instance v13, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 352
    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 353
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 355
    const/high16 v2, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 356
    invoke-virtual {v10, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    const-string v1, "Batal"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v14

    .line 358
    new-instance v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$4;

    invoke-direct {v1, v3}, Lgit/artdeell/mojo/ext/browser/InstallDialog$4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v14, v1}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 364
    if-eqz v8, :cond_6

    const-string v1, "Pasang"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v15

    .line 365
    new-instance v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;

    move v2, v8

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p7

    move-object/from16 v10, p8

    move/from16 v11, p2

    move-object/from16 v12, p5

    invoke-direct/range {v1 .. v12}, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;-><init>(ZLandroid/app/Dialog;Landroid/app/Activity;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/lang/String;)V

    invoke-virtual {v15, v1}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 394
    const/high16 v2, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 395
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 396
    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 397
    invoke-virtual {v13, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    invoke-virtual {v13, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 400
    const/4 v1, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v3, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog;->sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;Z)V

    .line 401
    return-void

    .line 301
    :cond_1
    const/4 v1, 0x0

    move v8, v1

    goto/16 :goto_0

    .line 317
    :cond_2
    const-string v1, ""

    goto/16 :goto_1

    .line 330
    :cond_3
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 331
    const-string v1, "Dependensi"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->sectionTitle(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    .line 333
    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->depRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;)Landroid/view/View;

    move-result-object v13

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    move-object/from16 v3, p0

    invoke-static/range {v1 .. v7}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 337
    :cond_4
    const-string v1, "Instal untuk versi game mana?"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->sectionTitle(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 339
    const-string v1, "Belum ada instance. Buat instance dulu."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    .line 340
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x0

    .line 339
    move-object/from16 v0, p0

    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 342
    :cond_5
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    .line 343
    new-instance v2, Lgit/artdeell/mojo/ext/browser/PxCheck;

    iget-object v3, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->name:Ljava/lang/String;

    move-object/from16 v0, p6

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    move-object/from16 v0, p0

    invoke-direct {v2, v0, v3}, Lgit/artdeell/mojo/ext/browser/PxCheck;-><init>(Landroid/content/Context;Z)V

    .line 344
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    move-object/from16 v0, p0

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->instRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;Lgit/artdeell/mojo/ext/browser/PxCheck;)Landroid/view/View;

    move-result-object v13

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    move-object/from16 v3, p0

    invoke-static/range {v1 .. v7}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 364
    :cond_6
    const-string v1, "Instal"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2
.end method

.method private static dead(Landroid/app/Activity;)Z
    .locals 1

    .prologue
    .line 59
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static depRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;)Landroid/view/View;
    .locals 11

    .prologue
    .line 224
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 227
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 228
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 229
    new-instance v0, Lgit/artdeell/mojo/ext/browser/PxCheck;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lgit/artdeell/mojo/ext/browser/PxCheck;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    .line 230
    iget-object v8, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xa

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 232
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 233
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->icon:Ljava/lang/String;

    invoke-static {v8, v0}, Lgit/artdeell/mojo/ext/browser/Img;->load(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 234
    const/high16 v0, 0x42400000    # 48.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xa

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 236
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 237
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->source:Ljava/lang/String;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->typeLabel:Ljava/lang/String;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v0, -0x2

    const/4 v1, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 241
    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 240
    invoke-virtual {v9, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 244
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 245
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 246
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->desc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 248
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->desc:Ljava/lang/String;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 249
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 250
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 251
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    :cond_0
    iget-wide v0, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->downloads:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 254
    const-string v1, "ic_px_mj_download"

    iget-wide v2, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->downloads:J

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->fmtCount(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    .line 255
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, 0x41a00000    # 20.0f

    move-object v0, p0

    .line 254
    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v0

    .line 256
    const/4 v1, 0x0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 257
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$2;

    invoke-direct {v0, p1}, Lgit/artdeell/mojo/ext/browser/InstallDialog$2;-><init>(Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;)V

    invoke-static {v7, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 266
    return-object v7
.end method

.method private static header(Landroid/app/Activity;Lorg/json/JSONObject;I)Landroid/view/View;
    .locals 11

    .prologue
    .line 193
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 197
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 198
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 199
    const-string v0, "icon_url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lgit/artdeell/mojo/ext/browser/Img;->load(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 200
    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 206
    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "CurseForge"

    :goto_0
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 207
    sget-object v1, Lgit/artdeell/mojo/ext/browser/ContentApi;->LABELS:[Ljava/lang/String;

    aget-object v1, v1, p2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {p0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 208
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    const/4 v0, -0x2

    const/4 v1, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    const-string v0, "title"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 212
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 213
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 214
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    const-string v0, "description"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 216
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 217
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 218
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    return-object v7

    .line 206
    :cond_0
    const-string v0, "Modrinth"

    goto :goto_0
.end method

.method private static instRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;Lgit/artdeell/mojo/ext/browser/PxCheck;)Landroid/view/View;
    .locals 10

    .prologue
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 270
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v7, v0, v1, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 275
    invoke-static {p0, v5}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v5}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/16 v5, 0xc

    move-object v2, p0

    move v4, v3

    move v6, v3

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 277
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 278
    iget-object v1, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->name:Ljava/lang/String;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v2, v4, v8}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 279
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 280
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 281
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    iget-object v1, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->versionId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 283
    iget-object v1, p1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->versionId:Ljava/lang/String;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v9, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 284
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 285
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 286
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$3;

    invoke-direct {v0, p2}, Lgit/artdeell/mojo/ext/browser/InstallDialog$3;-><init>(Lgit/artdeell/mojo/ext/browser/PxCheck;)V

    invoke-static {v7, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 295
    return-object v7
.end method

.method private static labelOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 166
    const-string v0, "modpack"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 167
    const-string v0, "Modpack"

    .line 175
    :goto_0
    return-object v0

    .line 169
    :cond_0
    const-string v0, "shader"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 170
    const-string v0, "Shader"

    goto :goto_0

    .line 172
    :cond_1
    const-string v0, "resourcepack"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    const-string v0, "Resource Pack"

    goto :goto_0

    .line 175
    :cond_2
    const-string v0, "Mod"

    goto :goto_0
.end method

.method private static loadDeps(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 106
    const-string v0, "dependencies"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 107
    if-nez v2, :cond_1

    .line 163
    :cond_0
    return-void

    .line 110
    :cond_1
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v5

    .line 111
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 112
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 113
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 114
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 115
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 116
    if-eqz v1, :cond_2

    const-string v4, "required"

    const-string v8, "dependency_type"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "project_id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 114
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 119
    :cond_3
    const-string v4, "project_id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 120
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 123
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    const-string v4, "version_id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v1, ""

    :goto_2
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const-string v4, "version_id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 126
    :cond_5
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    const/4 v0, 0x0

    .line 131
    if-eqz v5, :cond_7

    :try_start_0
    invoke-static {v6}, Lgit/artdeell/mojo/ext/browser/CfClient;->projectsInfo(Ljava/util/List;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_3
    move-object v1, v0

    .line 134
    :goto_4
    const/4 v0, 0x0

    move v2, v0

    :goto_5
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    .line 135
    new-instance v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    invoke-direct {v8}, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;-><init>()V

    .line 136
    if-eqz v5, :cond_8

    const-string v0, "CurseForge"

    :goto_6
    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->source:Ljava/lang/String;

    .line 137
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->projectId:Ljava/lang/String;

    .line 138
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->versionId:Ljava/lang/String;

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Dependensi "

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    .line 140
    if-eqz v1, :cond_d

    .line 141
    const/4 v0, 0x0

    move v3, v0

    :goto_7
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_d

    .line 142
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 143
    if-nez v9, :cond_9

    .line 141
    :cond_6
    :goto_8
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_7

    .line 131
    :cond_7
    :try_start_1
    invoke-static {v6}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->projects(Ljava/util/List;)Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_3

    .line 132
    :catch_0
    move-exception v1

    move-object v1, v0

    goto :goto_4

    .line 136
    :cond_8
    const-string v0, "Modrinth"

    goto :goto_6

    .line 146
    :cond_9
    if-eqz v5, :cond_a

    const-string v0, "project_id"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 147
    :goto_9
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 150
    if-eqz v5, :cond_b

    const-string v0, "title"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_a
    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    .line 151
    const-string v0, "description"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->desc:Ljava/lang/String;

    .line 152
    const-string v0, "icon_url"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->icon:Ljava/lang/String;

    .line 153
    const-string v0, "downloads"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->downloads:J

    .line 154
    if-eqz v5, :cond_c

    .line 155
    const-string v0, "type_label"

    const-string v4, "Mod"

    invoke-virtual {v9, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->typeLabel:Ljava/lang/String;

    goto :goto_8

    .line 146
    :cond_a
    const-string v0, "id"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_9

    .line 150
    :cond_b
    const-string v0, "title"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 157
    :cond_c
    const-string v0, "project_type"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->labelOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->typeLabel:Ljava/lang/String;

    goto :goto_8

    .line 161
    :cond_d
    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_5
.end method

.method private static lp(IILandroid/app/Activity;IIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5

    .prologue
    .line 181
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 182
    int-to-float v1, p3

    invoke-static {p2, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v2, p4

    invoke-static {p2, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v3, p5

    invoke-static {p2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v4, p6

    invoke-static {p2, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 183
    return-object v0
.end method

.method private static sectionTitle(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 187
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 188
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 189
    return-object v0
.end method

.method static show(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    .prologue
    .line 64
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const/4 v1, 0x1

    .line 65
    :goto_0
    const-string v0, "Mohon tunggu"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Menyiapkan konfirmasi..."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {p0, v0, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/PxDialog;->progress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    move-result-object v5

    .line 66
    sget-object v10, Lgit/artdeell/mojo/ext/browser/InstallDialog;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    move v2, p2

    move-object v3, p1

    move-object v4, p3

    move-object v6, p0

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;-><init>(ZILorg/json/JSONObject;Lorg/json/JSONObject;Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 103
    return-void

    .line 64
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method
