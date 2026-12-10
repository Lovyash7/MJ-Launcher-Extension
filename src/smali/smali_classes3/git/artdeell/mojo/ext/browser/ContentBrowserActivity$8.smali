.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;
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
    .line 375
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 378
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-static {v3, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1602(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)Z

    .line 379
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v4

    invoke-static {v0, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->styleChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    .line 380
    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v5

    .line 381
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ic_px_mj_heart"

    .line 382
    :goto_1
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v3

    if-eqz v3, :cond_2

    const v3, -0x905b

    .line 380
    :goto_2
    invoke-static {v4, v5, v0, v1, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V

    .line 383
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)V

    .line 384
    return-void

    :cond_0
    move v0, v2

    .line 378
    goto :goto_0

    .line 381
    :cond_1
    const-string v0, "ic_px_mj_heart_outline"

    goto :goto_1

    .line 382
    :cond_2
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    goto :goto_2
.end method
