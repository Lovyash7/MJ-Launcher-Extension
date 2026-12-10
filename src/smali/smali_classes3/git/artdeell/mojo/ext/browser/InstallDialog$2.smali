.class Lgit/artdeell/mojo/ext/browser/InstallDialog$2;
.super Ljava/lang/Object;
.source "InstallDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog;->depRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 260
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$2;->val$d:Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 263
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$2;->val$d:Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->toggle()V

    .line 264
    return-void
.end method
