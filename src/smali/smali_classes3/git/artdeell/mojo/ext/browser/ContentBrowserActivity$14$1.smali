.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$result:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 626
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$error:Ljava/lang/String;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$result:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v0, 0x0

    const v5, -0x9495

    .line 629
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$token:I

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 655
    :cond_0
    :goto_0
    return-void

    .line 632
    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Lcom/kdt/mcgui/MineButton;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/kdt/mcgui/MineButton;->setEnabled(Z)V

    .line 633
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$error:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 634
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 635
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gagal mencari: "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Periksa koneksi internet lalu tekan Cari."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 639
    :cond_2
    :try_start_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$result:Lorg/json/JSONObject;

    const-string v2, "hits"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move v1, v0

    .line 640
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 641
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 640
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 643
    :cond_3
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->val$result:Lorg/json/JSONObject;

    const-string v3, "total_hits"

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3002(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 649
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->notifyDataSetChanged()V

    .line 650
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Lcom/kdt/mcgui/MineButton;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I

    move-result v3

    if-ge v2, v3, :cond_4

    :goto_2
    invoke-virtual {v1, v0}, Lcom/kdt/mcgui/MineButton;->setVisibility(I)V

    .line 651
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tidak ada hasil di "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". Coba ubah kata kunci, filter, atau sumber."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 651
    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 644
    :catch_0
    move-exception v0

    .line 645
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 646
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Respons server tidak dikenali."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 650
    :cond_4
    const/16 v0, 0x8

    goto :goto_2

    .line 653
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dari "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hasil di "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". Ketuk item untuk membuka detail."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3
.end method
