.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadProject()V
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
    .line 274
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 277
    const/4 v0, 0x0

    .line 279
    :try_start_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentApi;->project(ILorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 283
    :goto_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;

    invoke-direct {v2, p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 295
    return-void

    .line 280
    :catch_0
    move-exception v1

    goto :goto_0
.end method
