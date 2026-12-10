.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startSearch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

.field final synthetic val$loader:Ljava/lang/String;

.field final synthetic val$mc:Ljava/lang/String;

.field final synthetic val$offset:I

.field final synthetic val$query:Ljava/lang/String;

.field final synthetic val$sort:Ljava/lang/String;

.field final synthetic val$src:Ljava/lang/String;

.field final synthetic val$tIdx:I

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 614
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$src:Ljava/lang/String;

    iput p3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$tIdx:I

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$query:Ljava/lang/String;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$mc:Ljava/lang/String;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$loader:Ljava/lang/String;

    iput-object p7, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$sort:Ljava/lang/String;

    iput p8, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$offset:I

    iput p9, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 617
    .line 620
    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$src:Ljava/lang/String;

    iget v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$tIdx:I

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$query:Ljava/lang/String;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$mc:Ljava/lang/String;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$loader:Ljava/lang/String;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$sort:Ljava/lang/String;

    iget v6, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->val$offset:I

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentApi;->search(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    move-object v0, v7

    .line 626
    :goto_0
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;

    invoke-direct {v3, p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 657
    return-void

    .line 621
    :catch_0
    move-exception v0

    .line 622
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v1, v7

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
