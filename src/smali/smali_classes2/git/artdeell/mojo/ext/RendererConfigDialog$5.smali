.class Lgit/artdeell/mojo/ext/RendererConfigDialog$5;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererConfigDialog;->row(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$cb:Landroidx/appcompat/widget/AppCompatCheckBox;

.field final synthetic val$cfg:Landroid/content/SharedPreferences;

.field final synthetic val$custom:Z

.field final synthetic val$kCk:Ljava/lang/String;

.field final synthetic val$kCu:Ljava/lang/String;

.field final synthetic val$kSv:Ljava/lang/String;

.field final synthetic val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

.field final synthetic val$sub:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ZLandroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/widget/AppCompatCheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 117
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$custom:Z

    iput-object p2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cfg:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kCu:Ljava/lang/String;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$sub:Landroid/widget/TextView;

    iput-object p7, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kSv:Ljava/lang/String;

    iput-object p8, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kCk:Ljava/lang/String;

    iput-object p9, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cb:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/16 v6, 0x18

    const/4 v2, 0x0

    .line 119
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$custom:Z

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 121
    const v1, 0x80001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 122
    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cfg:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kCu:Ljava/lang/String;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 124
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 125
    iget-object v3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-static {v3, v6}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->access$000(Landroid/content/Context;I)I

    move-result v3

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    const/16 v5, 0x8

    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->access$000(Landroid/content/Context;I)I

    move-result v4

    iget-object v5, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-static {v5, v6}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->access$000(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 126
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    const-string v4, "ext_save"

    new-array v5, v2, [Ljava/lang/Object;

    .line 128
    invoke-static {v3, v4, v5}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;

    invoke-direct {v4, p0, v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;-><init>(Lgit/artdeell/mojo/ext/RendererConfigDialog$5;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    const-string v3, "ext_cancel"

    new-array v2, v2, [Ljava/lang/Object;

    .line 133
    invoke-static {v1, v3, v2}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v7}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 153
    :goto_0
    return-void

    .line 136
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->values:Ljava/util/List;

    new-array v1, v2, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 137
    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cfg:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kSv:Ljava/lang/String;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move v1, v2

    move v3, v2

    .line 139
    :goto_1
    array-length v5, v0

    if-ge v1, v5, :cond_2

    aget-object v5, v0, v1

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v3, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 140
    :cond_2
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->title:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v4, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;

    invoke-direct {v4, p0, v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;-><init>(Lgit/artdeell/mojo/ext/RendererConfigDialog$5;[Ljava/lang/String;)V

    .line 141
    invoke-virtual {v1, v0, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    const-string v3, "ext_cancel"

    new-array v2, v2, [Ljava/lang/Object;

    .line 152
    invoke-static {v1, v3, v2}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v7}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_0
.end method
