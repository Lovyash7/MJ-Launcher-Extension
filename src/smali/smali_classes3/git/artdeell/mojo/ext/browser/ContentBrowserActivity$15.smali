.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->loadIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 738
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 741
    const/4 v2, 0x0

    .line 743
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 744
    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 745
    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 746
    const-string v1, "User-Agent"

    const-string v3, "MJLauncherExtension/1.0 (content browser)"

    invoke-virtual {v0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 748
    :try_start_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v3, 0xc8

    if-ne v1, v3, :cond_0

    .line 749
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v1

    .line 751
    :try_start_2
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v2

    .line 753
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 757
    :cond_0
    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    .line 761
    :goto_0
    if-nez v2, :cond_1

    .line 774
    :goto_1
    return-void

    .line 753
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 754
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 757
    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 758
    throw v1
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    .line 759
    :catch_0
    move-exception v0

    goto :goto_0

    .line 765
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$3300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 766
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;

    invoke-direct {v1, p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1
.end method
