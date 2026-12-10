.class Lgit/artdeell/mojo/ext/browser/InstallDialog$1;
.super Ljava/lang/Object;
.source "InstallDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog;->show(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$hit:Lorg/json/JSONObject;

.field final synthetic val$loader:Ljava/lang/String;

.field final synthetic val$mc:Ljava/lang/String;

.field final synthetic val$modpack:Z

.field final synthetic val$preInst:Ljava/lang/String;

.field final synthetic val$tIdx:I

.field final synthetic val$version:Lorg/json/JSONObject;

.field final synthetic val$wait:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;


# direct methods
.method constructor <init>(ZILorg/json/JSONObject;Lorg/json/JSONObject;Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 66
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$modpack:Z

    iput p2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$tIdx:I

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$hit:Lorg/json/JSONObject;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$version:Lorg/json/JSONObject;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$wait:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$act:Landroid/app/Activity;

    iput-object p7, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$mc:Ljava/lang/String;

    iput-object p8, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$loader:Ljava/lang/String;

    iput-object p9, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$preInst:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 69
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 70
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$modpack:Z

    if-nez v0, :cond_1

    .line 72
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/instances/Instances;->loadAllInstances()Ljava/util/List;

    move-result-object v0

    .line 73
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/instances/Instance;

    .line 74
    new-instance v4, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    invoke-direct {v4}, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;-><init>()V

    .line 75
    iget-object v1, v0, Lgit/artdeell/mojo/instances/Instance;->name:Ljava/lang/String;

    if-nez v1, :cond_3

    const-string v1, "(tanpa nama)"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    iput-object v1, v4, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->name:Ljava/lang/String;

    .line 76
    iget-object v1, v0, Lgit/artdeell/mojo/instances/Instance;->versionId:Ljava/lang/String;

    if-nez v1, :cond_4

    const-string v1, ""

    :goto_2
    iput-object v1, v4, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->versionId:Ljava/lang/String;

    .line 77
    invoke-virtual {v0}, Lgit/artdeell/mojo/instances/Instance;->getGameDirectory()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 78
    invoke-virtual {v0}, Lgit/artdeell/mojo/instances/Instance;->getGameDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->gameDir:Ljava/lang/String;

    .line 79
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 82
    :catch_0
    move-exception v0

    .line 85
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    iget v1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$tIdx:I

    if-nez v1, :cond_2

    .line 87
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$hit:Lorg/json/JSONObject;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$version:Lorg/json/JSONObject;

    invoke-static {v1, v3, v0}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->access$000(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/List;)V

    .line 89
    :cond_2
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->access$300()Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;

    invoke-direct {v3, p0, v2, v0}, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;-><init>(Lgit/artdeell/mojo/ext/browser/InstallDialog$1;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 101
    return-void

    .line 75
    :cond_3
    :try_start_1
    iget-object v1, v0, Lgit/artdeell/mojo/instances/Instance;->name:Ljava/lang/String;

    goto :goto_1

    .line 76
    :cond_4
    iget-object v1, v0, Lgit/artdeell/mojo/instances/Instance;->versionId:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method
