.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadVersions(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

.field final synthetic val$onDone:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 398
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->val$onDone:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 401
    .line 404
    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentApi;->versions(ILorg/json/JSONObject;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    move-object v0, v1

    .line 410
    :goto_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;

    invoke-direct {v3, p0, v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;Ljava/lang/String;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 426
    return-void

    .line 405
    :catch_0
    move-exception v0

    .line 406
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
