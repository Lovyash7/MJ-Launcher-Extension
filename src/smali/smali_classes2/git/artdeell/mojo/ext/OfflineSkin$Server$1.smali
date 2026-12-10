.class Lgit/artdeell/mojo/ext/OfflineSkin$Server$1;
.super Ljava/lang/Object;
.source "OfflineSkin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkin$Server;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/OfflineSkin$Server;)V
    .locals 0

    .prologue
    .line 143
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$1;->this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 144
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$1;->this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/OfflineSkin$Server;->access$000(Lgit/artdeell/mojo/ext/OfflineSkin$Server;)V

    return-void
.end method
