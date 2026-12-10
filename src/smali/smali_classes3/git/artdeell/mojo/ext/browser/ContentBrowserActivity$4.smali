.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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
    .line 328
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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
    .line 331
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;

    move-result-object v0

    if-ne p1, v0, :cond_0

    if-ltz p3, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)[I

    move-result-object v0

    array-length v0, v0

    if-ge p3, v0, :cond_0

    .line 332
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;

    move-result-object v1

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)[I

    move-result-object v0

    aget v0, v0, p3

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentApi;->usesLoader(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 334
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    .line 335
    return-void

    .line 332
    :cond_1
    const/16 v0, 0x8

    goto :goto_0
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 339
    return-void
.end method
