.class public Lgit/artdeell/mojo/ext/SkinPickActivity;
.super Landroid/app/Activity;
.source "SkinPickActivity.java"


# static fields
.field public static onDone:Ljava/lang/Runnable;


# instance fields
.field private cape:Z

.field private user:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private save(Landroid/net/Uri;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 47
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "pick.png"

    invoke-direct {v8, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 50
    :try_start_0
    invoke-static {v0, v8}, Lgit/artdeell/mojo/ext/OfflineSkin;->copy(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 54
    new-instance v9, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v9}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 55
    iput-boolean v11, v9, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 56
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 57
    iget-boolean v2, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->cape:Z

    iget v3, v9, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v9, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v5, v9, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v6

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lgit/artdeell/mojo/ext/OfflineSkin;->validate(Landroid/content/Context;ZIILjava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 58
    if-eqz v0, :cond_1

    .line 59
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 60
    invoke-static {p0, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 76
    :cond_0
    :goto_0
    return-void

    .line 52
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 53
    throw v1

    .line 63
    :cond_1
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->cape:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->user:Ljava/lang/String;

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->capeFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 64
    :goto_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 65
    invoke-virtual {v8, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 66
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 68
    :try_start_1
    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->copy(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 70
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 73
    :cond_2
    const-string v1, "ext_saved"

    const/4 v0, 0x3

    new-array v2, v0, [Ljava/lang/Object;

    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->cape:Z

    if-eqz v0, :cond_4

    const-string v0, "ext_cape"

    :goto_2
    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {p0, v0, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v10

    iget v0, v9, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v11

    const/4 v0, 0x2

    iget v3, v9, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    invoke-static {p0, v1, v2}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 75
    sget-object v0, Lgit/artdeell/mojo/ext/SkinPickActivity;->onDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lgit/artdeell/mojo/ext/SkinPickActivity;->onDone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 63
    :cond_3
    iget-object v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->user:Ljava/lang/String;

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_1

    .line 70
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 71
    throw v0

    .line 73
    :cond_4
    const-string v0, "ext_skin"

    goto :goto_2
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .prologue
    invoke-static {}, Lgit/artdeell/mojo/ext/browser/AccountHead;->refresh()V

    const/4 v4, 0x1

    .line 37
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 39
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    :try_start_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->save(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->finish()V

    .line 44
    return-void

    .line 40
    :catch_0
    move-exception v0

    .line 41
    const-string v1, "ext_read_fail"

    new-array v2, v4, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->user:Ljava/lang/String;

    .line 22
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cape"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/SkinPickActivity;->cape:Z

    .line 23
    if-eqz p1, :cond_0

    .line 33
    :goto_0
    return-void

    .line 24
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 25
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 26
    const-string v1, "image/png"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 28
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lgit/artdeell/mojo/ext/SkinPickActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 29
    :catch_0
    move-exception v0

    .line 30
    const-string v0, "ext_no_picker"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 31
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/SkinPickActivity;->finish()V

    goto :goto_0
.end method
