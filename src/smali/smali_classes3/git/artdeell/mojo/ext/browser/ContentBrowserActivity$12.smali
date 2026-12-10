.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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
    .line 405
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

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
    .line 408
    if-ltz p3, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 409
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$1900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Lorg/json/JSONObject;)V

    .line 411
    :cond_0
    return-void
.end method
