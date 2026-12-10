.class Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;
.super Ljava/lang/Object;
.source "InstallHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->setMsg(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

.field final synthetic val$percent:I

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 184
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$s:Ljava/lang/String;

    iput p3, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$percent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 187
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$000(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 196
    :cond_0
    :goto_0
    return-void

    .line 190
    :cond_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$s:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 191
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->setMessage(Ljava/lang/String;)V

    .line 193
    :cond_2
    iget v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$percent:I

    if-ltz v0, :cond_0

    .line 194
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    iget v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$1;->val$percent:I

    invoke-virtual {v0, v1}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->setPercent(I)V

    goto :goto_0
.end method
