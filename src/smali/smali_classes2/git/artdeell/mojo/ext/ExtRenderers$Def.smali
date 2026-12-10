.class public final Lgit/artdeell/mojo/ext/ExtRenderers$Def;
.super Ljava/lang/Object;
.source "ExtRenderers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/ExtRenderers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Def"
.end annotation


# instance fields
.field public check:Ljava/lang/Boolean;

.field public defaultValue:Ljava/lang/String;

.field public key:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public toggle:Z

.field public type:Ljava/lang/String;

.field public value:Ljava/lang/String;

.field public values:Ljava/util/List;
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
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/ExtRenderers$Def;->values:Ljava/util/List;

    return-void
.end method
