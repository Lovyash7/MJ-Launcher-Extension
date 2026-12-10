.class Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;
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

.field final synthetic val$names:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/RendererConfigDialog$5;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 141
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->val$names:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 143
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cfg:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kSv:Ljava/lang/String;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->val$names:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 144
    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$o:Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 145
    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$kCk:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 146
    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$cb:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 148
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 149
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->this$0:Lgit/artdeell/mojo/ext/RendererConfigDialog$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5;->val$sub:Landroid/widget/TextView;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$5$2;->val$names:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 151
    return-void
.end method
