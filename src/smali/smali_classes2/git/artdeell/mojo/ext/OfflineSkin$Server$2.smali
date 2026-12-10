.class Lgit/artdeell/mojo/ext/OfflineSkin$Server$2;
.super Ljava/lang/Object;
.source "OfflineSkin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkin$Server;->acceptLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;

.field final synthetic val$s:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/OfflineSkin$Server;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 177
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$2;->val$s:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 178
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkin$Server;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkin$Server$2;->val$s:Ljava/net/Socket;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/OfflineSkin$Server;->access$100(Lgit/artdeell/mojo/ext/OfflineSkin$Server;Ljava/net/Socket;)V

    return-void
.end method
