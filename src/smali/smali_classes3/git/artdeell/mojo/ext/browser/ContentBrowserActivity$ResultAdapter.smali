.class final Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;
.super Landroid/widget/BaseAdapter;
.source "ContentBrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ResultAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;


# direct methods
.method private constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 663
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;)V
    .locals 0

    .prologue
    .line 663
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 666
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 671
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 676
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    .prologue
    const/high16 v2, 0x40400000    # 3.0f

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/high16 v6, 0x41200000    # 10.0f

    const/4 v9, 0x0

    .line 684
    if-nez p2, :cond_1

    .line 685
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 686
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v1

    invoke-virtual {p2, v9, v0, v9, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 687
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 688
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 689
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/Ui;->ripple(Landroid/view/View;)V

    .line 690
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v3

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 691
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 692
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 693
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const/high16 v5, 0x42600000    # 56.0f

    invoke-static {v3, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 694
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 695
    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 697
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 698
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const-string v2, ""

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v6, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v6}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v6

    invoke-static {v0, v2, v3, v6, v10}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 699
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const-string v3, ""

    const/high16 v6, 0x41400000    # 12.0f

    iget-object v7, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v7}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v7

    invoke-static {v0, v3, v6, v7, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 700
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const-string v6, ""

    const/high16 v7, 0x41500000    # 13.0f

    iget-object v8, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v8}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v8

    invoke-static {v0, v6, v7, v8, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 701
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 702
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 703
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 704
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 705
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 706
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    const/4 v4, 0x4

    new-array v4, v4, [Landroid/view/View;

    aput-object v1, v4, v9

    aput-object v2, v4, v10

    aput-object v3, v4, v11

    const/4 v5, 0x3

    aput-object v0, v4, v5

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    move-object v4, v0

    .line 718
    :goto_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 719
    const-string v5, "title"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 720
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "oleh "

    invoke-static/range {v5 .. v5}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "author"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  \u00b7  "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "downloads"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->fmtCount(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " unduhan"

    invoke-static/range {v5 .. v5}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    const-string v2, "description"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 722
    const-string v2, "icon_url"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 723
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 724
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 725
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 726
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2, v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 728
    :cond_0
    return-object p2

    .line 711
    :cond_1
    check-cast p2, Landroid/widget/LinearLayout;

    .line 712
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/View;

    .line 713
    aget-object v1, v0, v9

    check-cast v1, Landroid/widget/ImageView;

    .line 714
    aget-object v2, v0, v10

    check-cast v2, Landroid/widget/TextView;

    .line 715
    aget-object v3, v0, v11

    check-cast v3, Landroid/widget/TextView;

    .line 716
    const/4 v4, 0x3

    aget-object v0, v0, v4

    check-cast v0, Landroid/widget/TextView;

    move-object v4, v0

    goto/16 :goto_0
.end method
