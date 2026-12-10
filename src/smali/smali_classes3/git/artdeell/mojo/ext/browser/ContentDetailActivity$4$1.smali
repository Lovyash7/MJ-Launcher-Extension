.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

.field final synthetic val$loaded:Z

.field final synthetic val$order:Ljava/util/Map;

.field final synthetic val$rel:Ljava/util/Set;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;Ljava/util/Map;Ljava/util/Set;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 320
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$order:Ljava/util/Map;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$rel:Ljava/util/Set;

    iput-boolean p4, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$loaded:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 323
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 335
    :cond_0
    :goto_0
    return-void

    .line 326
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$order:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 327
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$rel:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 328
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-boolean v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->val$loaded:Z

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$902(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z

    .line 329
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 330
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    .line 331
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 332
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    goto :goto_0
.end method
