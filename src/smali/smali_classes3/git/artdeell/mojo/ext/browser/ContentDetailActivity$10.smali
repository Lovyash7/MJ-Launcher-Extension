.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;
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

.field final synthetic val$l:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 676
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;->val$l:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 680
    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;->val$l:[Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 684
    :goto_0
    return-void

    .line 681
    :catch_0
    move-exception v0

    .line 682
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const-string v1, "Tidak ada aplikasi untuk membuka link ini."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1900(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)V

    goto :goto_0
.end method
