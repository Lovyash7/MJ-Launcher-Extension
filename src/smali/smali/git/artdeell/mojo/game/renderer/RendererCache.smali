.class public Lgit/artdeell/mojo/game/renderer/RendererCache;
.super Ljava/lang/Object;
.source "RendererCache.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static sCompatibleRenderers:Lgit/artdeell/mojo/game/renderer/RendererCache;


# instance fields
.field public final rendererDisplayNames:[Ljava/lang/String;

.field public final rendererIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lgit/artdeell/mojo/game/renderer/RendererCache;->rendererIds:Ljava/util/List;

    .line 28
    iput-object p2, p0, Lgit/artdeell/mojo/game/renderer/RendererCache;->rendererDisplayNames:[Ljava/lang/String;

    return-void
.end method

.method public static getCompatibleRenderers(Landroid/content/Context;)Lgit/artdeell/mojo/game/renderer/RendererCache;
    .locals 10

    .line 39
    sget-object v0, Lgit/artdeell/mojo/game/renderer/RendererCache;->sCompatibleRenderers:Lgit/artdeell/mojo/game/renderer/RendererCache;

    if-eqz v0, :cond_0

    return-object v0

    .line 40
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 42
    const-string v6, "mesa_desktop_ext"

    const-string/jumbo v7, "vulkan_legacyzink"

    const-string v1, "opengles2"

    const-string v2, "opengles3_ltw"

    const-string/jumbo v3, "vulkan_zink"

    const-string v4, "freedreno_kgsl"

    const-string v5, "mesa_desktop"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 45
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x7

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 46
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_2

    .line 47
    aget-object v7, v1, v6

    .line 48
    invoke-static {v7}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v8

    .line 50
    invoke-interface {v8, p0}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->compatibleDevice(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_1

    .line 51
    :cond_1
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-interface {v8}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->displayName()I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 54
    :cond_2
    invoke-static {p0, v2, v4}, Lgit/artdeell/mojo/ext/ExtRenderers;->appendTo(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->trimToSize()V

    .line 55
    invoke-virtual {v4}, Ljava/util/ArrayList;->trimToSize()V

    .line 56
    new-instance p0, Lgit/artdeell/mojo/game/renderer/RendererCache;

    new-array v0, v5, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v2, v0}, Lgit/artdeell/mojo/game/renderer/RendererCache;-><init>(Ljava/util/List;[Ljava/lang/String;)V

    sput-object p0, Lgit/artdeell/mojo/game/renderer/RendererCache;->sCompatibleRenderers:Lgit/artdeell/mojo/game/renderer/RendererCache;

    return-object p0
.end method

.method public static releaseRendererCache()V
    .locals 1

    .line 63
    sget-object v0, Lgit/artdeell/mojo/game/renderer/RendererCache;->sCompatibleRenderers:Lgit/artdeell/mojo/game/renderer/RendererCache;

    iget-object v0, v0, Lgit/artdeell/mojo/game/renderer/RendererCache;->rendererIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 64
    sput-object v0, Lgit/artdeell/mojo/game/renderer/RendererCache;->sCompatibleRenderers:Lgit/artdeell/mojo/game/renderer/RendererCache;

    return-void
.end method
