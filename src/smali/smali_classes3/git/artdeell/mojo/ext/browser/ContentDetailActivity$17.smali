.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;
.super Landroid/widget/BaseAdapter;
.source "ContentDetailActivity.java"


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
    .line 926
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 929
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 934
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 939
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .prologue
    .line 944
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-nez p1, :cond_0

    const/4 v1, 0x1

    :goto_0
    invoke-static {v2, v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method
