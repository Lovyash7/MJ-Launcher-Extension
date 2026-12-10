.class public Lgit/artdeell/mojo/game/renderer/GameRenderer;
.super Ljava/lang/Object;
.source "GameRenderer.java"


# static fields
.field private static final FALLBACK_RENDERER:Ljava/lang/String; = "opengles2"

.field private static final TAG:Ljava/lang/String; = "Renderer"


# instance fields
.field private currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

.field private environment:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    .line 53
    invoke-static {p1}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object p1

    iput-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    if-nez p1, :cond_0

    .line 54
    const-string p1, "opengles2"

    invoke-static {p1}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object p1

    iput-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    .line 55
    :cond_0
    iget-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Failed to create the current renderer!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;
    .locals 2

    .line 65
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "mesa_desktop_ext"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "opengles2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_2
    const-string/jumbo v0, "vulkan_zink"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_3
    const-string v0, "freedreno_kgsl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_4
    const-string v0, "mesa_desktop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_5
    const-string v0, "opengles3_ltw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_6
    const-string/jumbo v0, "vulkan_legacyzink"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_7
    const-string v0, "opengles2_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_8
    const-string v0, "opengles2_4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    invoke-static {p0}, Lgit/artdeell/mojo/ext/ExtRenderers;->getSpec(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    .line 77
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown renderer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Renderer"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 74
    :pswitch_0
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$ExtMesaRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$ExtMesaRenderSpec;-><init>()V

    return-object p0

    .line 71
    :pswitch_1
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$ZinkRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$ZinkRenderSpec;-><init>()V

    return-object p0

    .line 72
    :pswitch_2
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$FreedrenoRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$FreedrenoRenderSpec;-><init>()V

    return-object p0

    .line 73
    :pswitch_3
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec;-><init>()V

    return-object p0

    .line 70
    :pswitch_4
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$LTWRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$LTWRenderSpec;-><init>()V

    return-object p0

    .line 75
    :pswitch_5
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$LegacyZinkRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/MesaRenderSpec$LegacyZinkRenderSpec;-><init>()V

    return-object p0

    .line 69
    :pswitch_6
    new-instance p0, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$GL4ESRenderSpec;

    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$GL4ESRenderSpec;-><init>()V

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68425f56 -> :sswitch_8
        -0x68425f55 -> :sswitch_7
        -0x66495bf7 -> :sswitch_6
        -0x6118e99a -> :sswitch_5
        -0x26d6f93d -> :sswitch_4
        -0x17335d98 -> :sswitch_3
        0xb5cfbc0 -> :sswitch_2
        0x5c984e35 -> :sswitch_1
        0x7c1ea6a5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_6
        :pswitch_0
    .end packed-switch
.end method

.method public static setRendererLibraryPath(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 90
    :cond_0
    invoke-static {p0}, Lgit/artdeell/mojoexec/MojoExec;->setNativeLibraryDir(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCurrentRenderer()Lgit/artdeell/mojo/game/renderer/RenderSpec;
    .locals 1

    .line 121
    iget-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    return-object v0
.end method

.method public maybeSetupRenderer()Z
    .locals 2

    .line 152
    sget-object v0, Lgit/artdeell/mojo/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    iget-object v1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    invoke-interface {v1}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->librarySearchPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->setRendererLibraryPath(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iget-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    invoke-interface {v0}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->setupRenderer()Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to setup renderer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    invoke-interface {v1}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", falling back to opengles2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Renderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const-string v0, "opengles2"

    invoke-static {v0}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v0

    invoke-interface {v0}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->setupRenderer()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public overrideVulkanDriver()V
    .locals 3

    .line 166
    sget-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_FREEDRENO_SYSMEM:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    const-string v1, "TU_DEBUG"

    const-string v2, "sysmem"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    :cond_0
    sget-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_UBWC_WORKAROUND:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    const-string v1, "FD_DEV_FEATURES"

    const-string v2, "enable_tp_ubwc_flag_hint=1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    :cond_1
    invoke-static {}, Lgit/artdeell/mojo/vulkan/DriverManager;->getPreferredDriver()Lgit/artdeell/mojo/vulkan/driver/Driver;

    move-result-object v0

    .line 170
    invoke-static {v0}, Lgit/artdeell/mojo/vulkan/DriverManager;->getDriverRoot(Lgit/artdeell/mojo/vulkan/driver/Driver;)Ljava/io/File;

    move-result-object v1

    .line 171
    invoke-interface {v0}, Lgit/artdeell/mojo/vulkan/driver/Driver;->getMainLibrary()Ljava/lang/String;

    move-result-object v0

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lgit/artdeell/mojoexec/MojoExec;->configureCustomVulkanDriver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setCurrentRenderer(Lgit/artdeell/mojo/game/renderer/RenderSpec;)V
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Replacing default renderer with the new: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Renderer"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iput-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    return-void
.end method

.method public setCurrentRenderer(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 141
    invoke-static {p1}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->setCurrentRenderer(Lgit/artdeell/mojo/game/renderer/RenderSpec;)V

    return-void

    .line 142
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid renderer string"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setupEnvironment(Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 103
    const-string p1, "Renderer"

    const-string v0, "Tried to call setupEnvironment in already initialized environment"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 106
    :cond_0
    iget-object v1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    invoke-interface {v1, p1, v0}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->setupEnvironment(Landroid/content/Context;Ljava/util/Map;)V

    iget-object v1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->currentRenderer:Lgit/artdeell/mojo/game/renderer/RenderSpec;

    invoke-static {p1, v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->applyUserConfig(Landroid/content/Context;Ljava/util/Map;Lgit/artdeell/mojo/game/renderer/RenderSpec;)V

    .line 107
    iget-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Added renderer env: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lgit/artdeell/mojo/Logger;->appendToLog(Ljava/lang/String;)V

    .line 109
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 111
    :cond_1
    iget-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    const/4 p1, 0x0

    .line 112
    iput-object p1, p0, Lgit/artdeell/mojo/game/renderer/GameRenderer;->environment:Ljava/util/Map;

    return-void
.end method
