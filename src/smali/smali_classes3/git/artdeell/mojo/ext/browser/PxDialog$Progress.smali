.class final Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;
.super Ljava/lang/Object;
.source "PxDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/PxDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Progress"
.end annotation


# instance fields
.field private final barFill:Landroid/view/View;

.field private final barRest:Landroid/view/View;

.field private final dialog:Landroid/app/Dialog;

.field private indeterminate:Z

.field private final msgTv:Landroid/widget/TextView;

.field private final titleTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x1

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->indeterminate:Z

    .line 31
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->dialog:Landroid/app/Dialog;

    .line 32
    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->titleTv:Landroid/widget/TextView;

    .line 33
    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->msgTv:Landroid/widget/TextView;

    .line 34
    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barFill:Landroid/view/View;

    .line 35
    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barRest:Landroid/view/View;

    .line 36
    return-void
.end method

.method private setWeights(FF)V
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barFill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 63
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barRest:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 64
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barFill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 65
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->barRest:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 66
    return-void
.end method


# virtual methods
.method dismiss()V
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 74
    return-void
.end method

.method isShowing()Z
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method setIndeterminate(Z)V
    .locals 2

    .prologue
    .line 47
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->indeterminate:Z

    .line 48
    if-eqz p1, :cond_0

    .line 49
    const v0, 0x3eb33333    # 0.35f

    const v1, 0x3f266666    # 0.65f

    invoke-direct {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->setWeights(FF)V

    .line 51
    :cond_0
    return-void
.end method

.method setMessage(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->msgTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    return-void
.end method

.method setPercent(I)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 54
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->indeterminate:Z

    if-eqz v0, :cond_0

    .line 55
    iput-boolean v1, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->indeterminate:Z

    .line 57
    :cond_0
    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 58
    int-to-float v1, v0

    rsub-int/lit8 v0, v0, 0x64

    int-to-float v0, v0

    invoke-direct {p0, v1, v0}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->setWeights(FF)V

    .line 59
    return-void
.end method

.method setTitle(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    return-void
.end method
