.class public Lgit/artdeell/mojo/ext/ExtRenderSpec;
.super Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec;
.source "ExtRenderSpec.java"


# instance fields
.field private final info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;


# direct methods
.method public constructor <init>(Lgit/artdeell/mojo/ext/ExtRenderers$Info;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec;-><init>()V

    .line 17
    iput-object p1, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    .line 18
    return-void
.end method

.method private abs(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 44
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->libDir:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public compatibleDevice(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 21
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->fileExists(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->fileExists(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public displayName()I
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method protected glesVersion()I
    .locals 4

    .prologue
    const/4 v0, 0x3

    .line 71
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gles_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 73
    :goto_0
    return v0

    .line 72
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public library()Ljava/lang/String;
    .locals 4

    .prologue
    .line 30
    const-string v0, "auto"

    .line 32
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lib_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "auto"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 35
    :goto_0
    iget-object v1, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->fileExists(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "libEGL.so"

    iget-object v2, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 36
    :goto_1
    iget-object v2, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/ExtRenderers;->fileExists(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/lang/String;)Z

    move-result v2

    .line 37
    const-string v3, "gl"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v2, :cond_1

    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    .line 40
    :goto_2
    return-object v0

    .line 35
    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    .line 38
    :cond_1
    const-string v3, "egl"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    goto :goto_2

    .line 39
    :cond_2
    if-eqz v1, :cond_3

    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    goto :goto_2

    .line 40
    :cond_3
    if-eqz v2, :cond_4

    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    goto :goto_2

    .line 33
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public librarySearchPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->libDir:Ljava/lang/String;

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public setupEnvironment(Landroid/content/Context;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 78
    invoke-super {p0, p1, p2}, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec;->setupEnvironment(Landroid/content/Context;Ljava/util/Map;)V

    .line 80
    const-string v0, "force_glsl_extensions_warn"

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    const-string v0, "allow_higher_compat_version"

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    const-string v0, "allow_glsl_extension_directive_midshader"

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    const-string v0, "LIBGL_VGPU_DUMP"

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    const-string v0, "LIBGL_NOERROR"

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    invoke-interface {p2, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 86
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    invoke-static {v0, p2}, Lgit/artdeell/mojo/ext/ExtRenderers;->applyDefs(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/util/Map;)V

    .line 87
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 88
    const-string v1, "mobileglues"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MG_DIR_PATH"

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    :try_start_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "MG"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 92
    const-string v1, "MG_DIR_PATH"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    :cond_0
    :goto_0
    return-void

    .line 93
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public setupRenderer()Z
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/ExtRenderSpec;->library()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/ExtRenderSpec;->glesVersion()I

    move-result v2

    invoke-direct {p0, v1}, Lgit/artdeell/mojo/ext/ExtRenderSpec;->abs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ExtRenderSpec: loading "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v4, "ExtRenderSpec"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v3, v6, v0, v2}, Lgit/artdeell/mojoexec/MojoExec;->prepareEgl(Ljava/lang/String;ZZI)Z

    move-result v4

    if-eqz v4, :cond_0

    return v0

    :cond_0
    invoke-static {v3, v0, v0, v2}, Lgit/artdeell/mojoexec/MojoExec;->prepareEgl(Ljava/lang/String;ZZI)Z

    move-result v4

    return v4
.end method

.method public tag()Ljava/lang/String;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderSpec;->info:Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    return-object v0
.end method
