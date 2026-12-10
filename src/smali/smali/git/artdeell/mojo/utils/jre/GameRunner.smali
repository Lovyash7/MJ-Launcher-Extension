.class public Lgit/artdeell/mojo/utils/jre/GameRunner;
.super Ljava/lang/Object;
.source "GameRunner.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAuthlibInjectorArgs(Ljava/util/List;Lgit/artdeell/mojo/authenticator/accounts/Account;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lgit/artdeell/mojo/authenticator/accounts/Account;",
            ")V"
        }
    .end annotation

    .line 366
    invoke-static {p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->urlFor(Lgit/artdeell/mojo/authenticator/accounts/Account;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    iget-object p1, p1, Lgit/artdeell/mojo/authenticator/AuthType;->injectorUrl:Ljava/lang/String;

    if-nez p1, :cond_1

    return-void

    .line 368
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-javaagent:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lgit/artdeell/mojo/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/authlib-injector/authlib-injector.jar="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static addNoBlocklistArgs(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 372
    sget-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_DISABLE_BLOCKLIST:Z

    if-nez v0, :cond_0

    return-void

    .line 373
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-javaagent:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lgit/artdeell/mojo/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/noblocklist/NoBlocklist-1.0-SNAPSHOT-all.jar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static affectedByRenderDistanceIssue(Lgit/artdeell/mojo/JVersionList$Version;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 95
    sget-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_USE_ANGLE:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 96
    :cond_0
    invoke-static {}, Lgit/artdeell/mojo/utils/GpuUtils;->getGlInfo()Lgit/artdeell/mojo/utils/GpuUtils$GLInfo;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lgit/artdeell/mojo/utils/GpuUtils$GLInfo;->isAdreno()Z

    move-result v2

    if-eqz v2, :cond_1

    iget v0, v0, Lgit/artdeell/mojo/utils/GpuUtils$GLInfo;->glesMajorVersion:I

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    .line 100
    invoke-static {p0}, Lgit/artdeell/mojo/utils/DateUtils;->getOriginalReleaseDate(Lgit/artdeell/mojo/JVersionList$Version;)Ljava/util/Date;

    move-result-object p0

    const/4 v0, 0x2

    const/16 v2, 0x19

    const/16 v3, 0x7e9

    invoke-static {p0, v3, v0, v2}, Lgit/artdeell/mojo/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private static checkRenderDistance(Lgit/artdeell/mojo/JVersionList$Version;Ljava/io/File;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 104
    invoke-static {p0}, Lgit/artdeell/mojo/utils/jre/GameRunner;->affectedByRenderDistanceIssue(Lgit/artdeell/mojo/JVersionList$Version;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 105
    :cond_0
    invoke-static {p1}, Lgit/artdeell/mojo/utils/jre/GameRunner;->hasSodium(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 107
    :cond_1
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/utils/MCOptionUtils;->load()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 109
    const-string p1, "Tools"

    const-string v1, "Failed to load config"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    :goto_0
    const-string p0, "renderDistance"

    invoke-static {p0}, Lgit/artdeell/mojo/utils/MCOptionUtils;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0xc

    invoke-static {p0, p1}, Lgit/artdeell/mojo/utils/GameOptionsUtils;->parseIntDefault(Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x7

    if-le p0, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static disableSplash(Ljava/io/File;)V
    .locals 3

    .line 335
    new-instance v0, Ljava/io/File;

    const-string v1, "config"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 336
    invoke-static {v0}, Lgit/artdeell/mojo/utils/FileUtils;->ensureDirectorySilently(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 337
    new-instance v0, Ljava/io/File;

    const-string v1, "config/splash.properties"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 340
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "enabled=true"

    if-eqz p0, :cond_0

    .line 341
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lgit/artdeell/mojo/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    .line 343
    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 344
    const-string v2, "enabled=false"

    .line 345
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 344
    invoke-static {v0, p0}, Lgit/artdeell/mojo/Tools;->write(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 348
    sget-object v0, Lgit/artdeell/mojo/Tools;->APP_NAME:Ljava/lang/String;

    const-string v1, "Could not disable Forge 1.12.2 and below splash screen!"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void

    .line 351
    :cond_2
    sget-object p0, Lgit/artdeell/mojo/Tools;->APP_NAME:Ljava/lang/String;

    const-string v0, "Failed to create the configuration directory"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static getMoJsonClientArgs(Lgit/artdeell/mojo/authenticator/accounts/Account;Lgit/artdeell/mojo/JVersionList$Version;Ljava/io/File;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgit/artdeell/mojo/authenticator/accounts/Account;",
            "Lgit/artdeell/mojo/JVersionList$Version;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    .line 423
    iget-object v1, p1, Lgit/artdeell/mojo/JVersionList$Version;->id:Ljava/lang/String;

    .line 424
    iget-object v2, p1, Lgit/artdeell/mojo/JVersionList$Version;->inheritsFrom:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 425
    iget-object v1, p1, Lgit/artdeell/mojo/JVersionList$Version;->inheritsFrom:Ljava/lang/String;

    .line 428
    :cond_0
    const-string v2, "mojang"

    .line 430
    :try_start_0
    invoke-static {p1}, Lgit/artdeell/mojo/utils/DateUtils;->getOriginalReleaseDate(Lgit/artdeell/mojo/JVersionList$Version;)Ljava/util/Date;

    move-result-object v3

    if-eqz v3, :cond_1

    const/16 v4, 0x9

    const/16 v5, 0x1a

    const/16 v6, 0x7e6

    .line 434
    invoke-static {v3, v6, v4, v5}, Lgit/artdeell/mojo/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result v3

    if-nez v3, :cond_1

    .line 435
    const-string v2, "msa"
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 438
    const-string v4, "CheckForProfileKey"

    const-string v5, "Failed to determine profile creation date, using \"mojang\""

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    :cond_1
    :goto_0
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 443
    const-string v4, "auth_session"

    iget-object v5, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->accessToken:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    const-string v4, "auth_access_token"

    iget-object v5, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->accessToken:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    const-string v4, "auth_player_name"

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    iget-object v0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->profileId:Ljava/lang/String;

    const-string v4, "-"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "auth_uuid"

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    const-string v0, "auth_xuid"

    iget-object p0, p0, Lgit/artdeell/mojo/authenticator/accounts/Account;->xuid:Ljava/lang/String;

    invoke-interface {v3, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    const-string p0, "assets_root"

    sget-object v0, Lgit/artdeell/mojo/Tools;->ASSETS_PATH:Ljava/lang/String;

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    const-string p0, "assets_index_name"

    iget-object v0, p1, Lgit/artdeell/mojo/JVersionList$Version;->assets:Ljava/lang/String;

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lgit/artdeell/mojo/Tools;->ASSETS_PATH:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "virtual"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Lgit/artdeell/mojo/JVersionList$Version;->assets:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "game_assets"

    invoke-interface {v3, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    const-string p0, "game_directory"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v3, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    const-string/jumbo p0, "user_properties"

    const-string/jumbo p2, "{}"

    invoke-interface {v3, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    const-string/jumbo p0, "user_type"

    invoke-interface {v3, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    const-string/jumbo p0, "version_name"

    invoke-interface {v3, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    const-string/jumbo p0, "version_type"

    iget-object p2, p1, Lgit/artdeell/mojo/JVersionList$Version;->type:Ljava/lang/String;

    invoke-interface {v3, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 458
    iget-object p2, p1, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    iget-object p2, p2, Lgit/artdeell/mojo/JVersionList$Arguments;->game:[Ljava/lang/Object;

    if-eqz p2, :cond_3

    .line 460
    iget-object p2, p1, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    iget-object p2, p2, Lgit/artdeell/mojo/JVersionList$Arguments;->game:[Ljava/lang/Object;

    array-length v0, p2

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_3

    aget-object v2, p2, v1

    .line 461
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 462
    check-cast v2, Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 466
    :cond_3
    iget-object p2, p1, Lgit/artdeell/mojo/JVersionList$Version;->minecraftArguments:Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 467
    iget-object p1, p1, Lgit/artdeell/mojo/JVersionList$Version;->minecraftArguments:Ljava/lang/String;

    invoke-static {p1}, Lgit/artdeell/mojo/utils/jre/GameRunner;->splitAndFilterEmpty(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 469
    :cond_4
    invoke-static {p0, v3}, Lgit/artdeell/mojo/utils/JSONUtils;->insertJSONValueList(Ljava/util/List;Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getMoJsonJvmArgs(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 398
    invoke-static {p0, v0}, Lgit/artdeell/mojo/Tools;->getVersionInfo(Ljava/lang/String;Z)Lgit/artdeell/mojo/JVersionList$Version;

    move-result-object p0

    .line 400
    iget-object v0, p0, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    iget-object v0, v0, Lgit/artdeell/mojo/JVersionList$Arguments;->jvm:[Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_1

    .line 404
    :cond_0
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 405
    const-string v1, "classpath_separator"

    const-string v2, ":"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    const-string v1, "library_directory"

    sget-object v2, Lgit/artdeell/mojo/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    const-string/jumbo v1, "version_name"

    iget-object v2, p0, Lgit/artdeell/mojo/JVersionList$Version;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    const-string v1, "natives_directory"

    sget-object v2, Lgit/artdeell/mojo/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 411
    iget-object v2, p0, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    if-eqz v2, :cond_2

    .line 412
    iget-object p0, p0, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    iget-object p0, p0, Lgit/artdeell/mojo/JVersionList$Arguments;->jvm:[Ljava/lang/Object;

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 413
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_1

    .line 414
    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 418
    :cond_2
    invoke-static {v1, v0}, Lgit/artdeell/mojo/utils/JSONUtils;->insertJSONValueList(Ljava/util/List;Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 401
    :cond_3
    :goto_1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method private static hasAngelica(Ljava/io/File;)Z
    .locals 5

    .line 72
    new-instance v0, Ljava/io/File;

    const-string v1, "mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    new-instance p0, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda3;

    invoke-direct {p0}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, p0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 75
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 76
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 77
    const-string v4, "angelica"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static hasSodium(Ljava/io/File;)Z
    .locals 5

    .line 54
    new-instance v0, Ljava/io/File;

    const-string v1, "mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    new-instance p0, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, p0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 57
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 58
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 59
    const-string v4, "sodium"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "embeddium"

    .line 60
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "rubidium"

    .line 61
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method

.method private static isCompatContext(Lgit/artdeell/mojo/JVersionList$Version;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    invoke-static {p0}, Lgit/artdeell/mojo/utils/DateUtils;->getOriginalReleaseDate(Lgit/artdeell/mojo/JVersionList$Version;)Ljava/util/Date;

    move-result-object p0

    const/4 v0, 0x3

    const/16 v1, 0x9

    const/16 v2, 0x7e5

    invoke-static {p0, v2, v0, v1}, Lgit/artdeell/mojo/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result p0

    return p0
.end method

.method private static isGl4esCompatible(Lgit/artdeell/mojo/JVersionList$Version;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    invoke-static {p0}, Lgit/artdeell/mojo/utils/DateUtils;->getOriginalReleaseDate(Lgit/artdeell/mojo/JVersionList$Version;)Ljava/util/Date;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x7

    const/16 v2, 0x7e9

    invoke-static {p0, v2, v0, v1}, Lgit/artdeell/mojo/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasAngelica$1(Ljava/io/File;)Z
    .locals 1

    .line 73
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$hasSodium$0(Ljava/io/File;)Z
    .locals 1

    .line 55
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$launchGame$4(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchGame$5(Landroidx/appcompat/app/AppCompatActivity;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 176
    sget-object p1, Lgit/artdeell/mojo/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "showMemoryWarning"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const p1, 0x7f10018c

    .line 177
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$launchGame$6(Landroidx/appcompat/app/AppCompatActivity;IIZLgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 2

    .line 170
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget p4, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p4, v0, p2

    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda0;-><init>()V

    const p4, 0x104000a

    .line 171
    invoke-virtual {p1, p4, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    if-nez p3, :cond_0

    .line 175
    new-instance p1, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda2;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    const p0, 0x7f100193

    invoke-virtual {p5, p0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    :cond_0
    return-void
.end method

.method static synthetic lambda$launchGame$7(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 3

    .line 312
    sget v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const v0, 0x7f100023

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$launchGame$8(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchGame$9(Lgit/artdeell/mojo/utils/jre/VMLoadException;Landroidx/appcompat/app/AppCompatActivity;Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 0

    .line 323
    invoke-virtual {p0, p1}, Lgit/artdeell/mojo/utils/jre/VMLoadException;->toString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda9;

    invoke-direct {p1}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda9;-><init>()V

    const p2, 0x104000a

    invoke-virtual {p0, p2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method static synthetic lambda$performAuthPing$10(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 361
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const p1, 0x7f100226

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$showDialog$2(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$showDialog$3(Landroidx/appcompat/app/AppCompatActivity;ILgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 0

    .line 128
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const/4 p1, 0x0

    .line 129
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda5;-><init>()V

    const p2, 0x104000a

    .line 130
    invoke-virtual {p0, p2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method public static launchGame(Landroidx/appcompat/app/AppCompatActivity;Lgit/artdeell/mojo/authenticator/accounts/Account;Lgit/artdeell/mojo/instances/Instance;Ljava/lang/String;[Ljava/io/File;Lgit/artdeell/mojo/game/renderer/GameRenderer;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v4, p0

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    .line 153
    invoke-static/range {p0 .. p1}, Lgit/artdeell/mojo/utils/jre/GameRunner;->performAuthPing(Landroid/content/Context;Lgit/artdeell/mojo/authenticator/accounts/Account;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Lgit/artdeell/mojo/authenticator/accounts/Account;->toLocal()Lgit/artdeell/mojo/authenticator/accounts/Account;

    move-result-object v0

    move-object v8, v0

    goto :goto_0

    :cond_0
    move-object/from16 v8, p1

    .line 155
    :goto_0
    invoke-static {v4}, Lgit/artdeell/mojo/Tools;->getFreeDeviceMemory(Landroid/content/Context;)I

    move-result v0

    .line 157
    invoke-static {}, Lgit/artdeell/mojo/Architecture;->is32BitsDevice()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    invoke-static {}, Lgit/artdeell/mojo/Tools;->getMaxContinuousAddressSpaceSize()I

    move-result v1

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    .line 158
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Free RAM: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " Addressable: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "MemStat"

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-le v0, v1, :cond_2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_3

    const v0, 0x7f10001b

    move v0, v1

    const v1, 0x7f10001b

    goto :goto_3

    :cond_3
    const v1, 0x7f100138

    .line 167
    :goto_3
    sget v3, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    if-le v3, v0, :cond_5

    if-nez v2, :cond_4

    sget-boolean v3, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_SHOW_MEMORY_WARNING_DIALOG:Z

    if-eqz v3, :cond_5

    .line 169
    :cond_4
    new-instance v3, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda6;

    invoke-direct {v3, v4, v1, v0, v2}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda6;-><init>(Landroidx/appcompat/app/AppCompatActivity;IIZ)V

    .line 183
    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-static {v0, v4, v3}, Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_9

    .line 189
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lgit/artdeell/mojo/instances/Instance;->getGameDirectory()Ljava/io/File;

    move-result-object v11

    .line 190
    invoke-static {v6}, Lgit/artdeell/mojo/Tools;->getVersionInfo(Ljava/lang/String;)Lgit/artdeell/mojo/JVersionList$Version;

    move-result-object v12

    const/4 v13, 0x0

    .line 192
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->libraries:[Lgit/artdeell/mojo/value/DependentLibrary;

    .line 193
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->downloads:Ljava/util/Map;

    .line 195
    invoke-virtual/range {p5 .. p5}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getCurrentRenderer()Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v14

    .line 197
    iget-boolean v0, v12, Lgit/artdeell/mojo/JVersionList$Version;->disableRendererChecks:Z

    if-nez v0, :cond_a

    .line 199
    invoke-static {v12}, Lgit/artdeell/mojo/utils/jre/GameRunner;->isCompatContext(Lgit/artdeell/mojo/JVersionList$Version;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v11}, Lgit/artdeell/mojo/utils/jre/GameRunner;->hasAngelica(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_6

    instance-of v0, v14, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$LTWRenderSpec;

    if-eqz v0, :cond_6

    .line 200
    const-string v0, "opengles2"

    invoke-static {v0}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v0, 0x1

    move-object/from16 v3, p2

    move-object/from16 v2, p5

    invoke-static/range {v0 .. v5}, Lgit/artdeell/mojo/utils/jre/GameRunner;->switchRendererIfSupported(ZLgit/artdeell/mojo/game/renderer/RenderSpec;Lgit/artdeell/mojo/game/renderer/GameRenderer;Lgit/artdeell/mojo/instances/Instance;Landroidx/appcompat/app/AppCompatActivity;I)V

    .line 203
    :cond_6
    instance-of v15, v14, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$GL4ESRenderSpec;

    .line 204
    const-string v0, "opengles3_ltw"

    invoke-static {v0}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->getKnownRenderer(Ljava/lang/String;)Lgit/artdeell/mojo/game/renderer/RenderSpec;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 205
    invoke-interface {v1, v4}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->compatibleDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    .line 207
    :goto_4
    invoke-static {v12}, Lgit/artdeell/mojo/utils/jre/GameRunner;->isCompatContext(Lgit/artdeell/mojo/JVersionList$Version;)Z

    move-result v2

    if-nez v2, :cond_8

    if-eqz v15, :cond_8

    invoke-static {v11}, Lgit/artdeell/mojo/utils/jre/GameRunner;->hasSodium(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_8

    const v5, 0x7f10003b

    move-object/from16 v3, p2

    move-object/from16 v2, p5

    .line 208
    invoke-static/range {v0 .. v5}, Lgit/artdeell/mojo/utils/jre/GameRunner;->switchRendererIfSupported(ZLgit/artdeell/mojo/game/renderer/RenderSpec;Lgit/artdeell/mojo/game/renderer/GameRenderer;Lgit/artdeell/mojo/instances/Instance;Landroidx/appcompat/app/AppCompatActivity;I)V

    .line 212
    :cond_8
    invoke-static {v12}, Lgit/artdeell/mojo/utils/jre/GameRunner;->isGl4esCompatible(Lgit/artdeell/mojo/JVersionList$Version;)Z

    move-result v2

    if-nez v2, :cond_9

    if-eqz v15, :cond_9

    const v5, 0x7f10003c

    move-object/from16 v4, p0

    move-object/from16 v3, p2

    move-object/from16 v2, p5

    .line 213
    invoke-static/range {v0 .. v5}, Lgit/artdeell/mojo/utils/jre/GameRunner;->switchRendererIfSupported(ZLgit/artdeell/mojo/game/renderer/RenderSpec;Lgit/artdeell/mojo/game/renderer/GameRenderer;Lgit/artdeell/mojo/instances/Instance;Landroidx/appcompat/app/AppCompatActivity;I)V

    goto :goto_5

    :cond_9
    move-object/from16 v4, p0

    .line 217
    :cond_a
    :goto_5
    instance-of v1, v14, Lgit/artdeell/mojo/game/renderer/impl/GLESRenderSpec$LTWRenderSpec;

    if-eqz v1, :cond_c

    .line 219
    invoke-static {v12, v11}, Lgit/artdeell/mojo/utils/jre/GameRunner;->checkRenderDistance(Lgit/artdeell/mojo/JVersionList$Version;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_c

    const v0, 0x7f1000f8

    .line 220
    invoke-static {v4, v0}, Lgit/artdeell/mojo/utils/jre/GameRunner;->showDialog(Landroidx/appcompat/app/AppCompatActivity;I)Z

    move-result v0

    if-eqz v0, :cond_b

    goto/16 :goto_9

    .line 223
    :cond_b
    :try_start_0
    const-string v0, "renderDistance"

    const-string v2, "7"

    invoke-static {v0, v2}, Lgit/artdeell/mojo/utils/MCOptionUtils;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-static {}, Lgit/artdeell/mojo/utils/MCOptionUtils;->save()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    .line 226
    const-string v2, "Tools"

    const-string v3, "Failed to fix render distance setting"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 230
    :cond_c
    :goto_6
    invoke-static {v1}, Lgit/artdeell/mojo/utils/GameOptionsUtils;->fixOptions(Z)V

    if-eqz v1, :cond_d

    .line 232
    invoke-static {}, Lgit/artdeell/mojo/utils/GpuUtils;->getGlInfo()Lgit/artdeell/mojo/utils/GpuUtils$GLInfo;

    move-result-object v0

    iget-boolean v0, v0, Lgit/artdeell/mojo/utils/GpuUtils$GLInfo;->forcedMsaa:Z

    if-eqz v0, :cond_d

    const v0, 0x7f1000f7

    .line 233
    invoke-static {v4, v0}, Lgit/artdeell/mojo/utils/jre/GameRunner;->showDialog(Landroidx/appcompat/app/AppCompatActivity;I)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_9

    .line 237
    :cond_d
    iget-object v0, v12, Lgit/artdeell/mojo/JVersionList$Version;->javaVersion:Lgit/artdeell/mojo/JVersionList$JavaVersionInfo;

    if-eqz v0, :cond_e

    iget-object v0, v12, Lgit/artdeell/mojo/JVersionList$Version;->javaVersion:Lgit/artdeell/mojo/JVersionList$JavaVersionInfo;

    iget v0, v0, Lgit/artdeell/mojo/JVersionList$JavaVersionInfo;->majorVersion:I

    goto :goto_7

    :cond_e
    const/16 v0, 0x8

    :goto_7
    move-object/from16 v3, p2

    .line 239
    invoke-static {v3, v0}, Lgit/artdeell/mojo/utils/jre/GameRunner;->pickRuntime(Lgit/artdeell/mojo/instances/Instance;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgit/artdeell/mojo/multirt/MultiRTUtils;->forceReread(Ljava/lang/String;)Lgit/artdeell/mojo/multirt/Runtime;

    move-result-object v0

    .line 242
    invoke-static {v11}, Lgit/artdeell/mojo/utils/jre/GameRunner;->disableSplash(Ljava/io/File;)V

    .line 243
    invoke-static {v8, v12, v11}, Lgit/artdeell/mojo/utils/jre/GameRunner;->getMoJsonClientArgs(Lgit/artdeell/mojo/authenticator/accounts/Account;Lgit/artdeell/mojo/JVersionList$Version;Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 246
    invoke-static {v12}, Lgit/artdeell/mojo/utils/OldVersionsUtils;->selectOpenGlVersion(Lgit/artdeell/mojo/JVersionList$Version;)V

    .line 248
    new-instance v2, Ljava/util/ArrayList;

    array-length v5, v7

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    .line 249
    :goto_8
    array-length v9, v7

    const-string v11, "GameRunner"

    if-ge v5, v9, :cond_10

    .line 250
    aget-object v9, v7, v5

    .line 251
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    .line 252
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_f

    .line 253
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v15, "Skipped classpath entry "

    invoke-direct {v9, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " because it is missing"

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v11, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    :cond_f
    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    aput-object v13, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 259
    :cond_10
    invoke-virtual {v2}, Ljava/util/ArrayList;->trimToSize()V

    .line 261
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 263
    iget-object v7, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    if-eqz v7, :cond_12

    iget-object v7, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    iget-object v7, v7, Lgit/artdeell/mojo/JVersionList$LoggingConfig;->client:Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;

    if-eqz v7, :cond_12

    iget-object v7, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    iget-object v7, v7, Lgit/artdeell/mojo/JVersionList$LoggingConfig;->client:Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v7, v7, Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;->file:Lgit/artdeell/mojo/JVersionList$FileProperties;

    if-eqz v7, :cond_12

    .line 264
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lgit/artdeell/mojo/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/security/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$LoggingConfig;->client:Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;->file:Lgit/artdeell/mojo/JVersionList$FileProperties;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$FileProperties;->id:Ljava/lang/String;

    const-string v14, "client"

    const-string v15, "log4j-rce-patch"

    invoke-virtual {v9, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 265
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_11

    .line 266
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lgit/artdeell/mojo/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$LoggingConfig;->client:Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$LoggingConfig$LoggingClientConfig;->file:Lgit/artdeell/mojo/JVersionList$FileProperties;

    iget-object v9, v9, Lgit/artdeell/mojo/JVersionList$FileProperties;->id:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 268
    :cond_11
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "-Dlog4j.configurationFile="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    :cond_12
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->logging:Lgit/artdeell/mojo/JVersionList$LoggingConfig;

    .line 273
    new-instance v7, Ljava/io/File;

    sget-object v9, Lgit/artdeell/mojo/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "natives/"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v7, v9, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 274
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_13

    .line 275
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 276
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "-Djava.library.path="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v14, Lgit/artdeell/mojo/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 277
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "-Djna.boot.library.path="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "-Dorg.lwjgl.librarypath="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    :cond_13
    new-instance v7, Ljava/io/File;

    sget-object v9, Lgit/artdeell/mojo/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "lwjgl_native/"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v7, v9, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 283
    invoke-static {v7}, Lgit/artdeell/mojo/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V

    .line 284
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "-Dorg.lwjgl.system.SharedLibraryExtractPath="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    invoke-static {v5, v8}, Lgit/artdeell/mojo/utils/jre/GameRunner;->addAuthlibInjectorArgs(Ljava/util/List;Lgit/artdeell/mojo/authenticator/accounts/Account;)V

    .line 287
    invoke-static {v5}, Lgit/artdeell/mojo/utils/jre/GameRunner;->addNoBlocklistArgs(Ljava/util/List;)V

    .line 289
    invoke-static {v6}, Lgit/artdeell/mojo/utils/jre/GameRunner;->getMoJsonJvmArgs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-static {v5, v6}, Lgit/artdeell/mojo/utils/jre/GameRunner;->mergeMoJsonArgs(Ljava/util/List;Ljava/util/List;)V

    .line 291
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->arguments:Lgit/artdeell/mojo/JVersionList$Arguments;

    .line 292
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->minecraftArguments:Ljava/lang/String;

    .line 293
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->assets:Ljava/lang/String;

    .line 294
    iput-object v13, v12, Lgit/artdeell/mojo/JVersionList$Version;->assetIndex:Lgit/artdeell/mojo/JVersionList$AssetIndex;

    .line 296
    invoke-virtual {v3}, Lgit/artdeell/mojo/instances/Instance;->getLaunchArgs()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lgit/artdeell/mojo/utils/JREUtils;->parseJavaArguments(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 298
    iget-object v6, v12, Lgit/artdeell/mojo/JVersionList$Version;->environment:Ljava/util/HashMap;

    move-object/from16 v7, p5

    .line 301
    invoke-virtual {v7, v4}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->setupEnvironment(Landroid/content/Context;)V

    .line 302
    invoke-static {v4, v6}, Lgit/artdeell/mojo/utils/JREUtils;->setGameEnvironment(Landroid/content/Context;Ljava/util/Map;)V

    .line 303
    invoke-virtual {v3}, Lgit/artdeell/mojo/instances/Instance;->getGameDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lgit/artdeell/mojo/utils/JREUtils;->chdir(Ljava/lang/String;)I

    .line 305
    invoke-virtual {v7}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->maybeSetupRenderer()Z

    move-result v3

    if-nez v3, :cond_15

    const v3, 0x7f1000d9

    .line 306
    invoke-static {v4, v3}, Lgit/artdeell/mojo/utils/jre/GameRunner;->showDialog(Landroidx/appcompat/app/AppCompatActivity;I)Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_9

    .line 307
    :cond_14
    invoke-static {v10}, Ljava/lang/System;->exit(I)V

    .line 309
    :cond_15
    const-string v3, "-Dorg.lwjgl.opengl.libname=libGLMojo.so"

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 310
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "-Dorg.lwjgl.freetype.libname="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lgit/artdeell/mojo/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/libfreetype.so"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    new-instance v3, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda7;

    invoke-direct {v3, v4}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda7;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    invoke-virtual {v4, v3}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 314
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Running with "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-object v3, v12, Lgit/artdeell/mojo/JVersionList$Version;->mainClass:Ljava/lang/String;

    .line 319
    :try_start_1
    invoke-static {v4}, Lgit/artdeell/mojo/utils/jre/JavaRunner;->nativeSetupExit(Landroid/content/Context;)V

    .line 320
    invoke-static {v0, v5, v2, v3, v1}, Lgit/artdeell/mojo/utils/jre/JavaRunner;->startJvm(Lgit/artdeell/mojo/multirt/Runtime;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V
    :try_end_1
    .catch Lgit/artdeell/mojo/utils/jre/VMLoadException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    .line 322
    new-instance v1, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda8;

    invoke-direct {v1, v0, v4}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda8;-><init>(Lgit/artdeell/mojo/utils/jre/VMLoadException;Landroidx/appcompat/app/AppCompatActivity;)V

    .line 325
    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-static {v0, v4, v1}, Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    move-result v0

    if-eqz v0, :cond_16

    :goto_9
    return-void

    .line 330
    :cond_16
    :goto_a
    invoke-static {v4}, Lgit/artdeell/mojo/Tools;->restartLauncherActivity(Landroid/content/Context;)V

    .line 331
    invoke-static {}, Lgit/artdeell/mojo/Tools;->fullyExit()V

    return-void
.end method

.method private static mergeMoJsonArgs(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 391
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 392
    invoke-static {v0}, Lgit/artdeell/mojo/utils/jre/GameRunner;->shouldSkipArg(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 393
    :cond_0
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static performAuthPing(Landroid/content/Context;Lgit/artdeell/mojo/authenticator/accounts/Account;)Z
    .locals 2

    .line 356
    iget-object p1, p1, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    iget-object p1, p1, Lgit/artdeell/mojo/authenticator/AuthType;->injectorUrl:Ljava/lang/String;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 358
    :cond_0
    const-string v1, "Pinging authentication service..."

    invoke-static {v1}, Lgit/artdeell/mojo/Logger;->appendToLog(Ljava/lang/String;)V

    .line 359
    invoke-static {p1}, Lgit/artdeell/mojo/utils/DownloadUtils;->pingInjectorUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 360
    :cond_1
    const-string v0, "Authentication service did not respond, disabling"

    invoke-static {v0}, Lgit/artdeell/mojo/Logger;->appendToLog(Ljava/lang/String;)V

    .line 361
    new-instance v0, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lgit/artdeell/mojo/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static pickRuntime(Lgit/artdeell/mojo/instances/Instance;I)Ljava/lang/String;
    .locals 4

    .line 483
    invoke-static {p0}, Lgit/artdeell/mojo/Tools;->getSelectedRuntime(Lgit/artdeell/mojo/instances/Instance;)Ljava/lang/String;

    move-result-object v0

    .line 484
    iget-object v1, p0, Lgit/artdeell/mojo/instances/Instance;->selectedRuntime:Ljava/lang/String;

    .line 485
    invoke-static {v0}, Lgit/artdeell/mojo/multirt/MultiRTUtils;->read(Ljava/lang/String;)Lgit/artdeell/mojo/multirt/Runtime;

    move-result-object v2

    if-eqz v0, :cond_1

    .line 486
    iget v3, v2, Lgit/artdeell/mojo/multirt/Runtime;->javaVersion:I

    if-eqz v3, :cond_1

    iget v2, v2, Lgit/artdeell/mojo/multirt/Runtime;->javaVersion:I

    if-ge v2, p1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 487
    :cond_1
    :goto_0
    invoke-static {p1}, Lgit/artdeell/mojo/multirt/MultiRTUtils;->getNearestJreName(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_2

    .line 490
    iput-object p1, p0, Lgit/artdeell/mojo/instances/Instance;->selectedRuntime:Ljava/lang/String;

    .line 491
    invoke-virtual {p0}, Lgit/artdeell/mojo/instances/Instance;->maybeWrite()V

    :cond_2
    return-object p1

    .line 488
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed to autopick runtime!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static shouldSkipArg(Ljava/lang/String;)Z
    .locals 4

    .line 378
    const-string v0, "-Dorg.lwjgl.system.SharedLibraryExtractPath="

    const-string v1, "-Dio.netty.native.workdir="

    const-string v2, "-Djava.library.path="

    const-string v3, "-Djna.tmpdir="

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    .line 384
    aget-object v3, v0, v2

    .line 385
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static showDialog(Landroidx/appcompat/app/AppCompatActivity;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 127
    new-instance v0, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lgit/artdeell/mojo/utils/jre/GameRunner$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    .line 131
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    invoke-static {p1, p0, v0}, Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lgit/artdeell/mojo/utils/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    move-result p0

    return p0
.end method

.method private static splitAndFilterEmpty(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 473
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 474
    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 475
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 476
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static switchRendererIfSupported(ZLgit/artdeell/mojo/game/renderer/RenderSpec;Lgit/artdeell/mojo/game/renderer/GameRenderer;Lgit/artdeell/mojo/instances/Instance;Landroidx/appcompat/app/AppCompatActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 142
    invoke-interface {p1}, Lgit/artdeell/mojo/game/renderer/RenderSpec;->tag()Ljava/lang/String;

    move-result-object p0

    .line 144
    invoke-virtual {p2, p1}, Lgit/artdeell/mojo/game/renderer/GameRenderer;->setCurrentRenderer(Lgit/artdeell/mojo/game/renderer/RenderSpec;)V

    return-void

    .line 146
    :cond_0
    invoke-static {p4, p5}, Lgit/artdeell/mojo/utils/jre/GameRunner;->showDialog(Landroidx/appcompat/app/AppCompatActivity;I)Z

    const/4 p0, 0x0

    .line 147
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
