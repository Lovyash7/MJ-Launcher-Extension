.class final Lgit/artdeell/mojo/ext/browser/PxDialog;
.super Ljava/lang/Object;
.source "PxDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method private static addButton(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 5

    .prologue
    .line 143
    invoke-static {p0, p2}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v0

    .line 144
    invoke-virtual {v0, p3}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 146
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 147
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    return-void
.end method

.method static base(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/app/Dialog;
    .locals 4

    .prologue
    .line 86
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 87
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 88
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 89
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 90
    if-eqz v1, :cond_0

    .line 91
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 93
    :cond_0
    return-object v0
.end method

.method private static box(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/widget/LinearLayout;
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v5, 0x0

    .line 115
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->dialogBg(Landroid/app/Activity;)I

    move-result v1

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->flatBorder(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 118
    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, p1, v1, v2, v7}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 120
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    if-eqz p2, :cond_0

    .line 122
    const-string v1, ""

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v6, v2, v5}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 123
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v5, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    const/4 v2, 0x0

    const v3, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 126
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    :cond_0
    return-object v0
.end method

.method private static buttons(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 4

    .prologue
    .line 132
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 135
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 138
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    return-object v0
.end method

.method static confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .prologue
    .line 169
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->dead(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    :goto_0
    return-void

    .line 172
    :cond_0
    invoke-static {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->box(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 173
    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->base(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/app/Dialog;

    move-result-object v1

    .line 174
    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->buttons(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 175
    new-instance v2, Lgit/artdeell/mojo/ext/browser/PxDialog$2;

    invoke-direct {v2, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog$2;-><init>(Landroid/app/Dialog;)V

    invoke-static {p0, v0, p3, v2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->addButton(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 181
    new-instance v2, Lgit/artdeell/mojo/ext/browser/PxDialog$3;

    invoke-direct {v2, v1, p5}, Lgit/artdeell/mojo/ext/browser/PxDialog$3;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-static {p0, v0, p4, v2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->addButton(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 190
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 191
    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog;->sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;)V

    goto :goto_0
.end method

.method private static dead(Landroid/app/Activity;)Z
    .locals 1

    .prologue
    .line 78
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

.method private static dialogBg(Landroid/app/Activity;)I
    .locals 2

    .prologue
    .line 82
    const-string v0, "background_material_dark"

    const v1, -0xcfcfd0

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static info(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 4

    .prologue
    .line 151
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->dead(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    :goto_0
    return-void

    .line 154
    :cond_0
    invoke-static {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->box(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 155
    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->base(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/app/Dialog;

    move-result-object v1

    .line 156
    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->buttons(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 157
    const-string v2, "OK"

    new-instance v3, Lgit/artdeell/mojo/ext/browser/PxDialog$1;

    invoke-direct {v3, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog$1;-><init>(Landroid/app/Dialog;)V

    invoke-static {p0, v0, v2, v3}, Lgit/artdeell/mojo/ext/browser/PxDialog;->addButton(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 163
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 164
    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog;->sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;)V

    goto :goto_0
.end method

.method static progress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;
    .locals 10

    .prologue
    const/high16 v9, 0x41600000    # 14.0f

    const/4 v8, -0x1

    const/4 v7, 0x0

    .line 197
    const-string v0, ""

    invoke-static {p0, p1, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->box(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 198
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 199
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 204
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 205
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 206
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 207
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3eb33333    # 0.35f

    invoke-direct {v1, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f266666    # 0.65f

    invoke-direct {v1, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 210
    invoke-static {p0, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v1, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 211
    invoke-static {p0, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 212
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->base(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/app/Dialog;

    move-result-object v1

    .line 215
    invoke-virtual {v1, v7}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 216
    if-eqz p3, :cond_0

    .line 217
    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->buttons(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 218
    new-instance v6, Lgit/artdeell/mojo/ext/browser/PxDialog$4;

    invoke-direct {v6, p4}, Lgit/artdeell/mojo/ext/browser/PxDialog$4;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p0, v0, p3, v6}, Lgit/artdeell/mojo/ext/browser/PxDialog;->addButton(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 227
    :cond_0
    new-instance v0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-direct/range {v0 .. v5}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;-><init>(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V

    .line 228
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->dead(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 229
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 230
    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog;->sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;)V

    .line 232
    :cond_1
    return-object v0
.end method

.method static sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 1

    .prologue
    .line 97
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog;->sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;Z)V

    .line 98
    return-void
.end method

.method static sizeWindow(Landroid/app/Activity;Landroid/app/Dialog;Z)V
    .locals 4

    .prologue
    .line 101
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 102
    if-nez v0, :cond_0

    .line 112
    :goto_0
    return-void

    .line 105
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 106
    if-eqz p2, :cond_1

    .line 107
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f70a3d7    # 0.94f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/view/Window;->setLayout(II)V

    goto :goto_0

    .line 110
    :cond_1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/high16 v2, 0x43e60000    # 460.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 111
    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    goto :goto_0
.end method
