.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;
.super Landroid/widget/BaseAdapter;
.source "ContentDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showMcList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 774
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 777
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 782
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 787
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    .prologue
    .line 792
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    .line 793
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 794
    const/4 v0, 0x0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 795
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 796
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 797
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 798
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v9}, Lgit/artdeell/mojo/ext/browser/Ui;->ripple(Landroid/view/View;)V

    .line 799
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v3

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 800
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    const/high16 v2, 0x41900000    # 18.0f

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    .line 801
    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x1

    .line 800
    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 802
    iget-object v0, v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 803
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    .line 804
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 807
    :cond_0
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 808
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->versions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " versi"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    .line 810
    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x0

    .line 809
    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 811
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 812
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const-string v1, "ic_px_mj_check"

    const/high16 v2, 0x41f00000    # 30.0f

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    .line 813
    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v3

    .line 812
    invoke-static {v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->iconView(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/ImageView;

    move-result-object v7

    .line 814
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I

    move-result v2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    :cond_1
    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 817
    return-object v8
.end method
