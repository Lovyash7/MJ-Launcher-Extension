.class public Lgit/artdeell/mojo/authenticator/accounts/Account;
.super Ljava/lang/Object;
.source "Account.java"


# instance fields
.field public accessToken:Ljava/lang/String;

.field public authType:Lgit/artdeell/mojo/authenticator/AuthType;

.field public expiresAt:J

.field public isMicrosoft:Z

.field private transient mFaceCache:Landroid/graphics/Bitmap;

.field protected transient mSaveLocation:Ljava/io/File;

.field public profileId:Ljava/lang/String;

.field public refreshToken:Ljava/lang/String;

.field public username:Ljava/lang/String;

.field public xuid:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "0"

    iput-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->accessToken:Ljava/lang/String;

    .line 27
    const-string v1, "00000000-0000-0000-0000-000000000000"

    iput-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->profileId:Ljava/lang/String;

    .line 28
    const-string v1, "Steve"

    iput-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    .line 29
    sget-object v1, Lgit/artdeell/mojo/authenticator/AuthType;->LOCAL:Lgit/artdeell/mojo/authenticator/AuthType;

    iput-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    const/4 v1, 0x0

    .line 30
    iput-boolean v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->isMicrosoft:Z

    .line 31
    iput-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->refreshToken:Ljava/lang/String;

    return-void
.end method

.method private getSkinFaceFile()Ljava/io/File;
    .locals 4

    .line 102
    new-instance v0, Ljava/io/File;

    sget-object v1, Lgit/artdeell/mojo/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "skin-face-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->profileId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    invoke-virtual {v3}, Lgit/artdeell/mojo/authenticator/AuthType;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".webp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getSkinFace()Landroid/graphics/Bitmap;
    .locals 3

    .line 92
    invoke-virtual {p0}, Lgit/artdeell/mojo/authenticator/accounts/Account;->isLocal()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/AccountHead;->face(Lgit/artdeell/mojo/authenticator/accounts/Account;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 93
    :cond_0
    invoke-direct {p0}, Lgit/artdeell/mojo/authenticator/accounts/Account;->getSkinFaceFile()Ljava/io/File;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 95
    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mFaceCache:Landroid/graphics/Bitmap;

    if-nez v1, :cond_2

    .line 96
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mFaceCache:Landroid/graphics/Bitmap;

    .line 98
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mFaceCache:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public isLocal()Z
    .locals 2

    .line 64
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->accessToken:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public reload()Lgit/artdeell/mojo/authenticator/accounts/Account;
    .locals 3

    const/4 v0, 0x0

    .line 82
    :try_start_0
    iget-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mSaveLocation:Ljava/io/File;

    const-class v2, Lgit/artdeell/mojo/authenticator/accounts/Account;

    invoke-static {v1, v2}, Lgit/artdeell/mojo/utils/JSONUtils;->readFromFile(Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgit/artdeell/mojo/authenticator/accounts/Account;

    if-nez v1, :cond_0

    return-object v0

    .line 84
    :cond_0
    iget-object v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mSaveLocation:Ljava/io/File;

    iput-object v2, v1, Lgit/artdeell/mojo/authenticator/accounts/Account;->mSaveLocation:Ljava/io/File;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object v0
.end method

.method public save()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mSaveLocation:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 76
    invoke-static {v0}, Lgit/artdeell/mojo/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 77
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->mSaveLocation:Ljava/io/File;

    invoke-static {v0, p0}, Lgit/artdeell/mojo/utils/JSONUtils;->writeToFile(Ljava/io/File;Ljava/lang/Object;)V

    return-void

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supposed to save ephemeral account"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toLocal()Lgit/artdeell/mojo/authenticator/accounts/Account;
    .locals 2

    .line 68
    new-instance v0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    invoke-direct {v0}, Lgit/artdeell/mojo/authenticator/accounts/Account;-><init>()V

    .line 69
    iget-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    iput-object v1, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    .line 70
    sget-object v1, Lgit/artdeell/mojo/authenticator/AuthType;->LOCAL:Lgit/artdeell/mojo/authenticator/AuthType;

    iput-object v1, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    return-object v0
.end method

.method public updateSkinFace()V
    .locals 5

    .line 39
    const-string v0, "SkinLoader"

    iget-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    iget-object v1, v1, Lgit/artdeell/mojo/authenticator/AuthType;->skinUrl:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    iget-object v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 43
    :try_start_0
    const-string v2, "Updating skin face..."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-direct {p0}, Lgit/artdeell/mojo/authenticator/accounts/Account;->getSkinFaceFile()Ljava/io/File;

    move-result-object v2

    .line 46
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lorg/apache/commons/io/IOUtils;->toByteArray(Ljava/net/URL;)[B

    move-result-object v1

    .line 47
    array-length v3, v1

    invoke-static {v1, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 49
    :cond_1
    new-instance v3, Lgit/artdeell/mojo/authenticator/accounts/SkinHeadRenderer;

    invoke-direct {v3}, Lgit/artdeell/mojo/authenticator/accounts/SkinHeadRenderer;-><init>()V

    const/16 v4, 0x64

    invoke-virtual {v3, v4, v1}, Lgit/artdeell/mojo/authenticator/accounts/SkinHeadRenderer;->render(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 50
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    if-nez v3, :cond_2

    :goto_0
    return-void

    .line 52
    :cond_2
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x5a

    invoke-virtual {v3, v2, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 55
    const-string v1, "Update skin face success"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception v2

    .line 52
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v1

    .line 59
    const-string v2, "Could not update skin face"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
