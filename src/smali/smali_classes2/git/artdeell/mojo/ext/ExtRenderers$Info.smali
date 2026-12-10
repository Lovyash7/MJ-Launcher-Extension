.class public final Lgit/artdeell/mojo/ext/ExtRenderers$Info;
.super Ljava/lang/Object;
.source "ExtRenderers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/ExtRenderers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Info"
.end annotation


# instance fields
.field public defs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lgit/artdeell/mojo/ext/ExtRenderers$Def;",
            ">;"
        }
    .end annotation
.end field

.field public description:Ljava/lang/String;

.field public displayName:Ljava/lang/String;

.field public eglLib:Ljava/lang/String;

.field public env:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public glLib:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public libDir:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public rendererId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->env:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Info;->defs:Ljava/util/List;

    return-void
.end method
