.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->loadInitialData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 437
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/4 v1, 0x0

    .line 440
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 443
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/instances/Instances;->loadAllInstances()Ljava/util/List;

    move-result-object v0

    .line 444
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/instances/Instance;

    .line 445
    new-instance v5, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;

    const/4 v3, 0x0

    invoke-direct {v5, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;)V

    .line 446
    iget-object v3, v0, Lgit/artdeell/mojo/instances/Instance;->name:Ljava/lang/String;

    if-nez v3, :cond_1

    const-string v3, "(tanpa nama)"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    iput-object v3, v5, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->name:Ljava/lang/String;

    .line 447
    iget-object v3, v0, Lgit/artdeell/mojo/instances/Instance;->versionId:Ljava/lang/String;

    iput-object v3, v5, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->versionId:Ljava/lang/String;

    .line 448
    invoke-virtual {v0}, Lgit/artdeell/mojo/instances/Instance;->getGameDirectory()Ljava/io/File;

    move-result-object v0

    iput-object v0, v5, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->gameDir:Ljava/io/File;

    .line 449
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 455
    :catch_0
    move-exception v0

    move-object v3, v1

    .line 460
    :goto_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 461
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 464
    :try_start_1
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->gameVersions()Lorg/json/JSONArray;

    move-result-object v6

    .line 465
    const/4 v0, 0x0

    :goto_3
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v0, v7, :cond_3

    .line 466
    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 467
    const-string v8, "version"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 468
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    const-string v9, "release"

    const-string v10, "version_type"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 470
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 465
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 446
    :cond_1
    :try_start_2
    iget-object v3, v0, Lgit/artdeell/mojo/instances/Instance;->name:Ljava/lang/String;

    goto :goto_1

    .line 451
    :cond_2
    invoke-static {}, Lgit/artdeell/mojo/instances/Instances;->loadSelectedInstance()Lgit/artdeell/mojo/instances/Instance;

    move-result-object v0

    .line 452
    if-eqz v0, :cond_4

    .line 453
    iget-object v0, v0, Lgit/artdeell/mojo/instances/Instance;->name:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :goto_4
    move-object v3, v0

    .line 457
    goto :goto_2

    :cond_3
    move-object v6, v1

    .line 477
    :goto_5
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$2700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/os/Handler;

    move-result-object v7

    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 507
    return-void

    .line 473
    :catch_1
    move-exception v0

    .line 474
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Gagal memuat daftar versi: "

    invoke-static/range {v6 .. v6}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_4
    move-object v0, v1

    goto :goto_4
.end method
