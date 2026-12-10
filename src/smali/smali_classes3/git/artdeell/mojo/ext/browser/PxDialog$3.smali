.class Lgit/artdeell/mojo/ext/browser/PxDialog$3;
.super Ljava/lang/Object;
.source "PxDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/PxDialog;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$onPos:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 181
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$3;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$3;->val$onPos:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 184
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 185
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$3;->val$onPos:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxDialog$3;->val$onPos:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 188
    :cond_0
    return-void
.end method
