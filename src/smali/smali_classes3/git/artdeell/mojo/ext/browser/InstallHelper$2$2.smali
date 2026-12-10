.class Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;
.super Ljava/lang/Object;
.source "InstallHelper.java"

# interfaces
.implements Lgit/artdeell/mojo/ext/browser/ModrinthClient$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

.field final synthetic val$prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 263
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;->val$prefix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .locals 2

    .prologue
    .line 273
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$cancelled:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public onProgress(JJ)V
    .locals 5

    .prologue
    .line 266
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-lez v0, :cond_0

    .line 267
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$2;->val$prefix:Ljava/lang/String;

    const-wide/16 v2, 0x64

    mul-long/2addr v2, p1

    div-long/2addr v2, p3

    long-to-int v2, v2

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->access$400(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;I)V

    .line 269
    :cond_0
    return-void
.end method
