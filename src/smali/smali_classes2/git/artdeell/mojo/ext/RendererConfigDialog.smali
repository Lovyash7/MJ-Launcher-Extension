.class public final Lgit/artdeell/mojo/ext/RendererConfigDialog;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"


# static fields
.field private static final GRAY:I = -0x4c4c4d

.field private static final WHITE:I = -0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;I)I
    .locals 1

    .prologue
    .line 22
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 22
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->valueOrNone(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 3

    .prologue
    .line 28
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method private static row(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;)Landroid/view/View;
    .locals 12

    .prologue
    const/16 v6, 0x10

    const/16 v3, 0xc

    const/4 v5, 0x1

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 65
    const-string v0, "tg2_"

    iget-object v1, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v0, p2, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ck_"

    iget-object v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, p2, v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 66
    const-string v1, "sv_"

    iget-object v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, p2, v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "cu_"

    iget-object v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, p2, v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 67
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 69
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 70
    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v10, v9, v1, v9, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 71
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x101030e

    invoke-virtual {v2, v3, v1, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 73
    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 75
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->title:Ljava/lang/String;

    const/4 v3, -0x1

    invoke-static {p0, v2, v6, v3}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const-string v2, ""

    const/16 v3, 0xe

    const v5, -0x4c4c4d

    invoke-static {p0, v2, v3, v5}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 79
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    const-string v1, "Toggleable"

    iget-object v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    new-instance v1, Landroidx/appcompat/widget/SwitchCompat;

    invoke-direct {v1, p0}, Landroidx/appcompat/widget/SwitchCompat;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v1, v11}, Landroidx/appcompat/widget/SwitchCompat;->setTextOn(Ljava/lang/CharSequence;)V

    .line 86
    invoke-virtual {v1, v11}, Landroidx/appcompat/widget/SwitchCompat;->setTextOff(Ljava/lang/CharSequence;)V

    .line 87
    invoke-virtual {v1, v11}, Landroidx/appcompat/widget/SwitchCompat;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    invoke-virtual {v1, v9}, Landroidx/appcompat/widget/SwitchCompat;->setClickable(Z)V

    .line 89
    invoke-virtual {v1, v9}, Landroidx/appcompat/widget/SwitchCompat;->setFocusable(Z)V

    .line 90
    iget-boolean v2, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->toggle:Z

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 91
    const/16 v2, 0x8

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 92
    new-instance v2, Lgit/artdeell/mojo/ext/RendererConfigDialog$2;

    invoke-direct {v2, p1, v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog$2;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 97
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$3;

    invoke-direct {v0, v1}, Lgit/artdeell/mojo/ext/RendererConfigDialog$3;-><init>(Landroidx/appcompat/widget/SwitchCompat;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v0, v10

    .line 155
    :goto_0
    return-object v0

    .line 104
    :cond_1
    const-string v0, "Customizable"

    iget-object v1, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 105
    new-instance v9, Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-direct {v9, p0}, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;)V

    .line 106
    if-nez v1, :cond_2

    iget-object v0, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    .line 107
    iget-object v0, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p1, v8, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v9, v0}, Landroidx/appcompat/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 108
    new-instance v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;

    invoke-direct {v0, p1, v8}, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Landroidx/appcompat/widget/AppCompatCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 113
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    :cond_2
    if-eqz v1, :cond_3

    iget-object v0, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->valueOrNone(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    new-instance v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v9}, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;-><init>(ZLandroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/widget/AppCompatCheckBox;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v0, v10

    .line 155
    goto :goto_0

    .line 116
    :cond_3
    iget-object v0, p3, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {p1, v7, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public static show(Landroid/content/Context;)V
    .locals 9

    .prologue
    const/16 v6, 0x18

    const/4 v7, 0x4

    const/4 v8, 0x0

    .line 40
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "renderer"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-static {v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->find(Ljava/lang/String;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    move-result-object v2

    .line 42
    if-eqz v2, :cond_0

    iget-object v0, v2, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    :cond_0
    :goto_0
    return-void

    .line 43
    :cond_1
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    .line 45
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 46
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 47
    invoke-static {p0, v6}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p0, v7}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v6}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v0, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 48
    iget-object v0, v2, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    invoke-static {p0, v3, v1, v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->row(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 49
    :cond_2
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 52
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "ext_cfg_title"

    new-array v4, v8, [Ljava/lang/Object;

    .line 53
    invoke-static {p0, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 54
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "ext_close"

    new-array v3, v8, [Ljava/lang/Object;

    .line 55
    invoke-static {p0, v1, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "ext_reset"

    new-array v3, v8, [Ljava/lang/Object;

    .line 56
    invoke-static {p0, v1, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;

    invoke-direct {v3, v2, p0}, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;-><init>(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Landroid/content/Context;)V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 32
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    const/4 v1, 0x2

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 35
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    return-object v0
.end method

.method private static valueOrNone(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 159
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "ext_empty_value"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
