.class final Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Group"
.end annotation


# instance fields
.field loader:Ljava/lang/String;

.field mc:Ljava/lang/String;

.field order:I

.field final versions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->versions:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$1;)V
    .locals 0

    .prologue
    .line 62
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;-><init>()V

    return-void
.end method
