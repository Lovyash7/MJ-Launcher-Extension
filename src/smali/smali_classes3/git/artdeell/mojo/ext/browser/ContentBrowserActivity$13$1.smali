.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$loaded:Ljava/util/List;

.field final synthetic val$rel:Ljava/util/List;

.field final synthetic val$selName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 477
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$loaded:Ljava/util/List;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$selName:Ljava/lang/String;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$rel:Ljava/util/List;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$all:Ljava/util/List;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 480
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 505
    :goto_0
    return-void

    .line 483
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 484
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$loaded:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 485
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;

    move-result-object v0

    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const v3, 0x1090009

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    .line 486
    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 485
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 487
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$selName:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 488
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 489
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$selName:Ljava/lang/String;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 490
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 495
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 496
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$rel:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 497
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 498
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$all:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 499
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)V

    .line 500
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    .line 501
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$error:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 502
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->val$error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (filter versi tidak tersedia)"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 504
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    goto/16 :goto_0

    .line 488
    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_1
.end method
