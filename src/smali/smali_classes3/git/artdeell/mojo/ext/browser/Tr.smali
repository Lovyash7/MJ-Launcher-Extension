.class public final Lgit/artdeell/mojo/ext/browser/Tr;
.super Ljava/lang/Object;

# Teks Cari Konten: Indonesia = asli, bahasa lain = assets/browser_i18n/en.json
.field private static table:Lorg/json/JSONObject;

.method public static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    :try_start
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v0
    const-string v1, "in"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :same
    const-string v1, "id"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :same

    sget-object v0, Lgit/artdeell/mojo/ext/browser/Tr;->table:Lorg/json/JSONObject;
    if-nez v0, :ready

    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    const-string v1, "browser_i18n/en.json"
    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
    new-instance v1, Ljava/util/Scanner;
    const-string v2, "UTF-8"
    invoke-direct {v1, v0, v2}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    const-string v2, "\\A"
    invoke-virtual {v1, v2}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;
    invoke-virtual {v1}, Ljava/util/Scanner;->next()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1}, Ljava/util/Scanner;->close()V
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sput-object v0, Lgit/artdeell/mojo/ext/browser/Tr;->table:Lorg/json/JSONObject;

    :ready
    invoke-virtual {v0, p0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :same
    return-object v0

    :same
    return-object p0
.end method
