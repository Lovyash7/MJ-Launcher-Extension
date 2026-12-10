.class public final Lgit/artdeell/mojo/ext/ExtRenderers;
.super Ljava/lang/Object;
.source "ExtRenderers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgit/artdeell/mojo/ext/ExtRenderers$Info;,
        Lgit/artdeell/mojo/ext/ExtRenderers$Def;
    }
.end annotation


# static fields
.field private static final CFG:Ljava/lang/String; = "mj_ext_renderer_cfg"

.field public static final PREFIX:Ljava/lang/String; = "plugin:"

.field private static cache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/ExtRenderers$Info;",
            ">;"
        }
    .end annotation
.end field

.field private static cacheLocale:Ljava/util/Locale;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static app()Landroid/content/Context;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 48
    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 49
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 50
    check-cast v0, Landroid/app/Application;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    :goto_0
    return-object v0

    .line 51
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 52
    goto :goto_0
.end method

.method public static appendTo(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 225
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->list()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    .line 226
    new-instance v2, Lgit/artdeell/mojo/ext/ExtRenderSpec;

    invoke-direct {v2, v0}, Lgit/artdeell/mojo/ext/ExtRenderSpec;-><init>(Lgit/artdeell/mojo/ext/ExtRenderers$Info;)V

    .line 227
    invoke-virtual {v2, p0}, Lgit/artdeell/mojo/ext/ExtRenderSpec;->compatibleDevice(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 228
    iget-object v2, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->displayName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (plugin)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 231
    :cond_1
    return-void
.end method

.method public static applyDefs(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgit/artdeell/mojo/ext/ExtRenderers$Info;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 240
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 241
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    .line 242
    const-string v1, "Selectable"

    iget-object v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 243
    iget-object v1, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    const-string v1, "ck_"

    iget-object v4, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v5, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v1, 0x1

    .line 244
    :goto_1
    if-eqz v1, :cond_0

    iget-object v1, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    const-string v4, "sv_"

    iget-object v5, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v6, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 243
    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    .line 245
    :cond_3
    const-string v1, "Customizable"

    iget-object v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 246
    const-string v1, "cu_"

    iget-object v4, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v5, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 247
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 248
    :cond_4
    const-string v1, "Toggleable"

    iget-object v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 249
    const-string v1, "tg2_"

    iget-object v4, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v5, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v4, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->toggle:Z

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->value:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 252
    :cond_5
    return-void
.end method

.method public static applyUserConfig(Landroid/content/Context;Ljava/util/Map;Lgit/artdeell/mojo/game/renderer/RenderSpec;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lgit/artdeell/mojo/game/renderer/RenderSpec;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 265
    if-nez p2, :cond_1

    .line 277
    :cond_0
    :goto_0
    return-void

    .line 266
    :cond_1
    invoke-interface {p2}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->tag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lgit/artdeell/mojo/ext/ExtRenderers;->tune(Ljava/lang/String;Ljava/util/Map;)V

    .line 268
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "env_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p2}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->tag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 269
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    .line 270
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 271
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 272
    if-lez v4, :cond_2

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 274
    :catch_0
    move-exception v0

    .line 275
    const-string v1, "ExtRenderers"

    const-string v2, "applyUserConfig failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static clearDefs(Lgit/artdeell/mojo/ext/ExtRenderers$Info;)V
    .locals 7

    .prologue
    .line 255
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 256
    iget-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    .line 257
    const-string v3, "ck_"

    iget-object v4, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v5, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "sv_"

    iget-object v5, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v6, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "cu_"

    iget-object v5, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v6, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    .line 258
    invoke-static {v4, v5, v6}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "tg2_"

    iget-object v5, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lgit/artdeell/mojo/ext/ExtRenderers;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 260
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 261
    return-void
.end method

.method public static fileExists(Lgit/artdeell/mojo/ext/ExtRenderers$Info;Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 300
    if-eqz p1, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->libDir:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static find(Ljava/lang/String;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 214
    if-eqz p0, :cond_0

    const-string v0, "plugin:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move-object v0, v1

    .line 216
    :goto_0
    return-object v0

    .line 215
    :cond_1
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->list()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    iget-object v3, v0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_3
    move-object v0, v1

    .line 216
    goto :goto_0
.end method

.method public static getSpec(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;
    .locals 2

    .prologue
    .line 220
    invoke-static {p0}, Lgit/artdeell/mojo/ext/ExtRenderers;->find(Ljava/lang/String;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    move-result-object v1

    .line 221
    if-nez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lgit/artdeell/mojo/ext/ExtRenderSpec;

    invoke-direct {v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderSpec;-><init>(Lgit/artdeell/mojo/ext/ExtRenderers$Info;)V

    goto :goto_0
.end method

.method public static k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static libName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 100
    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 103
    :cond_0
    :goto_0
    return-object p0

    .line 101
    :cond_1
    const-string v0, "**|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 102
    :cond_2
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 103
    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method public static declared-synchronized list()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/ExtRenderers$Info;",
            ">;"
        }
    .end annotation

    .prologue
    .line 57
    const-class v1, Lgit/artdeell/mojo/ext/ExtRenderers;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lgit/artdeell/mojo/ext/ExtRenderers;->cache:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sget-object v2, Lgit/artdeell/mojo/ext/ExtRenderers;->cacheLocale:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->scan()V

    .line 58
    :cond_1
    sget-object v0, Lgit/artdeell/mojo/ext/ExtRenderers;->cache:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 57
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static parseEnv(Ljava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 200
    if-nez p0, :cond_1

    .line 211
    :cond_0
    return-void

    .line 201
    :cond_1
    const/4 v1, 0x0

    .line 202
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v3

    :goto_0
    if-ge v2, v5, :cond_0

    aget-object v6, v4, v2

    .line 203
    const/16 v0, 0x3d

    invoke-virtual {v6, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 204
    if-lez v7, :cond_2

    .line 205
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 206
    add-int/lit8 v1, v7, 0x1

    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    :goto_1
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_0

    .line 207
    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 208
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ":"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    move-object v0, v1

    goto :goto_1
.end method

.method private static parseV1(Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x2

    .line 178
    const-string v1, "renderer"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 179
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    .line 196
    :cond_0
    :goto_0
    return-object v0

    .line 180
    :cond_1
    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 181
    array-length v1, v2

    if-lt v1, v5, :cond_0

    .line 182
    new-instance v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    invoke-direct {v1}, Lgit/artdeell/mojo/ext/ExtRenderers$Info;-><init>()V

    .line 183
    iget-object v3, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v3, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->pkg:Ljava/lang/String;

    .line 184
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "plugin:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    .line 185
    const/4 v3, 0x0

    aget-object v3, v2, v3

    iput-object v3, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->displayName:Ljava/lang/String;

    .line 186
    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-static {v3}, Lgit/artdeell/mojo/ext/ExtRenderers;->libName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    .line 187
    array-length v3, v2

    if-le v3, v5, :cond_2

    aget-object v0, v2, v5

    invoke-static {v0}, Lgit/artdeell/mojo/ext/ExtRenderers;->libName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    iput-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    .line 188
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    iput-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->libDir:Ljava/lang/String;

    .line 189
    const-string v0, "des"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->description:Ljava/lang/String;

    .line 190
    const-string v0, "pojavEnv"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    invoke-static {v0, v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->parseEnv(Ljava/lang/String;Ljava/util/Map;)V

    .line 192
    iget-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v2, "LIBGL_EGL"

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    iget-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v2, "LIBGL_GLES"

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    iget-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v2, "POJAVEXEC_EGL"

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    iget-object v0, v1, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v2, "DLOPEN"

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 196
    goto :goto_0
.end method

.method private static parseV2(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 120
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v0

    .line 121
    new-instance v3, Landroid/content/res/Configuration;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 122
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 123
    iget-object v4, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v4, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 124
    const-string v0, "fclPlugin_V2"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 127
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 131
    :goto_0
    new-instance v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    invoke-direct {v5}, Lgit/artdeell/mojo/ext/ExtRenderers$Info;-><init>()V

    .line 132
    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->pkg:Ljava/lang/String;

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "plugin:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->id:Ljava/lang/String;

    .line 134
    const-string v3, "displayName"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->displayName:Ljava/lang/String;

    .line 135
    const-string v3, "des"

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->description:Ljava/lang/String;

    .line 136
    const-string v3, "rendererId"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->rendererId:Ljava/lang/String;

    .line 137
    const-string v3, "rendererGLPath"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lgit/artdeell/mojo/ext/ExtRenderers;->libName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->glLib:Ljava/lang/String;

    .line 138
    const-string v3, "rendererEGLPath"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lgit/artdeell/mojo/ext/ExtRenderers;->libName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->eglLib:Ljava/lang/String;

    .line 139
    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    iput-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->libDir:Ljava/lang/String;

    .line 140
    iget-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->rendererId:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->rendererId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    iget-object v3, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v6, "POJAV_RENDERER"

    iget-object v7, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->rendererId:Ljava/lang/String;

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    :cond_0
    const-string v3, "env"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    move v3, v2

    .line 142
    :goto_1
    if-eqz v6, :cond_9

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_9

    .line 143
    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 144
    const-string v0, "type"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 145
    const-string v8, "key"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 146
    const-string v9, "NormalEnv"

    invoke-virtual {v0, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 147
    iget-object v0, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    const-string v9, "value"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    :cond_1
    :goto_2
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    .line 128
    :catch_0
    move-exception v0

    .line 129
    new-instance v0, Lorg/json/JSONObject;

    const-string v5, "\\\""

    const-string v6, "\""

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 150
    :cond_2
    new-instance v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;

    invoke-direct {v9}, Lgit/artdeell/mojo/ext/ExtRenderers$Def;-><init>()V

    .line 151
    iput-object v8, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->key:Ljava/lang/String;

    .line 152
    invoke-static {v4, p2, v7, v8}, Lgit/artdeell/mojo/ext/ExtRenderers;->title(Landroid/content/res/Resources;Landroid/os/Bundle;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->title:Ljava/lang/String;

    .line 153
    const-string v8, "SelectableEnv"

    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 154
    const-string v0, "Selectable"

    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    .line 155
    const-string v0, "check"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    move-object v0, v1

    :goto_3
    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->check:Ljava/lang/Boolean;

    .line 156
    const-string v0, "items"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 157
    const-string v7, "defaultValue"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    .line 158
    iget-object v7, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->values:Ljava/util/List;

    iget-object v8, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    const-string v7, "values"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    move v0, v2

    .line 160
    :goto_4
    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v0, v8, :cond_6

    .line 161
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 162
    iget-object v10, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->values:Ljava/util/List;

    invoke-interface {v10, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    iget-object v10, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->values:Ljava/util/List;

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 155
    :cond_4
    const-string v0, "check"

    const/4 v8, 0x1

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_3

    .line 164
    :cond_5
    const-string v8, "CustomizableEnv"

    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 165
    const-string v0, "Customizable"

    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    .line 166
    const-string v0, "defaultValue"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, ""

    :goto_5
    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->defaultValue:Ljava/lang/String;

    .line 172
    :cond_6
    :goto_6
    iget-object v0, v5, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 166
    :cond_7
    const-string v0, "defaultValue"

    const-string v8, ""

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 167
    :cond_8
    const-string v8, "ToggleableEnv"

    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 168
    const-string v0, "Toggleable"

    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->type:Ljava/lang/String;

    .line 169
    const-string v0, "value"

    const-string v8, "1"

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->value:Ljava/lang/String;

    .line 170
    const-string v0, "toggle"

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v9, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->toggle:Z

    goto :goto_6

    .line 174
    :cond_9
    return-object v5
.end method

.method public static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .prologue
    .line 296
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mj_ext_renderer_cfg"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static putIfAbsent(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 292
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    :cond_0
    return-void
.end method

.method public static declared-synchronized rescan()I
    .locals 2

    .prologue
    .line 62
    const-class v1, Lgit/artdeell/mojo/ext/ExtRenderers;

    monitor-enter v1

    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->scan()V

    .line 63
    sget-object v0, Lgit/artdeell/mojo/ext/ExtRenderers;->cache:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    monitor-exit v1

    return v0

    .line 62
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static scan()V
    .locals 10

    .prologue
    .line 71
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 72
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v0

    .line 73
    if-eqz v0, :cond_3

    .line 75
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 76
    const/16 v0, 0x80

    invoke-virtual {v4, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 78
    iget-object v6, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    if-eqz v6, :cond_0

    .line 80
    const/4 v1, 0x0

    .line 82
    :try_start_1
    const-string v2, "fclPlugin_V2"

    invoke-virtual {v6, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v4, v0, v6}, Lgit/artdeell/mojo/ext/ExtRenderers;->parseV2(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    .line 86
    :cond_1
    :goto_1
    if-nez v1, :cond_4

    :try_start_2
    const-string v2, "fclPlugin"

    invoke-virtual {v6, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->truthy(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "zalithRendererPlugin"

    invoke-virtual {v6, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lgit/artdeell/mojo/ext/ExtRenderers;->truthy(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 87
    :cond_2
    invoke-static {v0, v6}, Lgit/artdeell/mojo/ext/ExtRenderers;->parseV1(Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;)Lgit/artdeell/mojo/ext/ExtRenderers$Info;

    move-result-object v0

    .line 89
    :goto_2
    if-eqz v0, :cond_0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 91
    :catch_0
    move-exception v0

    .line 92
    const-string v1, "ExtRenderers"

    const-string v2, "scan failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 95
    :cond_3
    sput-object v3, Lgit/artdeell/mojo/ext/ExtRenderers;->cache:Ljava/util/List;

    .line 96
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sput-object v0, Lgit/artdeell/mojo/ext/ExtRenderers;->cacheLocale:Ljava/util/Locale;

    .line 97
    return-void

    .line 83
    :catch_1
    move-exception v2

    .line 84
    :try_start_3
    const-string v7, "ExtRenderers"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V2 parse failed for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :cond_4
    move-object v0, v1

    goto :goto_2
.end method

.method private static title(Landroid/content/res/Resources;Landroid/os/Bundle;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 108
    :try_start_0
    const-string v0, "title"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_0

    .line 110
    const-string v1, "key"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 111
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p3

    .line 115
    :cond_0
    :goto_0
    return-object p3

    .line 113
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static truthy(Ljava/lang/Object;)Z
    .locals 2

    .prologue
    .line 67
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "true"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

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

.method private static tune(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 281
    if-nez p0, :cond_1

    .line 289
    :cond_0
    :goto_0
    return-void

    .line 282
    :cond_1
    const-string v0, "opengles2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 283
    const-string v0, "LIBGL_NORMALIZE"

    const-string v1, "1"

    invoke-static {p1, v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->putIfAbsent(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    const-string v0, "LIBGL_MIPMAP"

    const-string v1, "3"

    invoke-static {p1, v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->putIfAbsent(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    const-string v0, "LIBGL_NOINTOVLHACK"

    const-string v1, "1"

    invoke-static {p1, v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->putIfAbsent(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 286
    :cond_2
    const-string v0, "vulkan_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "mesa_desktop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 287
    :cond_3
    const-string v0, "mesa_glthread"

    const-string v1, "true"

    invoke-static {p1, v0, v1}, Lgit/artdeell/mojo/ext/ExtRenderers;->putIfAbsent(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
