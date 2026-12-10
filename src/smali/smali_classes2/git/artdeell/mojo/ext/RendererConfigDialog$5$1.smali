.class Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/RendererConfigDialog$5;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 128
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 130
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cfg:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kCu:Ljava/lang/String;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 131
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$sub:Landroid/widget/TextView;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->access$100(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    return-void
.end method
