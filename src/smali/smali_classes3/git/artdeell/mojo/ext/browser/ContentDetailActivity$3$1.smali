.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

.field final synthetic val$res:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 283
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->val$res:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 286
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->val$res:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    .line 293
    :cond_0
    :goto_0
    return-void

    .line 289
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->val$res:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$302(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 290
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v0

    if-nez v0, :cond_0

    .line 291
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$500(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    goto :goto_0
.end method
