.class final Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InstanceEntry"
.end annotation


# instance fields
.field gameDir:Ljava/io/File;

.field name:Ljava/lang/String;

.field versionId:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$1;)V
    .locals 0

    .prologue
    .line 54
    invoke-direct {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$InstanceEntry;->name:Ljava/lang/String;

    return-object v0
.end method
