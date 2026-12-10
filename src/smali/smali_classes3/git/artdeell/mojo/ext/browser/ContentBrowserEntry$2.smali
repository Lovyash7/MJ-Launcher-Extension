.class Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final v:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$2;->v:Landroid/view/View;
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$2;->v:Landroid/view/View;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v2, "startType"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
