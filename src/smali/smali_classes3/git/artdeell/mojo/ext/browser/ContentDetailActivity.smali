.class public Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;
.super Landroid/app/Activity;
.source "ContentDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;
    }
.end annotation


# static fields
.field private static final ST_INFO:I = 0x0

.field private static final ST_MC:I = 0x1

.field private static final ST_VER:I = 0x2


# instance fields
.field private channelFilter:Ljava/lang/String;

.field private content:Landroid/widget/FrameLayout;

.field private currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

.field private defLoader:Ljava/lang/String;

.field private defMc:Ljava/lang/String;

.field private volatile destroyed:Z

.field private gameDir:Ljava/lang/String;

.field private final groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;",
            ">;"
        }
    .end annotation
.end field

.field private hit:Lorg/json/JSONObject;

.field private iconBitmap:Landroid/graphics/Bitmap;

.field private instName:Ljava/lang/String;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private mcAdapter:Landroid/widget/BaseAdapter;

.field private final mcOrder:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mcQuery:Ljava/lang/String;

.field private final mcReleases:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mcStatus:Landroid/widget/TextView;

.field private mcTagsLoaded:Z

.field private onlyRelease:Z

.field private project:Lorg/json/JSONObject;

.field private projectId:Ljava/lang/String;

.field private final shownGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;",
            ">;"
        }
    .end annotation
.end field

.field private final shownVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private state:I

.field private title:Ljava/lang/String;

.field private topTitle:Landroid/widget/TextView;

.field private typeIdx:I

.field private final ui:Landroid/os/Handler;

.field private verAdapter:Landroid/widget/BaseAdapter;

.field private versionsError:Ljava/lang/String;

.field private versionsJson:Lorg/json/JSONArray;

.field private versionsLoading:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 69
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->ui:Landroid/os/Handler;

    .line 71
    iput-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->destroyed:Z

    .line 78
    iput v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    .line 84
    iput-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsLoading:Z

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->groups:Ljava/util/List;

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcOrder:Ljava/util/Map;

    .line 88
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcReleases:Ljava/util/Set;

    .line 89
    iput-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcTagsLoaded:Z

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    .line 92
    const-string v0, ""

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcQuery:Ljava/lang/String;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownVersions:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I
    .locals 1

    .prologue
    .line 57
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    return v0
.end method

.method static synthetic access$100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONObject;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    return-object v0
.end method

.method static synthetic access$1000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lorg/json/JSONArray;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    return-object v0
.end method

