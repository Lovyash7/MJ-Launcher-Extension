.class Lgit/artdeell/mojo/ext/browser/InstallHelper$2;
.super Ljava/lang/Object;
.source "InstallHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallHelper;->run(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastUi:J

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$cancelled:[Z

.field final synthetic val$deps:Ljava/util/List;

.field final synthetic val$hit:Lorg/json/JSONObject;

.field final synthetic val$loader:Ljava/lang/String;

.field final synthetic val$mc:Ljava/lang/String;

.field final synthetic val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

.field final synthetic val$tIdx:I

.field final synthetic val$targets:Ljava/util/List;

.field final synthetic val$version:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;ILorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/List;[ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 175
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    iput p3, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$tIdx:I

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$hit:Lorg/json/JSONObject;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$version:Lorg/json/JSONObject;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$deps:Ljava/util/List;

    iput-object p7, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$cancelled:[Z

    iput-object p8, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$mc:Ljava/lang/String;

    iput-object p9, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$loader:Ljava/lang/String;

    iput-object p10, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->lastUi:J

    return-void
.end method

.method static synthetic access$400(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 175
    invoke-direct {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->setMsg(Ljava/lang/String;I)V

    return-void
.end method

.method private setMsg(Ljava/lang/String;I)V
    .locals 6

    .prologue
    .line 179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 180
    if-ltz p2, :cond_0

    iget-wide v2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->lastUi:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x96

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 198
    :goto_0
    return-void

    .line 183
    :cond_0
    iput-wide v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->lastUi:J

    .line 184
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;

    invoke-direct {v1, p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;-><init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 15

    .prologue
    .line 202
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$tIdx:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    move v2, v0

    .line 203
    :goto_0
    sget-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->FOLDERS:[Ljava/lang/String;

    iget v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$tIdx:I

    aget-object v5, v0, v1

    .line 204
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$hit:Lorg/json/JSONObject;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v3

    .line 205
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 206
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 207
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 211
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 212
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$version:Lorg/json/JSONObject;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->primaryFile(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 213
    new-instance v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;-><init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$1;)V

    .line 214
    const/4 v4, 0x1

    iput-boolean v4, v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->main:Z

    .line 215
    const-string v4, "url"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->url:Ljava/lang/String;

    .line 216
    new-instance v4, Ljava/io/File;

    const-string v10, "filename"

    const-string v11, "file"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    .line 217
    const-string v4, "hashes"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 218
    if-nez v0, :cond_2

    const/4 v0, 0x0

    :goto_1
    iput-object v0, v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->sha1:Ljava/lang/String;

    .line 219
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$hit:Lorg/json/JSONObject;

    const-string v4, "title"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->label:Ljava/lang/String;

    .line 220
    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$deps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    .line 222
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$cancelled:[Z

    const/4 v10, 0x0

    aget-boolean v1, v1, v10

    if-eqz v1, :cond_3

    .line 244
    :cond_0
    const/4 v0, 0x0

    move v3, v0

    :goto_3
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_a

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$cancelled:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_a

    .line 245
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ") "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 247
    const/4 v1, 0x0

    invoke-direct {p0, v10, v1}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->setMsg(Ljava/lang/String;I)V

    .line 249
    :try_start_0
    new-instance v11, Ljava/io/File;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->gameDir:Ljava/lang/String;

    invoke-direct {v11, v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    iget-boolean v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->main:Z

    if-nez v1, :cond_9

    .line 251
    const/4 v4, 0x1

    .line 252
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    .line 253
    new-instance v13, Ljava/io/File;

    new-instance v14, Ljava/io/File;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->gameDir:Ljava/lang/String;

    invoke-direct {v14, v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    invoke-direct {v13, v14, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->exists()Z
    :try_end_0
    .catch Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    move-result v1

    if-nez v1, :cond_16

    .line 254
    const/4 v1, 0x0

    :goto_5
    move v4, v1

    .line 256
    goto :goto_4

    .line 202
    :cond_1
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_0

    .line 218
    :cond_2
    const-string v4, "sha1"

    const/4 v10, 0x0

    invoke-virtual {v0, v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 225
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Mencari versi dependensi: "

    invoke-static/range {v10 .. v10}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v10, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v10, -0x1

    invoke-direct {p0, v1, v10}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->setMsg(Ljava/lang/String;I)V

    .line 227
    :try_start_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$mc:Ljava/lang/String;

    iget-object v10, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$loader:Ljava/lang/String;

    invoke-static {v0, v3, v1, v10}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$300(Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;ZLjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 228
    if-nez v1, :cond_4

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, ": tidak ada versi yang cocok untuk MC "

    invoke-static/range {v10 .. v10}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v10, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$mc:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_2

    .line 239
    :catch_0
    move-exception v1

    .line 240
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ": "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 232
    :cond_4
    :try_start_2
    new-instance v10, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;-><init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$1;)V

    .line 233
    const-string v11, "url"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->url:Ljava/lang/String;

    .line 234
    new-instance v11, Ljava/io/File;

    const-string v12, "filename"

    const-string v13, "file"

    invoke-virtual {v1, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    .line 235
    const-string v11, "hashes"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 236
    if-nez v1, :cond_5

    const/4 v1, 0x0

    :goto_7
    iput-object v1, v10, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->sha1:Ljava/lang/String;

    .line 237
    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->title:Ljava/lang/String;

    iput-object v1, v10, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->label:Ljava/lang/String;

    .line 238
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 236
    :cond_5
    const-string v11, "sha1"

    const/4 v12, 0x0

    invoke-virtual {v1, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result-object v1

    goto :goto_7

    .line 240
    :cond_6
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 257
    :cond_7
    if-eqz v4, :cond_9

    .line 258
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->label:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " (sudah ada)"

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 244
    :cond_8
    :goto_8
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_3

    .line 262
    :cond_9
    new-instance v12, Ljava/io/File;

    if-eqz v2, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ".download-"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_9
    invoke-direct {v12, v11, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 263
    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->url:Ljava/lang/String;

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->sha1:Ljava/lang/String;

    new-instance v11, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;

    invoke-direct {v11, p0, v10}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;-><init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;)V

    invoke-static {v1, v12, v4, v11}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->download(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lgit/artdeell/mojo/ext/browser/ModrinthClient$Progress;)V

    .line 276
    if-eqz v2, :cond_f

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Mengekstrak map: "

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, -0x1

    invoke-direct {p0, v1, v4}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->setMsg(Ljava/lang/String;I)V

    .line 278
    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    .line 279
    const/16 v4, 0x2e

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    .line 280
    if-lez v4, :cond_15

    .line 281
    const/4 v10, 0x0

    invoke-virtual {v1, v10, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_3
    .catch Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    move-result-object v1

    move-object v4, v1

    .line 284
    :goto_a
    :try_start_4
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    .line 285
    new-instance v11, Ljava/io/File;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->gameDir:Ljava/lang/String;

    const-string v13, "saves"

    invoke-direct {v11, v1, v13}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v12, v11, v4}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->extractWorld(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_b

    .line 288
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 289
    throw v1
    :try_end_5
    .catch Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    .line 296
    :catch_1
    move-exception v0

    .line 305
    :cond_a
    :goto_c
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$cancelled:[Z

    const/4 v1, 0x0

    aget-boolean v1, v0, v1

    .line 307
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 308
    if-eqz v1, :cond_b

    .line 309
    const-string v0, "Pemasangan dibatalkan.\n"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    :cond_b
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 312
    const-string v0, "Berhasil dipasang ("

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ") ke "

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " instance:\n"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 313
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 315
    const-string v4, "\u2022 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    .line 262
    :cond_c
    :try_start_6
    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    goto/16 :goto_9

    .line 288
    :cond_d
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 295
    :cond_e
    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->label:Ljava/lang/String;

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2

    goto/16 :goto_8

    .line 298
    :catch_2
    move-exception v1

    .line 299
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->label:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, ": "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_10

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_e
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 300
    iget-boolean v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->main:Z

    if-eqz v0, :cond_8

    goto/16 :goto_c

    .line 291
    :cond_f
    const/4 v1, 0x1

    move v4, v1

    :goto_f
    :try_start_7
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_e

    .line 292
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/io/File;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$targets:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;->gameDir:Ljava/lang/String;

    invoke-direct {v11, v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$Job;->name:Ljava/lang/String;

    invoke-direct {v10, v11, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v12, v10}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$500(Ljava/io/File;Ljava/io/File;)V
    :try_end_7
    .catch Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2

    .line 291
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_f

    .line 299
    :cond_10
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_e

    .line 318
    :cond_11
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    .line 319
    const-string v0, "Dilewati:\n"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 321
    const-string v4, "\u2022 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10

    .line 324
    :cond_12
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 325
    const-string v0, "Gagal:\n"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 327
    const-string v4, "\u2022 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 330
    :cond_13
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    if-nez v1, :cond_14

    const-string v0, "Selesai"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 331
    :goto_12
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;

    invoke-direct {v3, p0, v0, v2}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;-><init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 343
    return-void

    .line 330
    :cond_14
    const-string v0, "Hasil pemasangan"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :cond_15
    move-object v4, v1

    goto/16 :goto_a

    :cond_16
    move v1, v4

    goto/16 :goto_5
.end method
