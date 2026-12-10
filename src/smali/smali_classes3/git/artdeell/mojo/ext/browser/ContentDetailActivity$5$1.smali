.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 372
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 375
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 382
    :cond_0
    :goto_0
    return-void

    .line 378
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->val$b:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$1302(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 379
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I

    move-result v0

    if-nez v0, :cond_0

    .line 380
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$500(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    goto :goto_0
.end method