.method static synthetic access$1002(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$1100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->buildGroups()V

    return-void
.end method

.method static synthetic access$1200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->applyMcFilter()V

    return-void
.end method

.method static synthetic access$1302(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->iconBitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1402(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z
    .locals 0

    .prologue
    .line 57
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsLoading:Z

    return p1
.end method

.method static synthetic access$1502(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->favKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/ImageView;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->styleHeart(Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$1900(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z
    .locals 1

    .prologue
    .line 57
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->destroyed:Z

    return v0
.end method

.method static synthetic access$2000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showMcList()V

    return-void
.end method

.method static synthetic access$2100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Z
    .locals 1

    .prologue
    .line 57
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    return v0
.end method

.method static synthetic access$2102(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z
    .locals 0

    .prologue
    .line 57
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    return p1
.end method

.method static synthetic access$2202(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcQuery:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;F)I
    .locals 1

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$2500(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->prettyLoader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .prologue
    .line 57
    invoke-direct/range {p0 .. p6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)Z
    .locals 1

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->isDefault(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showVersions(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V

    return-void
.end method

.method static synthetic access$2902(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/util/List;[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->styleChips(Ljava/util/List;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$302(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic access$3100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->applyVersionFilter()V

    return-void
.end method

.method static synthetic access$3200(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/List;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownVersions:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$3300(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 1

    .prologue
    .line 57
    invoke-direct {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    return-object v0
.end method

.method static synthetic access$3500(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->instName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->gameDir:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)I
    .locals 1

    .prologue
    .line 57
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    return v0
.end method

.method static synthetic access$500(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showInfo()V

    return-void
.end method

.method static synthetic access$600(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/Map;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcOrder:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)Ljava/util/Set;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcReleases:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$902(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Z)Z
    .locals 0

    .prologue
    .line 57
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcTagsLoaded:Z

    return p1
.end method

.method private addLink(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 704
    if-eqz p3, :cond_0

    const-string v0, "http"

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 705
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 707
    :cond_0
    return-void
.end method

.method private addToGroup(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    .prologue
    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p3, :cond_1

    const-string v0, ""

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 482
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    .line 483
    if-nez v0, :cond_0

    .line 484
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$1;)V

    .line 485
    iput-object p2, v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    .line 486
    iput-object p3, v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    .line 487
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcOrder:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 488
    const-string v3, "Lainnya"

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const v0, 0x30d40

    :goto_1
    iput v0, v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->order:I

    .line 489
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 491
    :cond_0
    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->versions:Ljava/util/List;

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 492
    return-void

    :cond_1
    move-object v0, p3

    .line 481
    goto :goto_0

    .line 488
    :cond_2
    if-nez v0, :cond_3

    const v0, 0x186a0

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1
.end method

.method static ago(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .prologue
    const-wide/16 v10, 0x16d

    const-wide/16 v8, 0x1e

    const-wide/16 v6, 0x18

    const/16 v1, 0x13

    const-wide/16 v4, 0x3c

    .line 125
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v1, :cond_1

    .line 126
    :cond_0
    const-string v0, ""

    .line 153
    :goto_0
    return-object v0

    .line 129
    :cond_1
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 130
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 131
    const/4 v1, 0x0

    const/16 v2, 0x13

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    sub-long v0, v2, v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 133
    cmp-long v2, v0, v4

    if-gez v2, :cond_2

    .line 134
    const-string v0, "baru saja"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 136
    :cond_2
    const-wide/16 v2, 0x3c

    div-long/2addr v0, v2

    .line 137
    cmp-long v2, v0, v4

    if-gez v2, :cond_3

    .line 138
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " menit yang lalu"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 140
    :cond_3
    const-wide/16 v2, 0x3c

    div-long/2addr v0, v2

    .line 141
    cmp-long v2, v0, v6

    if-gez v2, :cond_4

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " jam yang lalu"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 144
    :cond_4
    const-wide/16 v2, 0x18

    div-long/2addr v0, v2

    .line 145
    cmp-long v2, v0, v8

    if-gez v2, :cond_5

    .line 146
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hari yang lalu"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 148
    :cond_5
    cmp-long v2, v0, v10

    if-gez v2, :cond_6

    .line 149
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v4, 0x1e

    div-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bulan yang lalu"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 151
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v4, 0x16d

    div-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " tahun yang lalu"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto/16 :goto_0

    .line 152
    :catch_0
    move-exception v0

    .line 153
    const-string v0, ""

    goto/16 :goto_0
.end method

.method private applyMcFilter()V
    .locals 7

    .prologue
    .line 847
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    if-nez v0, :cond_1

    .line 884
    :cond_0
    :goto_0
    return-void

    .line 850
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsError:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    if-nez v0, :cond_2

    .line 851
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    const v1, -0x9495

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 852
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gagal memuat versi: "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Tekan kembali lalu Unduh untuk mencoba lagi."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 853
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 854
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 857
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    .line 860
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 861
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 862
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 863
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 864
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    .line 865
    iget-boolean v5, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    if-eqz v5, :cond_4

    iget-boolean v5, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcTagsLoaded:Z

    if-eqz v5, :cond_4

    iget-object v5, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcReleases:Ljava/util/Set;

    iget-object v6, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "Lainnya"

    invoke-static/range {v5 .. v5}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 868
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5

    iget-object v5, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 871
    :cond_5
    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->isDefault(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 872
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 874
    :cond_6
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 877
    :cond_7
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 878
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 879
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 880
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 881
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownGroups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 882
    const-string v0, "Tidak ada versi yang cocok. Coba matikan \"Hanya Menampilkan Versi Rilis\" atau ubah pencarian."

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 881
    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 883
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ketuk versi Minecraft untuk melihat versi "

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lgit/artdeell/mojo/ext/browser/ContentApi;->LABELS:[Ljava/lang/String;

    iget v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-nya."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2
.end method

.method private applyVersionFilter()V
    .locals 4

    .prologue
    .line 972
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 973
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    if-eqz v0, :cond_2

    .line 974
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->versions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 975
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    const-string v3, "version_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 976
    :cond_1
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownVersions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 980
    :cond_2
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->verAdapter:Landroid/widget/BaseAdapter;

    if-eqz v0, :cond_3

    .line 981
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->verAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 983
    :cond_3
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->shownVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 984
    const-string v0, "Tidak ada versi dengan jenis rilis ini."

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->toast(Ljava/lang/String;)V

    .line 986
    :cond_4
    return-void
.end method

.method private buildGroups()V
    .locals 13

    .prologue
    const/4 v12, 0x0

    const/4 v1, 0x0

    .line 431
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 432
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentApi;->usesLoader(I)Z

    move-result v6

    move v0, v1

    .line 433
    :goto_0
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_7

    .line 434
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 435
    if-nez v7, :cond_1

    .line 433
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 438
    :cond_1
    const-string v2, "game_versions"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 439
    const-string v2, "loaders"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 441
    if-eqz v8, :cond_5

    move v2, v1

    move v3, v1

    .line 442
    :goto_2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_6

    .line 443
    invoke-virtual {v8, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v10

    .line 444
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_2

    .line 442
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 447
    :cond_2
    const/4 v4, 0x1

    .line 448
    if-eqz v6, :cond_4

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_4

    move v3, v1

    .line 449
    :goto_4
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v3, v11, :cond_3

    .line 450
    invoke-virtual {v9, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v5, v10, v11, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addToGroup(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 449
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    move v3, v4

    goto :goto_3

    .line 453
    :cond_4
    invoke-direct {p0, v5, v10, v12, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addToGroup(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    move v3, v4

    goto :goto_3

    :cond_5
    move v3, v1

    .line 457
    :cond_6
    if-nez v3, :cond_0

    .line 458
    const-string v2, "Lainnya"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v5, v2, v12, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addToGroup(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_1

    .line 461
    :cond_7
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 462
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->groups:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 463
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->groups:Ljava/util/List;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$7;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$7;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 478
    return-void
.end method

.method static cleanMarkdown(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    const/16 v3, 0x1388

    .line 158
    if-nez p0, :cond_1

    .line 159
    const-string v0, ""

    .line 176
    :cond_0
    :goto_0
    return-object v0

    .line 161
    :cond_1
    const-string v0, "\r"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 162
    const-string v1, "!\\[[^\\]]*\\]\\([^)]*\\)"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    const-string v1, "(?s)<!--.*?-->"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 164
    const-string v1, "(?i)<br\\s*/?>"

    const-string v2, "\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "(?i)</p>"

    const-string v2, "\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "(?i)</li>"

    const-string v2, "\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 165
    const-string v1, "(?s)<[^>]*>"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    const-string v1, "&nbsp;"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&amp;"

    const-string v2, "&"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&lt;"

    const-string v2, "<"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&gt;"

    const-string v2, ">"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&quot;"

    const-string v2, "\""

    .line 167
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&#39;"

    const-string v2, "\'"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 168
    const-string v1, "\\[([^\\]]+)\\]\\([^)]*\\)"

    const-string v2, "$1"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 169
    const-string v1, "(?m)^#{1,6}\\s*"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 170
    const-string v1, "(?m)^\\s*[-*+]\\s+"

    const-string v2, "\u2022 "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 171
    const-string v1, "**"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "__"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "`"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 172
    const-string v1, "[ \\t]+\n"

    const-string v2, "\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n{3,}"

    const-string v2, "\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v3, :cond_0

    .line 174
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 105
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private favKey()Ljava/lang/String;
    .locals 4

    .prologue
    .line 190
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v2, "source"

    const-string v3, "modrinth"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->projectId:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->favKey(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private isDefault(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 495
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defMc:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defMc:Ljava/lang/String;

    iget-object v2, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 498
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defLoader:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defLoader:Ljava/lang/String;

    iget-object v2, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private loadIcon(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 342
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 386
    :cond_0
    :goto_0
    return-void

    .line 345
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;

    invoke-direct {v1, p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$5;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private loadMcTags()V
    .locals 2

    .prologue
    .line 300
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$4;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 339
    return-void
.end method

.method private loadProject()V
    .locals 2

    .prologue
    .line 274
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$3;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 297
    return-void
.end method

.method private loadVersions(Ljava/lang/Runnable;)V
    .locals 2

    .prologue
    .line 389
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    .line 390
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 428
    :cond_0
    :goto_0
    return-void

    .line 393
    :cond_1
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsLoading:Z

    if-nez v0, :cond_0

    .line 396
    const/4 v0, 0x1

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsLoading:Z

    .line 397
    const/4 v0, 0x0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsError:Ljava/lang/String;

    .line 398
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;

    invoke-direct {v1, p0, p1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$6;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .prologue
    .line 109
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5

    .prologue
    .line 113
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    int-to-float v1, p3

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v1

    int-to-float v2, p4

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    int-to-float v3, p5

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    int-to-float v4, p6

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 115
    return-object v0
.end method

.method private panel(Landroid/widget/LinearLayout;)Landroid/view/View;
    .locals 1

    .prologue
    .line 504
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    return-object p1
.end method

.method private static prettyLoader(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 180
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 186
    :cond_0
    :goto_0
    return-object p0

    .line 183
    :cond_1
    const-string v0, "neoforge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 184
    const-string p0, "NeoForge"

    goto :goto_0

    .line 186
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method private showInfo()V
    .locals 22

    .prologue
    .line 509
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    .line 510
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->topTitle:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unduh - "

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lgit/artdeell/mojo/ext/browser/ContentApi;->LABELS:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget v5, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 513
    new-instance v2, Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 514
    new-instance v19, Landroid/widget/LinearLayout;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 515
    const/4 v3, 0x1

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 516
    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v6

    move-object/from16 v0, v19

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 517
    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 518
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 520
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v6

    .line 521
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v11

    .line 524
    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 525
    const/4 v2, 0x0

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 526
    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 527
    const/4 v2, -0x1

    const/4 v3, -0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    new-instance v21, Landroid/widget/LinearLayout;

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 530
    const/4 v2, 0x1

    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 531
    const/high16 v2, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    move-object/from16 v0, v21

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 532
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v3, "downloads"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v4, v2

    .line 535
    :goto_0
    const-string v3, "ic_px_mj_download"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 536
    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->fmtCount(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " unduhan"

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v7, 0x1

    const/high16 v8, 0x41e00000    # 28.0f

    move-object/from16 v2, p0

    .line 535
    invoke-static/range {v2 .. v8}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v2

    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v2, :cond_0

    .line 538
    const-string v3, "ic_px_mj_heart"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v5, "followers"

    .line 539
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->fmtCount(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " pengikut"

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v7, 0x1

    const/high16 v8, 0x41e00000    # 28.0f

    move-object/from16 v2, p0

    .line 538
    invoke-static/range {v2 .. v8}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v2

    .line 540
    const/4 v3, 0x0

    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v4, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 541
    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 542
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v3, "updated"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->ago(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 543
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 544
    const-string v8, "ic_px_mj_clock"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "diperbarui "

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v12, 0x0

    const/high16 v13, 0x41c00000    # 24.0f

    move-object/from16 v7, p0

    invoke-static/range {v7 .. v13}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v2

    .line 545
    const/4 v3, 0x0

    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v4, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 546
    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    :cond_0
    new-instance v2, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 551
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 552
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->iconBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1

    .line 553
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->iconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 555
    :cond_1
    const/high16 v3, 0x42500000    # 52.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v13

    const/high16 v3, 0x42500000    # 52.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0xe

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v18}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    move-object/from16 v0, v21

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->title:Ljava/lang/String;

    const/high16 v3, 0x41a00000    # 20.0f

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v6, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 558
    const/4 v3, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v4, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 559
    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 561
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v3, "author"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 562
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 563
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "oleh "

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v11, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v2, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v3, "description"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 567
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 568
    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x222223

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v4, v5}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 569
    const/4 v4, 0x0

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 570
    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 573
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v3, :cond_7

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "categories"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move-object v4, v3

    .line 574
    :goto_2
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_9

    .line 575
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 576
    const/4 v3, 0x0

    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_8

    .line 577
    if-lez v3, :cond_4

    .line 578
    const-string v7, " \u00b7 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    :cond_4
    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 534
    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v3, "downloads"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v4, v2

    goto/16 :goto_0

    .line 566
    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v3, "description"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 573
    :cond_7
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v4, "categories"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move-object v4, v3

    goto :goto_2

    .line 582
    :cond_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v5

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v3, v4, v5, v7}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 583
    const/4 v4, 0x0

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 584
    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 588
    :cond_9
    new-instance v3, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 589
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 590
    const/high16 v4, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/high16 v7, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 591
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->styleHeart(Landroid/widget/ImageView;)V

    .line 592
    new-instance v4, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$8;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/ImageView;)V

    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 601
    const/high16 v4, 0x42600000    # 56.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v13

    const/high16 v4, 0x42600000    # 56.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v18}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    move-object/from16 v0, v20

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v3, :cond_e

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "body"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 605
    :goto_4
    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->cleanMarkdown(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 606
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_17

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_17

    .line 609
    :goto_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_f

    .line 610
    new-instance v3, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 611
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 612
    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/high16 v7, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 613
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->panel(Landroid/widget/LinearLayout;)Landroid/view/View;

    .line 614
    const-string v4, "Deskripsi lengkap"

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41800000    # 16.0f

    const/4 v7, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v4, v5, v6, v7}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x222223

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4, v5, v7}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 616
    const/4 v4, 0x0

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v2, v4, v5, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 617
    const/4 v4, 0x0

    const v5, 0x3f8ccccd    # 1.1f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 618
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 619
    const/4 v13, -0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v18}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    :cond_a
    :goto_6
    const-string v2, "Unduh"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;

    move-result-object v2

    .line 629
    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$9;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$9;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-virtual {v2, v3}, Lcom/kdt/mcgui/MineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 635
    const/4 v13, -0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v18}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    move-object/from16 v0, p0

    iget v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_10

    .line 639
    const-string v2, "Modpack akan dipasang sebagai instance baru"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 645
    :goto_7
    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->instName:Ljava/lang/String;

    if-nez v4, :cond_b

    move-object/from16 v0, p0

    iget v4, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_12

    .line 646
    :cond_b
    :goto_8
    const/4 v4, 0x0

    .line 645
    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v11, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 647
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 648
    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v7, p0

    invoke-direct/range {v7 .. v13}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 653
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v2, :cond_13

    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v3, "slug"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 654
    :goto_9
    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v3, :cond_14

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "link_project"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_14

    .line 655
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Link Project"

    invoke-static/range {v4 .. v4}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    move-object/from16 v0, p0

    iget-object v4, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v5, "link_project"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 660
    :cond_c
    :goto_a
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-eqz v2, :cond_d

    .line 661
    const-string v2, "Lihat Kode Sumber"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "source_url"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addLink(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    const-string v2, "Laporkan Masalah"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "issues_url"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addLink(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 663
    const-string v2, "Wiki"

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "wiki_url"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addLink(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    const-string v2, "Discord"

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    const-string v4, "discord_url"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->addLink(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    :cond_d
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_16

    .line 667
    new-instance v12, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 668
    const/4 v2, 0x1

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 669
    const/high16 v2, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v12, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 670
    move-object/from16 v0, p0

    invoke-direct {v0, v12}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->panel(Landroid/widget/LinearLayout;)Landroid/view/View;

    .line 671
    const-string v2, "Link Terkait"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v6, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 672
    const/4 v2, 0x0

    move v10, v2

    :goto_b
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v2

    if-ge v10, v2, :cond_15

    .line 673
    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, [Ljava/lang/String;

    .line 674
    const-string v3, "ic_px_mj_link"

    const/4 v2, 0x0

    aget-object v4, v9, v2

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static/range {p0 .. p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x41d00000    # 26.0f

    move-object/from16 v2, p0

    invoke-static/range {v2 .. v8}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v2

    .line 675
    const/4 v3, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 676
    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v9}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$10;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;[Ljava/lang/String;)V

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 686
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 672
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_b

    .line 604
    :cond_e
    const-string v3, ""

    goto/16 :goto_4

    .line 621
    :cond_f
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->project:Lorg/json/JSONObject;

    if-nez v2, :cond_a

    .line 622
    const-string v2, "Memuat deskripsi..."

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v11, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 623
    const/high16 v3, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v4, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 624
    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_6

    .line 640
    :cond_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->instName:Ljava/lang/String;

    if-eqz v2, :cond_11

    .line 641
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Tujuan: "

    invoke-static/range {v3 .. v3}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->instName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lgit/artdeell/mojo/ext/browser/ContentApi;->FOLDERS:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget v4, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_7

    .line 643
    :cond_11
    const-string v2, "Belum ada instance dipilih (pilih di halaman pencarian)"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_7

    .line 646
    :cond_12
    const/16 v11, -0x6180

    goto/16 :goto_8

    .line 653
    :cond_13
    move-object/from16 v0, p0

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v3, "slug"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_9

    .line 656
    :cond_14
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_c

    move-object/from16 v0, p0

    iget-object v3, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 657
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "Link Project"

    invoke-static/range {v5 .. v5}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://modrinth.com/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Lgit/artdeell/mojo/ext/browser/ContentApi;->IDS:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget v8, v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    aget-object v7, v7, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    .line 688
    :cond_15
    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v8}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v0, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    :cond_16
    return-void

    :cond_17
    move-object v2, v3

    goto/16 :goto_5
.end method

.method private showMcList()V
    .locals 13

    .prologue
    const/high16 v12, 0x40800000    # 4.0f

    const/4 v11, -0x1

    const/4 v1, -0x2

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v3, 0x0

    .line 712
    const/4 v0, 0x1

    iput v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    .line 713
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->topTitle:Landroid/widget/TextView;

    const-string v2, "Pilih versi Minecraft"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 716
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 717
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 718
    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v0

    invoke-direct {p0, v12}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v7, v0, v2, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 719
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 722
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 723
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 724
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 725
    const-string v0, "Hanya Menampilkan Versi Rilis"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    invoke-static {p0, v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    .line 726
    const-string v0, "ic_px_mj_check"

    iget-boolean v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onlyRelease:Z

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v9, v0, v2, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V

    .line 727
    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;

    invoke-direct {v0, p0, v9}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$11;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Landroid/widget/TextView;)V

    invoke-static {v9, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 737
    const/16 v5, 0x8

    move-object v0, p0

    move v2, v1

    move v4, v3

    move v6, v3

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 741
    const-string v2, "Cari Versi MC"

    invoke-static/range {v2 .. v2}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 742
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 743
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 744
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 745
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 746
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 747
    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 748
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcQuery:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 749
    new-instance v2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$12;

    invoke-direct {v2, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$12;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 764
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    invoke-direct {p0, v11, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 767
    const-string v0, ""

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    .line 768
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    invoke-direct {p0, v12}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v12}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 769
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 771
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 772
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 773
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 774
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$13;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcAdapter:Landroid/widget/BaseAdapter;

    .line 820
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 821
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$14;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 829
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v11, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 831
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->versionsJson:Lorg/json/JSONArray;

    if-nez v0, :cond_0

    .line 832
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->mcStatus:Landroid/widget/TextView;

    const-string v1, "Memuat daftar versi..."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 833
    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$15;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$15;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadVersions(Ljava/lang/Runnable;)V

    .line 844
    :goto_0
    return-void

    .line 842
    :cond_0
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->applyMcFilter()V

    goto :goto_0
.end method

.method private showVersions(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V
    .locals 14

    .prologue
    .line 889
    const/4 v0, 0x2

    iput v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    .line 890
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    .line 891
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->topTitle:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  ["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->prettyLoader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 892
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 894
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 895
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 896
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 897
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 901
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 902
    const/4 v0, 0x4

    new-array v10, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput-object v1, v10, v0

    const/4 v0, 0x1

    const-string v1, "release"

    aput-object v1, v10, v0

    const/4 v0, 0x2

    const-string v1, "beta"

    aput-object v1, v10, v0

    const/4 v0, 0x3

    const-string v1, "alpha"

    aput-object v1, v10, v0

    .line 903
    const/4 v0, 0x4

    new-array v11, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Semua"

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v11, v0

    const/4 v0, 0x1

    const-string v1, "Release"

    aput-object v1, v11, v0

    const/4 v0, 0x2

    const-string v1, "Beta"

    aput-object v1, v11, v0

    const/4 v0, 0x3

    const-string v1, "Alpha"

    aput-object v1, v11, v0

    .line 904
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 905
    const/4 v0, 0x0

    move v7, v0

    :goto_1
    array-length v0, v10

    if-ge v7, v0, :cond_1

    .line 906
    aget-object v0, v10, v7

    .line 907
    aget-object v1, v11, v7

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v13

    .line 908
    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 909
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;

    invoke-direct {v1, p0, v0, v12, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;)V

    invoke-static {v13, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 917
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 905
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_1

    .line 891
    :cond_0
    const-string v0, ""

    goto/16 :goto_0

    .line 920
    :cond_1
    invoke-direct {p0, v12, v10}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->styleChips(Ljava/util/List;[Ljava/lang/String;)V

    .line 921
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 923
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 924
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 925
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 926
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$17;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->verAdapter:Landroid/widget/BaseAdapter;

    .line 947
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->verAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 948
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$18;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 957
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 958
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 959
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->applyVersionFilter()V

    .line 961
    return-void
.end method

.method private styleChips(Ljava/util/List;[Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/widget/TextView;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 964
    move v1, v2

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 965
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    if-nez v0, :cond_0

    aget-object v0, p2, v1

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->channelFilter:Ljava/lang/String;

    aget-object v3, p2, v1

    .line 966
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    move v3, v0

    .line 967
    :goto_1
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p0, v0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->styleChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    .line 964
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    move v3, v2

    .line 966
    goto :goto_1

    .line 969
    :cond_3
    return-void
.end method

.method private styleHeart(Landroid/widget/ImageView;)V
    .locals 5

    .prologue
    .line 694
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->favKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->isFav(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 695
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v1, :cond_1

    const-string v0, "ic_px_mj_heart"

    :goto_0
    const-string v3, "drawable"

    .line 696
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 695
    invoke-virtual {v2, v0, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 697
    if-eqz v0, :cond_0

    .line 698
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 700
    :cond_0
    if-eqz v1, :cond_2

    const v0, -0x905b

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 701
    return-void

    .line 695
    :cond_1
    const-string v0, "ic_px_mj_heart_outline"

    goto :goto_0

    .line 700
    :cond_2
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v0

    goto :goto_1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 119
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->destroyed:Z

    if-nez v0, :cond_0

    .line 120
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 122
    :cond_0
    return-void
.end method

.method private versionRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 14

    .prologue
    .line 989
    const-string v0, "version_type"

    const-string v1, "release"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 992
    const-string v1, "release"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 993
    const v3, -0xe4b2d2

    .line 994
    const v2, -0xd1338f

    .line 995
    const-string v1, "R"

    .line 996
    const-string v0, "Stabil"

    invoke-static/range {v0 .. v0}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    move v8, v2

    .line 1008
    :goto_0
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1009
    const/4 v0, 0x0

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v9, v0, v2, v4, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1010
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1011
    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1012
    const/16 v0, 0x10

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1013
    if-eqz p2, :cond_3

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->panel(Landroid/content/Context;)I

    move-result v0

    :goto_1
    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1014
    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v10, v0, v2, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1016
    const/high16 v0, 0x41a00000    # 20.0f

    const/4 v2, 0x1

    invoke-static {p0, v1, v0, v8, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 1017
    const/16 v0, 0x11

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1018
    invoke-static {v3}, Lgit/artdeell/mojo/ext/browser/Ui;->flat(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1019
    const/high16 v0, 0x42300000    # 44.0f

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v1

    const/high16 v0, 0x42300000    # 44.0f

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1022
    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1023
    const-string v0, "name"

    const-string v1, "version_number"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1024
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->currentGroup:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1025
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1026
    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1027
    const/16 v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1028
    const/4 v0, 0x0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1029
    const-string v1, "ic_px_mj_download"

    const-string v0, "downloads"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->fmtCount(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    .line 1030
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, 0x41c00000    # 24.0f

    move-object v0, p0

    .line 1029
    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1031
    const-string v0, "date_published"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->ago(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1032
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1033
    const-string v1, "ic_px_mj_clock"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, 0x41c00000    # 24.0f

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/Ui;->iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;

    move-result-object v13

    .line 1034
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0xe

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1036
    :cond_0
    const/high16 v0, 0x41400000    # 12.0f

    const/4 v1, 0x1

    invoke-static {p0, v7, v0, v8, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1037
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0xe

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lpM(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1038
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1039
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1041
    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1042
    return-object v9

    .line 997
    :cond_1
    const-string v1, "beta"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 998
    const v3, -0xa5b5e6

    .line 999
    const/16 v2, -0x4d00

    .line 1000
    const-string v1, "B"

    .line 1001
    const-string v0, "Beta"

    move-object v7, v0

    move v8, v2

    goto/16 :goto_0

    .line 1003
    :cond_2
    const v3, -0xa5e0e1

    .line 1004
    const v2, -0xadae

    .line 1005
    const-string v1, "A"

    .line 1006
    const-string v0, "Alpha"

    move-object v7, v0

    move v8, v2

    goto/16 :goto_0

    .line 1013
    :cond_3
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    goto/16 :goto_1
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .prologue
    .line 262
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 263
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showMcList()V

    .line 269
    :goto_0
    return-void

    .line 264
    :cond_0
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 265
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showInfo()V

    goto :goto_0

    .line 267
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v7, 0x0

    .line 197
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 198
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/CfClient;->init(Landroid/content/Context;)V

    .line 200
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "hit"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    sget-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->IDS:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "type"

    invoke-virtual {v1, v2, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->typeIdx:I

    .line 206
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "instName"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->instName:Ljava/lang/String;

    .line 207
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "gameDir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->gameDir:Ljava/lang/String;

    .line 208
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "defMc"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defMc:Ljava/lang/String;

    .line 209
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "defLoader"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->defLoader:Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v1, "project_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->projectId:Ljava/lang/String;

    .line 211
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->title:Ljava/lang/String;

    .line 213
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 216
    new-instance v1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$1;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$1;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 225
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 226
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 228
    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v8}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    const-string v2, "ic_px_arrow_left"

    const/high16 v3, 0x42080000    # 34.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v2, v3, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->iconView(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/ImageView;

    move-result-object v2

    .line 230
    invoke-direct {p0, v8}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v6}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 231
    new-instance v3, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$2;

    invoke-direct {v3, p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$2;-><init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->click(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 237
    const-string v3, ""

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textPrimary(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {p0, v3, v4, v5, v6}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->topTitle:Landroid/widget/TextView;

    .line 238
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lgit/artdeell/mojo/ext/browser/Ui;->backArrow(Landroid/widget/ImageView;)V


    .line 239
    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->topTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    const/4 v2, -0x2

    invoke-direct {p0, v9, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    .line 243
    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->setContentView(Landroid/view/View;)V

    .line 246
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showInfo()V

    .line 247
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadProject()V

    .line 248
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadMcTags()V

    .line 249
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->hit:Lorg/json/JSONObject;

    const-string v1, "icon_url"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->loadIcon(Ljava/lang/String;)V

    .line 250
    :goto_0
    return-void

    .line 201
    :catch_0
    move-exception v0

    .line 202
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->finish()V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 254
    const/4 v0, 0x1

    iput-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->destroyed:Z

    .line 255
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 256
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 257
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 258
    return-void
.end method
