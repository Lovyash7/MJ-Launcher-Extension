.class final Lgit/artdeell/mojo/ext/browser/PxCheck;
.super Landroid/widget/FrameLayout;
.source "PxCheck.java"


# instance fields
.field private checked:Z

.field private final mark:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 4

    .prologue
    const/high16 v3, 0x41b00000    # 22.0f

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 16
    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/Ui;->bg(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->flatBorder(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 17
    const-string v0, "ic_px_mj_check"

    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-static {p1, v0, v3, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->iconView(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->mark:Landroid/widget/ImageView;

    .line 18
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {p1, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 19
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->mark:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 20
    invoke-virtual {p0, p2}, Lgit/artdeell/mojo/ext/browser/PxCheck;->setChecked(Z)V

    .line 21
    new-instance v0, Lgit/artdeell/mojo/ext/browser/PxCheck$1;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/ext/browser/PxCheck$1;-><init>(Lgit/artdeell/mojo/ext/browser/PxCheck;)V

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 27
    return-void
.end method


# virtual methods
.method isChecked()Z
    .locals 1

    .prologue
    .line 30
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->checked:Z

    return v0
.end method

.method setChecked(Z)V
    .locals 2

    .prologue
    .line 34
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->checked:Z

    .line 35
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->mark:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 36
    return-void

    .line 35
    :cond_0
    const/4 v0, 0x4

    goto :goto_0
.end method

.method toggle()V
    .locals 1

    .prologue
    .line 39
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/PxCheck;->checked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->setChecked(Z)V

    .line 40
    return-void

    .line 39
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
