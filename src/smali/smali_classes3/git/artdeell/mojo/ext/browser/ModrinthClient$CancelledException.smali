.class final Lgit/artdeell/mojo/ext/browser/ModrinthClient$CancelledException;
.super Ljava/io/IOException;
.source "ModrinthClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgit/artdeell/mojo/ext/browser/ModrinthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CancelledException"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 29
    const-string v0, "cancelled"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 30
    return-void
.end method
