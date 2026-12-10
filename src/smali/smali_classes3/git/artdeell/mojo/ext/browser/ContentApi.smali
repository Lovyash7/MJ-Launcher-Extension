.class final Lgit/artdeell/mojo/ext/browser/ContentApi;
.super Ljava/lang/Object;
.source "ContentApi.java"


# static fields
.field static final FOLDERS:[Ljava/lang/String;

.field static final IDS:[Ljava/lang/String;

.field static final LABELS:[Ljava/lang/String;

.field static final SRC_CURSEFORGE:Ljava/lang/String; = "curseforge"

.field static final SRC_MODRINTH:Ljava/lang/String; = "modrinth"

.field static final T_MAP:I = 0x4

.field static final T_MOD:I = 0x0

.field static final T_MODPACK:I = 0x1

.field static final T_RP:I = 0x3

.field static final T_SHADER:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 17
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "mod"

    aput-object v1, v0, v2

    const-string v1, "modpack"

    aput-object v1, v0, v3

    const-string v1, "shader"

    aput-object v1, v0, v4

    const-string v1, "resourcepack"

    aput-object v1, v0, v5

    const-string v1, "world"

    aput-object v1, v0, v6

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->IDS:[Ljava/lang/String;

    .line 18
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Mod"

    aput-object v1, v0, v2

    const-string v1, "Modpack"

    aput-object v1, v0, v3

    const-string v1, "Shader"

    aput-object v1, v0, v4

    const-string v1, "Resource Pack"

    aput-object v1, v0, v5

    const-string v1, "Map"

    aput-object v1, v0, v6

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->LABELS:[Ljava/lang/String;

    .line 19
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "mods"

    aput-object v1, v0, v2

    const/4 v1, 0x0

    aput-object v1, v0, v3

    const-string v1, "shaderpacks"

    aput-object v1, v0, v4

    const-string v1, "resourcepacks"

    aput-object v1, v0, v5

    const-string v1, "saves"

    aput-object v1, v0, v6

    sput-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->FOLDERS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static isCf(Lorg/json/JSONObject;)Z
    .locals 2

    .prologue
    .line 25
    const-string v0, "curseforge"

    const-string v1, "source"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static project(ILorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 53
    const-string v0, "project_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/CfClient;->project(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->project(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0
.end method

.method static search(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 39
    const-string v0, "curseforge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    invoke-static/range {p1 .. p6}, Lgit/artdeell/mojo/ext/browser/CfClient;->search(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 49
    :goto_0
    return-object v0

    .line 42
    :cond_0
    sget-object v0, Lgit/artdeell/mojo/ext/browser/ContentApi;->IDS:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/ContentApi;->usesLoader(I)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v3, p4

    :goto_1
    move-object v1, p2

    move-object v2, p3

    move-object v4, p5

    move v5, p6

    invoke-static/range {v0 .. v5}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->search(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 43
    const-string v0, "hits"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 44
    if-eqz v2, :cond_2

    .line 45
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 46
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "source"

    const-string v5, "modrinth"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 42
    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    move-object v0, v1

    .line 49
    goto :goto_0
.end method

.method static typeOnSource(Ljava/lang/String;I)Z
    .locals 1

    .prologue
    .line 30
    const-string v0, "modrinth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static usesLoader(I)Z
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 34
    if-eqz p0, :cond_0

    if-ne p0, v0, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static versions(ILorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 58
    const-string v0, "project_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/ContentApi;->isCf(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0, p0}, Lgit/artdeell/mojo/ext/browser/CfClient;->versions(Ljava/lang/String;I)Lorg/json/JSONArray;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ModrinthClient;->allVersions(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_0
.end method
