.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadMcTags()V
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
    .line 300
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v0, 0x0

    .line 303
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 304
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 307
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->gameVersions()Lorg/json/JSONArray;

    move-result-object v4

    move v1, v0

    .line 308
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v1, v5, :cond_1

    .line 309
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 310
    const-string v6, "version"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 311
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    const-string v7, "release"

    const-string v8, "version_type"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 313
    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 316
    :cond_1
    const/4 v0, 0x1

    .line 320
    :goto_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v4, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;

    invoke-direct {v4, p0, v2, v3, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;Ljava/util/Map;Ljava/util/Set;Z)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 337
    return-void

    .line 317
    :catch_0
    move-exception v1

    goto :goto_1
.end method
