.class final Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;
.super Ljava/lang/Object;
.source "InstallDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dep"
.end annotation


# instance fields
.field check:Lgit/artdeell/mojo/ext/browser/PxCheck;

.field desc:Ljava/lang/String;

.field downloads:J

.field icon:Ljava/lang/String;

.field projectId:Ljava/lang/String;

.field source:Ljava/lang/String;

.field title:Ljava/lang/String;

.field typeLabel:Ljava/lang/String;

.field versionId:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->versionId:Ljava/lang/String;

    .line 48
    const-string v0, ""

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->desc:Ljava/lang/String;

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->icon:Ljava/lang/String;

    .line 50
    const-string v0, "Mod"

    iput-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->typeLabel:Ljava/lang/String;

    return-void
.end method
