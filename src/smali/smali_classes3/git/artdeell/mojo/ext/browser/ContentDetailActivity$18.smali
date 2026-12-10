.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showVersions(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 948
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 951
    if-ltz p3, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 952
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3500(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    .line 953
    invoke-static {v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    iget-object v6, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    move-result-object v6

    iget-object v6, v6, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    iget-object v7, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    move-result-object v7

    iget-object v7, v7, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    .line 952
    invoke-static/range {v0 .. v7}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->install(Landroid/app/Activity;Lorg/json/JSONObject;ILjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 955
    :cond_0
    return-void
.end method
