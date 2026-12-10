.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 766
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 769
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 770
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->this$1:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 772
    :cond_0
    return-void
.end method
