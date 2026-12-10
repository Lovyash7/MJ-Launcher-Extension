.class public final Lgit/artdeell/mojo/ext/browser/AccountHead;
.super Ljava/lang/Object;
.source "AccountHead.java"


# static fields
.field private static final UI:Landroid/os/Handler;

.field private static adapterRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/widget/BaseAdapter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 25
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/AccountHead;->adapterRef:Ljava/lang/ref/WeakReference;

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/AccountHead;->UI:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    .prologue
    .line 24
    sget-object v0, Lgit/artdeell/mojo/ext/browser/AccountHead;->adapterRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static bind(Landroid/view/View;Landroid/widget/BaseAdapter;IZ)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 87
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "skin_account_button"

    const-string v5, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v5, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 89
    if-nez v0, :cond_1

    .line 128
    :cond_0
    :goto_0
    return-void

    .line 92
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 93
    if-eqz v4, :cond_0

    .line 96
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/AccountHead;->adapterRef:Ljava/lang/ref/WeakReference;

    .line 98
    if-lez p2, :cond_5

    instance-of v0, p1, Landroid/widget/ArrayAdapter;

    if-eqz v0, :cond_5

    .line 99
    check-cast p1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    .line 100
    instance-of v3, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    if-eqz v3, :cond_5

    .line 101
    check-cast v0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    move-object v3, v0

    .line 104
    :goto_1
    if-eqz p3, :cond_2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lgit/artdeell/mojo/authenticator/accounts/Account;->isLocal()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v3, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    move v2, v0

    .line 105
    :goto_2
    if-eqz v2, :cond_3

    move v0, v1

    :goto_3
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 106
    if-eqz v2, :cond_4

    .line 107
    iget-object v0, v3, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    .line 108
    new-instance v1, Lgit/artdeell/mojo/ext/browser/AccountHead$1;

    invoke-direct {v1, v0}, Lgit/artdeell/mojo/ext/browser/AccountHead$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 126
    :catch_0
    move-exception v0

    goto :goto_0

    :cond_2
    move v2, v1

    .line 104
    goto :goto_2

    .line 105
    :cond_3
    const/16 v0, 0x8

    goto :goto_3

    .line 123
    :cond_4
    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/view/View;->setClickable(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_5
    move-object v3, v2

    goto :goto_1
.end method

.method public static face(Lgit/artdeell/mojo/authenticator/accounts/Account;)Landroid/graphics/Bitmap;
    .locals 11

    .prologue
    const/16 v3, 0x40

    const/4 v0, 0x0

    .line 62
    :try_start_0
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/AccountHead;->skinOf(Lgit/artdeell/mojo/authenticator/accounts/Account;)Ljava/io/File;

    move-result-object v1

    .line 63
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 80
    :cond_0
    :goto_0
    return-object v0

    .line 66
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 67
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-lt v2, v3, :cond_0

    .line 70
    const/4 v2, 0x1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x40

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 71
    mul-int/lit8 v3, v2, 0x8

    mul-int/lit8 v4, v2, 0x8

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 72
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 73
    new-instance v5, Landroid/graphics/Rect;

    const/4 v6, 0x0

    const/4 v7, 0x0

    mul-int/lit8 v8, v2, 0x8

    mul-int/lit8 v9, v2, 0x8

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 74
    new-instance v6, Landroid/graphics/Rect;

    mul-int/lit8 v7, v2, 0x8

    mul-int/lit8 v8, v2, 0x8

    mul-int/lit8 v9, v2, 0x10

    mul-int/lit8 v10, v2, 0x10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v6, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 75
    new-instance v6, Landroid/graphics/Rect;

    mul-int/lit8 v7, v2, 0x28

    mul-int/lit8 v8, v2, 0x8

    mul-int/lit8 v9, v2, 0x30

    mul-int/lit8 v2, v2, 0x10

    invoke-direct {v6, v7, v8, v9, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v2, 0x0

    invoke-virtual {v4, v1, v6, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 76
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 78
    const/16 v1, 0x40

    const/16 v2, 0x40

    const/4 v4, 0x0

    invoke-static {v3, v1, v2, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 79
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static key(Ljava/lang/Object;)I
    .locals 10

    .prologue
    .line 45
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    .line 47
    :try_start_0
    instance-of v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    if-eqz v2, :cond_1

    move-object v0, p0

    check-cast v0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    move-object v2, v0

    invoke-virtual {v2}, Lgit/artdeell/mojo/authenticator/accounts/Account;->isLocal()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 48
    check-cast p0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/AccountHead;->skinOf(Lgit/artdeell/mojo/authenticator/accounts/Account;)Ljava/io/File;

    move-result-object v2

    .line 49
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 50
    mul-int/lit8 v4, v3, 0x1f

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    const/16 v5, 0x20

    ushr-long/2addr v8, v5

    xor-long/2addr v6, v8

    long-to-int v5, v6

    add-int/2addr v4, v5

    invoke-virtual {v2}, Ljava/io/File;->length()J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v2

    long-to-int v2, v2

    add-int/2addr v2, v4

    .line 56
    :goto_0
    return v2

    .line 52
    :cond_0
    mul-int/lit8 v2, v3, 0x1f

    add-int/lit8 v2, v2, 0x7

    goto :goto_0

    .line 54
    :catch_0
    move-exception v2

    :cond_1
    move v2, v3

    .line 56
    goto :goto_0
.end method

.method public static refresh()V
    .locals 2

    .prologue
    .line 132
    sget-object v0, Lgit/artdeell/mojo/ext/browser/AccountHead;->UI:Landroid/os/Handler;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/AccountHead$2;

    invoke-direct {v1}, Lgit/artdeell/mojo/ext/browser/AccountHead$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 141
    return-void
.end method

.method private static skinOf(Lgit/artdeell/mojo/authenticator/accounts/Account;)Ljava/io/File;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 33
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v1

    .line 34
    if-eqz v1, :cond_0

    iget-object v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 39
    :cond_0
    :goto_0
    return-object v0

    .line 37
    :cond_1
    iget-object v2, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 38
    :catch_0
    move-exception v1

    goto :goto_0
.end method
