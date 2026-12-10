.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 362
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 365
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I

    move-result v1

    .line 366
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const-string v0, "curseforge"

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "modrinth"

    :goto_0
    invoke-static {v2, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1102(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 368
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const-string v2, "mj_content_browser"

    invoke-virtual {v0, v2, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "source"

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 369
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;I)V

    .line 371
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sumber: "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)V

    .line 372
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)V

    .line 373
    return-void

    .line 367
    :cond_0
    const-string v0, "curseforge"

    goto :goto_0
.end method
