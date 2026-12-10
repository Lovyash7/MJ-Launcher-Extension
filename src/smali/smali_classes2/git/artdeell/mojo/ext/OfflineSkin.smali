.class public final Lgit/artdeell/mojo/ext/OfflineSkin;
.super Ljava/lang/Object;
.source "OfflineSkin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/OfflineSkin$Server;
    }
.end annotation


# static fields
.field public static final MAX_FILE_BYTES:I = 0x100000

.field private static final TAG:Ljava/lang/String; = "OfflineSkin"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static capeFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .prologue
    .line 50
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->dir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "cape.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static copy(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 366
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 368
    const/16 v0, 0x2000

    :try_start_0
    new-array v0, v0, [B

    .line 370
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 372
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 373
    throw v0

    .line 372
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 374
    return-void
.end method

.method public static dir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .prologue
    .line 43
    if-nez p1, :cond_0

    const-string v0, "unknown"

    .line 44
    :goto_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "offline_skin"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 46
    return-object v1

    .line 43
    :cond_0
    const-string v0, "[^A-Za-z0-9_]"

    const-string v1, "_"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static setSlim(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 3

    .prologue
    .line 57
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->dir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "slim"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 58
    if-eqz p2, :cond_0

    .line 59
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    :goto_0
    return-void

    .line 61
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 59
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .prologue
    .line 49
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->dir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "skin.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static slim(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .prologue
    .line 53
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->dir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "slim"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public static urlFor(Lgit/artdeell/mojo/authenticator/accounts/Account;)Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v6, 0x0

    .line 84
    if-eqz p0, :cond_0

    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    sget-object v1, Lgit/artdeell/mojo/authenticator/AuthType;->LOCAL:Lgit/artdeell/mojo/authenticator/AuthType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    if-nez v0, :cond_1

    :cond_0
    move-object v0, v6

    .line 95
    :goto_0
    return-object v0

    .line 85
    :cond_1
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v5

    .line 86
    if-nez v5, :cond_2

    move-object v0, v6

    goto :goto_0

    .line 87
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-static {v5, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-static {v5, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->capeFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 88
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    move-object v0, v6

    goto :goto_0

    .line 89
    :cond_3
    invoke-static {v5}, Lgit/artdeell/mojo/ext/OfflineSkin$Server;->get(Landroid/content/Context;)Lgit/artdeell/mojo/ext/OfflineSkin$Server;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    iget-object v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->profileId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_4

    :goto_1
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_5

    :goto_2
    iget-object v7, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    .line 91
    invoke-static {v5, v7}, Lgit/artdeell/mojo/ext/OfflineSkin;->slim(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    .line 90
    invoke-virtual/range {v0 .. v5}, Lgit/artdeell/mojo/ext/OfflineSkin$Server;->setProfile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/File;Z)V

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://127.0.0.1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Lgit/artdeell/mojo/ext/OfflineSkin$Server;->port:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    :cond_4
    move-object v3, v6

    .line 90
    goto :goto_1

    :cond_5
    move-object v4, v6

    goto :goto_2

    .line 93
    :catch_0
    move-exception v0

    .line 94
    const-string v1, "OfflineSkin"

    const-string v2, "cannot start offline skin server"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v6

    .line 95
    goto :goto_0
.end method

.method public static validate(Landroid/content/Context;ZIILjava/lang/String;J)Ljava/lang/String;
    .locals 9

    .prologue
    const/16 v7, 0x40

    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 67
    const-string v0, "image/png"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ext_err_png"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 77
    :goto_0
    return-object v0

    .line 68
    :cond_0
    const-wide/32 v4, 0x100000

    cmp-long v0, p5, v4

    if-lez v0, :cond_1

    const-string v0, "ext_err_size"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 69
    :cond_1
    if-eqz p1, :cond_4

    .line 70
    const/16 v0, 0x16

    if-ne p2, v0, :cond_2

    const/16 v0, 0x11

    if-ne p3, v0, :cond_2

    move v3, v1

    .line 71
    :goto_1
    if-lt p2, v7, :cond_3

    const/16 v0, 0x400

    if-gt p2, v0, :cond_3

    rem-int/lit8 v0, p2, 0x40

    if-nez v0, :cond_3

    div-int/lit8 v0, p2, 0x2

    if-ne p3, v0, :cond_3

    move v0, v1

    .line 72
    :goto_2
    if-nez v3, :cond_7

    if-nez v0, :cond_7

    const-string v0, "ext_err_cape"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v1

    invoke-static {p0, v0, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move v3, v2

    .line 70
    goto :goto_1

    :cond_3
    move v0, v2

    .line 71
    goto :goto_2

    .line 74
    :cond_4
    if-lt p2, v7, :cond_6

    const/16 v0, 0x200

    if-gt p2, v0, :cond_6

    rem-int/lit8 v0, p2, 0x40

    if-nez v0, :cond_6

    if-eq p3, p2, :cond_5

    div-int/lit8 v0, p2, 0x2

    if-ne p3, v0, :cond_6

    :cond_5
    move v0, v1

    .line 75
    :goto_3
    if-nez v0, :cond_7

    const-string v0, "ext_err_skin"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v1

    invoke-static {p0, v0, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_6
    move v0, v2

    .line 74
    goto :goto_3

    .line 77
    :cond_7
    const/4 v0, 0x0

    goto :goto_0
.end method
