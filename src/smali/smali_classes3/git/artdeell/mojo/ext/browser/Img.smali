.class final Lgit/artdeell/mojo/ext/browser/Img;
.super Ljava/lang/Object;
.source "Img.java"


# static fields
.field private static final CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final UI:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 18
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/Img;->CACHE:Landroid/util/LruCache;

    .line 19
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lgit/artdeell/mojo/ext/browser/Img;->IO:Ljava/util/concurrent/ExecutorService;

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lgit/artdeell/mojo/ext/browser/Img;->UI:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method static synthetic access$000()Landroid/util/LruCache;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lgit/artdeell/mojo/ext/browser/Img;->CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lgit/artdeell/mojo/ext/browser/Img;->UI:Landroid/os/Handler;

    return-object v0
.end method

.method static load(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 26
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 27
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 28
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 74
    :cond_0
    :goto_0
    return-void

    .line 31
    :cond_1
    sget-object v0, Lgit/artdeell/mojo/ext/browser/Img;->CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 32
    if-eqz v0, :cond_2

    .line 33
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 36
    :cond_2
    sget-object v0, Lgit/artdeell/mojo/ext/browser/Img;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/Img$1;

    invoke-direct {v1, p1, p0}, Lgit/artdeell/mojo/ext/browser/Img$1;-><init>(Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
