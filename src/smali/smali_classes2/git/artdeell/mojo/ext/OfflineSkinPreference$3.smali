.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;
.super Ljava/lang/Object;
.source "OfflineSkinPreference.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkinPreference;->detail(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$fill:[Ljava/lang/Runnable;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$user:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 120
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$fill:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/16 v7, 0x48

    const/16 v5, 0x8

    const/4 v4, 0x1

    const/4 v6, 0x0

    .line 122
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 123
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$100(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 124
    if-eqz v0, :cond_0

    .line 125
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 126
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 127
    invoke-virtual {v2, v6}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    .line 128
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 129
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 130
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v7}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$200(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v7}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$200(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 132
    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v5}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$200(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v5}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$200(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v6, v2, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 133
    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v3, "ext_skin"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$300(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$1;

    invoke-direct {v4, p0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$1;-><init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;)V

    invoke-static {v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$500(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v3, "ext_skin_model"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    invoke-static {v0, v5}, Lgit/artdeell/mojo/ext/OfflineSkin;->slim(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ext_model_slim"

    :goto_0
    new-array v5, v6, [Ljava/lang/Object;

    invoke-static {v4, v0, v5}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;

    invoke-direct {v4, p0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;-><init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;)V

    invoke-static {v2, v3, v0, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$500(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v3, "ext_cape"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/OfflineSkin;->capeFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$300(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;

    invoke-direct {v4, p0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;-><init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;)V

    invoke-static {v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$500(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v3, "ext_rules_title"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v4, "ext_rules_body"

    new-array v5, v6, [Ljava/lang/Object;

    .line 157
    invoke-static {v3, v4, v5}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 156
    invoke-static {v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$500(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    return-void

    .line 138
    :cond_1
    const-string v0, "ext_model_classic"

    goto :goto_0
.end method
