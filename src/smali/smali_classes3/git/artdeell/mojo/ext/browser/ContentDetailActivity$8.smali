.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

.field final synthetic val$heart:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 592
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->val$heart:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    .line 595
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->isFav(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 596
    :goto_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->setFav(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 597
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->val$heart:Landroid/widget/ImageView;

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/ImageView;)V

    .line 598
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    if-eqz v0, :cond_1

    const-string v0, "Ditambahkan ke favorit"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1900(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)V

    .line 599
    return-void

    .line 595
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 598
    :cond_1
    const-string v0, "Dihapus dari favorit"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
