.class Lgit/artdeell/mojo/ext/RendererConfigDialog$1;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererConfigDialog;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 56
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;->val$info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 58
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;->val$info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/ExtRenderers;->clearDefs(Lgit/artdeell/mojo/ext/ExtRenderers$Info;)V

    .line 59
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$1;->val$ctx:Landroid/content/Context;

    const-string v2, "ext_reset_done"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 60
    return-void
.end method
