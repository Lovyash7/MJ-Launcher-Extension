.class public Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;
.super Landroid/app/Activity;
.source "ContentBrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;,
        Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;
    }
.end annotation


# static fields
.field private static final LOADER_IDS:[Ljava/lang/String;

.field private static final LOADER_LABELS:[Ljava/lang/String;

.field private static final SORT_IDS:[Ljava/lang/String;

.field private static final SORT_LABELS:[Ljava/lang/String;


# instance fields
.field private adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

.field private final allVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private btnMore:Lcom/kdt/mcgui/MineButton;

.field private cbSnapshot:Landroid/widget/CheckBox;

.field private chipFav:Landroid/widget/TextView;

.field private chipSource:Landroid/widget/TextView;

.field private volatile destroyed:Z

.field private etQuery:Landroid/widget/EditText;

.field private final hits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final iconCache:Landroid/util/LruCache;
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

.field private final instances:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private list:Landroid/widget/ListView;

.field private final releaseVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final searchRunnable:Ljava/lang/Runnable;

.field private searchToken:I

.field private showFavs:Z

.field private source:Ljava/lang/String;

.field private spInstance:Landroid/widget/Spinner;

.field private spLoader:Landroid/widget/Spinner;

.field private spSort:Landroid/widget/Spinner;

.field private spType:Landroid/widget/Spinner;

.field private spVersion:Landroid/widget/Spinner;

.field private startType:I

.field private status:Landroid/widget/TextView;

.field private totalHits:I

.field private typeMap:[I

.field private final ui:Landroid/os/Handler;

.field private versionAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final versionLabels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 49
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v1, v0, v2

    const-string v1, "fabric"

    aput-object v1, v0, v3

    const-string v1, "forge"

    aput-object v1, v0, v4

    const-string v1, "neoforge"

    aput-object v1, v0, v5

    const-string v1, "quilt"

    aput-object v1, v0, v6

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->LOADER_IDS:[Ljava/lang/String;

    .line 50
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Semua loader"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Fabric"

    aput-object v1, v0, v3

    const-string v1, "Forge"

    aput-object v1, v0, v4

    const-string v1, "NeoForge"

    aput-object v1, v0, v5

    const-string v1, "Quilt"

    aput-object v1, v0, v6

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->LOADER_LABELS:[Ljava/lang/String;

    .line 51
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "relevance"

    aput-object v1, v0, v2

    const-string v1, "downloads"

    aput-object v1, v0, v3

    const-string v1, "updated"

    aput-object v1, v0, v4

    const-string v1, "newest"

    aput-object v1, v0, v5

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->SORT_IDS:[Ljava/lang/String;

    .line 52
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "Relevan"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Terpopuler"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "Terbaru diperbarui"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "Terbaru dibuat"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->SORT_LABELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x4

    const/4 v2, 0x0

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 64
    invoke-static {v3}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->io:Ljava/util/concurrent/ExecutorService;

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    .line 66
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->iconCache:Landroid/util/LruCache;

    .line 67
    iput-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->instances:Ljava/util/List;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->releaseVersions:Ljava/util/List;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->allVersions:Ljava/util/List;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    .line 75
    iput v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->totalHits:I

    .line 76
    iput v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchToken:I

    .line 77
    iput-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->showFavs:Z

    .line 87
    iput v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startType:I

    .line 88
    const-string v0, "modrinth"

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    .line 89
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeMap:[I

    .line 92
    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchRunnable:Ljava/lang/Runnable;

    return-void

    .line 89
    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data
.end method

.method static synthetic access$000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startSearch(Z)V

    return-void
.end method

.method static synthetic access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeIndex()I

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->sourceLabel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipSource:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;I)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->refreshTypeSpinner(I)V

    return-void
.end method

.method static synthetic access$1500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z
    .locals 1

    .prologue
    .line 48
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->showFavs:Z

    return v0
.end method

.method static synthetic access$1602(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)Z
    .locals 0

    .prologue
    .line 48
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->showFavs:Z

    return p1
.end method

.method static synthetic access$1700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipFav:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Lorg/json/JSONObject;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->openDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Z
    .locals 1

    .prologue
    .line 48
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    return v0
.end method

.method static synthetic access$2200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->instances:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spInstance:Landroid/widget/Spinner;

    return-object v0
.end method

.method static synthetic access$2400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->releaseVersions:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->allVersions:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$2700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I
    .locals 1

    .prologue
    .line 48
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchToken:I

    return v0
.end method

.method static synthetic access$2900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Lcom/kdt/mcgui/MineButton;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    return-object v0
.end method

.method static synthetic access$300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    return-object v0
.end method

.method static synthetic access$3000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)I
    .locals 1

    .prologue
    .line 48
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->totalHits:I

    return v0
.end method

.method static synthetic access$3002(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;I)I
    .locals 0

    .prologue
    .line 48
    iput p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->totalHits:I

    return p1
.end method

.method static synthetic access$3100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    return-object v0
.end method

.method static synthetic access$3200(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->loadIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/util/LruCache;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->iconCache:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$400(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)[I
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeMap:[I

    return-object v0
.end method

.method static synthetic access$500(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Landroid/widget/Spinner;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    return-object v0
.end method

.method static synthetic access$600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->scheduleSearch()V

    return-void
.end method

.method static synthetic access$700(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->applyInstanceDefaults()V

    return-void
.end method

.method static synthetic access$800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedMc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->refreshVersionSpinner(Ljava/lang/String;)V

    return-void
.end method

.method private applyInstanceDefaults()V
    .locals 7

    .prologue
    const/4 v2, 0x1

    .line 531
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedInstance()Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;

    move-result-object v0

    .line 532
    if-eqz v0, :cond_0

    iget-object v1, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->versionId:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 561
    :cond_0
    :goto_0
    return-void

    .line 535
    :cond_1
    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->versionId:Ljava/lang/String;

    .line 536
    const/4 v1, 0x0

    .line 537
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->allVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 538
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-le v5, v6, :cond_a

    :cond_2
    :goto_2
    move-object v1, v0

    .line 541
    goto :goto_1

    .line 542
    :cond_3
    if-eqz v1, :cond_5

    .line 543
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 544
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 546
    :cond_4
    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->refreshVersionSpinner(Ljava/lang/String;)V

    .line 548
    :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 549
    const/4 v0, 0x0

    .line 550
    const-string v3, "neoforge"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 551
    const/4 v0, 0x3

    .line 559
    :cond_6
    :goto_3
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 560
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->scheduleSearch()V

    goto :goto_0

    .line 552
    :cond_7
    const-string v3, "quilt"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 553
    const/4 v0, 0x4

    goto :goto_3

    .line 554
    :cond_8
    const-string v3, "fabric"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    move v0, v2

    .line 555
    goto :goto_3

    .line 556
    :cond_9
    const-string v2, "forge"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 557
    const/4 v0, 0x2

    goto :goto_3

    :cond_a
    move-object v0, v1

    goto :goto_2
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 102
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method static fmtCount(J)Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v2, 0x1

    const/4 v6, 0x0

    .line 138
    const-wide/32 v0, 0xf4240

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    .line 139
    const-string v0, "%.1fM"

    new-array v1, v2, [Ljava/lang/Object;

    long-to-double v2, p0

    const-wide v4, 0x412e848000000000L    # 1000000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 144
    :goto_0
    return-object v0

    .line 141
    :cond_0
    const-wide/16 v0, 0x3e8

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    .line 142
    const-string v0, "%.1fK"

    new-array v1, v2, [Ljava/lang/Object;

    long-to-double v2, p0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 144
    :cond_1
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private loadIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 733
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->iconCache:Landroid/util/LruCache;

    invoke-virtual {v0, p2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 734
    if-eqz v0, :cond_0

    .line 735
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 776
    :goto_0
    return-void

    .line 738
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;

    invoke-direct {v1, p0, p2, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$15;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private loadInitialData()V
    .locals 2

    .prologue
    .line 437
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$13;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 509
    return-void
.end method

.method private openDetail(Lorg/json/JSONObject;)V
    .locals 4

    .prologue
    .line 781
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedInstance()Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;

    move-result-object v0

    .line 782
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 783
    const-string v2, "hit"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 784
    const-string v2, "type"

    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeIndex()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 785
    if-eqz v0, :cond_0

    .line 786
    const-string v2, "instName"

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 787
    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->gameDir:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 788
    const-string v2, "gameDir"

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->gameDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 791
    :cond_0
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedMc()Ljava/lang/String;

    move-result-object v0

    .line 792
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedLoader()Ljava/lang/String;

    move-result-object v2

    .line 793
    if-eqz v0, :cond_1

    .line 794
    const-string v3, "defMc"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 796
    :cond_1
    if-eqz v2, :cond_2

    .line 797
    const-string v0, "defLoader"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 799
    :cond_2
    invoke-virtual {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startActivity(Landroid/content/Intent;)V

    .line 800
    return-void
.end method

.method private refreshTypeSpinner(I)V
    .locals 7

    .prologue
    const/4 v2, 0x0

    .line 162
    const-string v0, "curseforge"

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 163
    :goto_0
    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeMap:[I

    .line 164
    array-length v1, v0

    new-array v4, v1, [Ljava/lang/String;

    move v1, v2

    move v3, v2

    .line 166
    :goto_1
    array-length v5, v0

    if-ge v1, v5, :cond_2

    .line 167
    sget-object v5, Lgit/artdeell/mojo/ext/browser/ContentApi;->LABELS:[Ljava/lang/String;

    aget v6, v0, v1

    aget-object v5, v5, v6

    aput-object v5, v4, v1

    .line 168
    aget v5, v0, v1

    if-ne v5, p1, :cond_0

    move v3, v1

    .line 166
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 162
    :cond_1
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    goto :goto_0

    .line 172
    :cond_2
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    new-instance v5, Landroid/widget/ArrayAdapter;

    const v6, 0x1090009

    invoke-direct {v5, p0, v6, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 173
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 174
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    aget v0, v0, v3

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentApi;->usesLoader(I)Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 175
    return-void

    .line 174
    :cond_3
    const/16 v2, 0x8

    goto :goto_2

    .line 162
    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data
.end method

.method private refreshVersionSpinner(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 512
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 513
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->allVersions:Ljava/util/List;

    :goto_0
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 514
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    .line 515
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    const-string v1, "Semua versi MC"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 516
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 517
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_1

    .line 513
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->releaseVersions:Ljava/util/List;

    goto :goto_0

    .line 519
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 520
    const/4 v0, 0x0

    .line 521
    if-eqz p1, :cond_2

    .line 522
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 523
    if-ltz v1, :cond_2

    .line 524
    add-int/lit8 v0, v1, 0x1

    .line 527
    :cond_2
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 528
    return-void
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 4

    .prologue
    .line 112
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    return-object v0
.end method

.method private scheduleSearch()V
    .locals 4

    .prologue
    .line 566
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 567
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 568
    return-void
.end method

.method private selectedInstance()Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;
    .locals 2

    .prologue
    .line 194
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spInstance:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 195
    if-ltz v0, :cond_0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->instances:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 196
    :cond_0
    const/4 v0, 0x0

    .line 198
    :goto_0
    return-object v0

    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->instances:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;

    goto :goto_0
.end method

.method private selectedLoader()Ljava/lang/String;
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 186
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeIndex()I

    move-result v1

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentApi;->usesLoader(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 190
    :cond_0
    :goto_0
    return-object v0

    .line 189
    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 190
    if-lez v1, :cond_0

    sget-object v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->LOADER_IDS:[Ljava/lang/String;

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method private selectedMc()Ljava/lang/String;
    .locals 2

    .prologue
    .line 178
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 179
    if-lez v0, :cond_0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 180
    :cond_0
    const/4 v0, 0x0

    .line 182
    :goto_0
    return-object v0

    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionLabels:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method private showMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 132
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    if-nez v0, :cond_0

    .line 133
    invoke-static {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->info(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 135
    :cond_0
    return-void
.end method

.method private sourceLabel()Ljava/lang/String;
    .locals 2

    .prologue
    .line 158
    const-string v0, "curseforge"

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "CurseForge"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "Modrinth"

    goto :goto_0
.end method

.method private spinner([Ljava/lang/String;)Landroid/widget/Spinner;
    .locals 3

    .prologue
    .line 106
    new-instance v0, Landroid/widget/Spinner;

    invoke-direct {v0, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 107
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-direct {v1, p0, v2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 108
    return-object v0
.end method

.method private startSearch(Z)V
    .locals 11

    .prologue
    const/16 v10, 0x8

    const/4 v0, 0x0

    .line 571
    iget-boolean v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    if-eqz v1, :cond_0

    .line 659
    :goto_0
    return-void

    .line 574
    :cond_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 575
    iget v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchToken:I

    add-int/lit8 v9, v1, 0x1

    iput v9, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->searchToken:I

    .line 577
    iget-boolean v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->showFavs:Z

    if-eqz v1, :cond_5

    .line 578
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 579
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    invoke-virtual {v0, v10}, Lcom/kdt/mcgui/MineButton;->setVisibility(I)V

    .line 580
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeIndex()I

    move-result v0

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->favJsonForType(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v0

    .line 581
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 582
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 584
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 585
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "title"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 586
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 588
    :catch_0
    move-exception v0

    goto :goto_1

    .line 591
    :cond_3
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->notifyDataSetChanged()V

    .line 592
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 593
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Belum ada favorit untuk jenis ini. Ketuk ikon hati di halaman detail."

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 594
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " favorit. Ketuk item untuk membuka detail."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 598
    :cond_5
    if-eqz p1, :cond_7

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    .line 599
    :goto_3
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeIndex()I

    move-result v3

    .line 600
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    .line 601
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 602
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedMc()Ljava/lang/String;

    move-result-object v5

    .line 603
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->selectedLoader()Ljava/lang/String;

    move-result-object v6

    .line 604
    sget-object v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->SORT_IDS:[Ljava/lang/String;

    iget-object v7, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spSort:Landroid/widget/Spinner;

    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    aget-object v7, v1, v7

    .line 605
    if-nez p1, :cond_6

    .line 606
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 607
    iput v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->totalHits:I

    .line 608
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    invoke-virtual {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;->notifyDataSetChanged()V

    .line 609
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    invoke-virtual {v1, v10}, Lcom/kdt/mcgui/MineButton;->setVisibility(I)V

    .line 611
    :cond_6
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 612
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    const-string v10, "Mencari..."

    invoke-static/range {v10 .. v10}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    invoke-virtual {v1, v0}, Lcom/kdt/mcgui/MineButton;->setEnabled(Z)V

    .line 614
    iget-object v10, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$14;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-interface {v10, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    :cond_7
    move v8, v0

    .line 598
    goto :goto_3
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 126
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    if-nez v0, :cond_0

    .line 127
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 129
    :cond_0
    return-void
.end method

.method private typeIndex()I
    .locals 2

    .prologue
    .line 150
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 151
    if-ltz v0, :cond_0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeMap:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 152
    :cond_0
    const/4 v0, 0x0

    .line 154
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->typeMap:[I

    aget v0, v1, v0

    goto :goto_0
.end method

.method private weight(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 120
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 121
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 122
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .prologue
    const/high16 v11, 0x41000000    # 8.0f

    const/4 v6, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v8, -0x2

    .line 205
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 206
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/CfClient;->init(Landroid/content/Context;)V

    .line 207
    sget-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->IDS:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "startType"

    invoke-virtual {v1, v2, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startType:I

    .line 208
    const-string v0, "mj_content_browser"

    invoke-virtual {p0, v0, v9}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "source"

    const-string v2, "modrinth"

    .line 209
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    .line 210
    const-string v0, "curseforge"

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    const-string v0, "modrinth"

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->source:Ljava/lang/String;

    .line 214
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 217
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 227
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v11}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 232
    const-string v2, "ic_px_arrow_left"

    const/high16 v3, 0x42080000    # 34.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->iconView(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/ImageView;

    move-result-object v2

    .line 233
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v5

    invoke-virtual {v2, v9, v3, v4, v5}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 234
    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$3;

    invoke-direct {v3, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$3;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 240
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/Ui;->backArrow(Landroid/widget/ImageView;)V


    .line 242
    const-string v2, "Cari Konten"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v2, v3, v4, v6}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 243
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->sourceLabel()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v6}, Lgit/artdeell/mojo/ext/browser/Ui;->chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipSource:Landroid/widget/TextView;

    .line 245
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipSource:Landroid/widget/TextView;

    const-string v3, "ic_px_mj_swap"

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v2, v3, v6, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V

    .line 246
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipSource:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 254
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 255
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v11}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v11}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 256
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 258
    invoke-direct {p0, v11}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 259
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 262
    new-instance v3, Landroid/widget/Spinner;

    invoke-direct {v3, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    .line 263
    new-instance v3, Landroid/widget/Spinner;

    invoke-direct {v3, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spInstance:Landroid/widget/Spinner;

    .line 264
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spInstance:Landroid/widget/Spinner;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 269
    new-instance v3, Landroid/widget/Spinner;

    invoke-direct {v3, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    .line 270
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x1090009

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v3, p0, v4, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    .line 272
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->versionAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 273
    sget-object v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->LOADER_LABELS:[Ljava/lang/String;

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spinner([Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v3

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    .line 274
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 279
    sget-object v3, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->SORT_LABELS:[Ljava/lang/String;

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spinner([Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v3

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spSort:Landroid/widget/Spinner;

    .line 280
    const-string v3, "Favorit"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipFav:Landroid/widget/TextView;

    .line 281
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipFav:Landroid/widget/TextView;

    const-string v4, "ic_px_mj_heart_outline"

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0, v3, v4, v6, v5}, Lgit/artdeell/mojo/ext/browser/Ui;->setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V

    .line 282
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spSort:Landroid/widget/Spinner;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipFav:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    .line 288
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    const-string v3, "Tampilkan snapshot / versi lama non-rilis"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 289
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 290
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 293
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    .line 294
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    const-string v4, "Cari nama konten..."

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 295
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 296
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 297
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 298
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v4

    invoke-static {v4}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 299
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 300
    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 301
    const-string v3, "Cari"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v3

    .line 302
    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 307
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 308
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v2, v4, v9}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    .line 311
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0, v11}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->dp(F)I

    move-result v4

    invoke-virtual {v1, v9, v2, v9, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 312
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    .line 315
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v1, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 316
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    const-string v1, "Muat lebih banyak"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v1

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    .line 318
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/kdt/mcgui/MineButton;->setVisibility(I)V

    .line 319
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    .line 320
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;)V

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    .line 321
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 322
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->setContentView(Landroid/view/View;)V

    .line 326
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startType:I

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->refreshTypeSpinner(I)V

    .line 328
    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$4;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    .line 341
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spType:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 342
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spVersion:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 343
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spLoader:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 344
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spSort:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 345
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->spInstance:Landroid/widget/Spinner;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$5;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$5;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 355
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->cbSnapshot:Landroid/widget/CheckBox;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 362
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipSource:Landroid/widget/TextView;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$7;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 375
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->chipFav:Landroid/widget/TextView;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$8;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 386
    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$9;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$9;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v3, v0}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->etQuery:Landroid/widget/EditText;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$10;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$10;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 399
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->btnMore:Lcom/kdt/mcgui/MineButton;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$11;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$11;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 405
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$12;-><init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 414
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->status:Landroid/widget/TextView;

    const-string v1, "Memuat daftar versi Minecraft dan instance..."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->loadInitialData()V

    .line 416
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 428
    const/4 v0, 0x1

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->destroyed:Z

    .line 429
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 430
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 431
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 432
    return-void
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 420
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 421
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->showFavs:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->adapter:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$ResultAdapter;

    if-eqz v0, :cond_0

    .line 422
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->startSearch(Z)V

    .line 424
    :cond_0
    return-void
.end method
