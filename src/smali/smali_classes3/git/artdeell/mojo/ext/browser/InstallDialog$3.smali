.class Lgit/artdeell/mojo/ext/browser/InstallDialog$3;
.super Ljava/lang/Object;
.source "InstallDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog;->instRow(Landroid/app/Activity;Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;Lgit/artdeell/mojo/ext/browser/PxCheck;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$check:Lgit/artdeell/mojo/ext/browser/PxCheck;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/PxCheck;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 289
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$3;->val$check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 292
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$3;->val$check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->toggle()V

    .line 293
    return-void
.end method
