.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$res:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 410
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->val$error:Ljava/lang/String;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->val$res:Lorg/json/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 413
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1402(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z

    .line 414
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 424
    :goto_0
    return-void

    .line 417
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->val$error:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 418
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->val$error:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1502(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 423
    :goto_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->val$onDone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 420
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->val$res:Lorg/json/JSONArray;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1002(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 421
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    goto :goto_1
.end method
