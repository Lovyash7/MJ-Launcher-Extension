.class Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;
.super Ljava/lang/Object;
.source "InstallHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$sb:Ljava/lang/StringBuilder;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/InstallHelper$2;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 331
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->val$sb:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 335
    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$pd:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 338
    :goto_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->access$000(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->this$0:Lgit/artdeell/mojo/ext/browser/InstallHelper$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->val$title:Ljava/lang/String;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/InstallHelper$2$3;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/PxDialog;->info(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 341
    :cond_0
    return-void

    .line 336
    :catch_0
    move-exception v0

    goto :goto_0
.end method
