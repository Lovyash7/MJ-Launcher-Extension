.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showMcList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

.field final synthetic val$relBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 727
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->val$relBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 730
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2102(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z

    .line 731
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->val$relBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->styleChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    .line 732
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->val$relBtn:Landroid/widget/TextView;

    const-string v2, "ic_px_mj_check"

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v3

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    .line 733
    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v4

    .line 732
    invoke-static {v0, v1, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V

    .line 734
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    .line 735
    return-void

    .line 730
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
