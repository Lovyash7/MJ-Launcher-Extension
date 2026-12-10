.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 821
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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
    .line 824
    if-ltz p3, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 825
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V

    .line 827
    :cond_0
    return-void
.end method
