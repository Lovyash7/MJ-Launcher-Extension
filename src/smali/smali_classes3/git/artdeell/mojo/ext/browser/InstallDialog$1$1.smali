.class Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;
.super Ljava/lang/Object;
.source "InstallDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

.field final synthetic val$deps:Ljava/util/List;

.field final synthetic val$insts:Ljava/util/List;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/InstallDialog$1;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 89
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->val$insts:Ljava/util/List;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->val$deps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    .line 93
    :try_start_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$wait:Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxDialog$Progress;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    :goto_0
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->access$100(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$hit:Lorg/json/JSONObject;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget v2, v2, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$tIdx:I

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$version:Lorg/json/JSONObject;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$mc:Ljava/lang/String;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v5, v5, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$loader:Ljava/lang/String;

    iget-object v6, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->this$0:Lgit/artdeell/mojo/ext/browser/InstallDialog$1;

    iget-object v6, v6, Lgit/artdeell/mojo/ext/browser/InstallDialog$1;->val$preInst:Ljava/lang/String;

    iget-object v7, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->val$insts:Ljava/util/List;

    iget-object v8, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$1$1;->val$deps:Ljava/util/List;

    invoke-static/range {v0 .. v8}, Lgit/artdeell/mojo/ext/browser/InstallDialog;->access$200(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 99
    :cond_0
    return-void

    .line 94
    :catch_0
    move-exception v0

    goto :goto_0
.end method
