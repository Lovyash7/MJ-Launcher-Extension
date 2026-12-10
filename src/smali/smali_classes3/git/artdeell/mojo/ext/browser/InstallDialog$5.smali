.class Lgit/artdeell/mojo/ext/browser/InstallDialog$5;
.super Ljava/lang/Object;
.source "InstallDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/InstallDialog;->build(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$deps:Ljava/util/List;

.field final synthetic val$hit:Lorg/json/JSONObject;

.field final synthetic val$instChecks:Ljava/util/List;

.field final synthetic val$insts:Ljava/util/List;

.field final synthetic val$loader:Ljava/lang/String;

.field final synthetic val$mc:Ljava/lang/String;

.field final synthetic val$modpack:Z

.field final synthetic val$tIdx:I

.field final synthetic val$version:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(ZLandroid/app/Dialog;Landroid/app/Activity;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 365
    iput-boolean p1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$modpack:Z

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$d:Landroid/app/Dialog;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$hit:Lorg/json/JSONObject;

    iput-object p5, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$version:Lorg/json/JSONObject;

    iput-object p6, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$mc:Ljava/lang/String;

    iput-object p7, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$insts:Ljava/util/List;

    iput-object p8, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$instChecks:Ljava/util/List;

    iput-object p9, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$deps:Ljava/util/List;

    iput p10, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$tIdx:I

    iput-object p11, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$loader:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 368
    iget-boolean v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$modpack:Z

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 370
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$hit:Lorg/json/JSONObject;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$version:Lorg/json/JSONObject;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$mc:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->startModpack(Landroid/app/Activity;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 391
    :goto_0
    return-void

    .line 373
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v2

    .line 374
    :goto_1
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$insts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 375
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$instChecks:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 376
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$insts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Inst;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 374
    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 379
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 380
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$act:Landroid/app/Activity;

    const-string v1, "Pilih minimal satu instance tujuan."

    invoke-static/range {v1 .. v1}, Lgit/artdeell/mojo/ext/browser/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 383
    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 384
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$deps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;

    .line 385
    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    if-eqz v2, :cond_4

    iget-object v2, v0, Lgit/artdeell/mojo/ext/browser/InstallDialog$Dep;->check:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-virtual {v2}, Lgit/artdeell/mojo/ext/browser/PxCheck;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 386
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 389
    :cond_5
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 390
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$hit:Lorg/json/JSONObject;

    iget v2, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$tIdx:I

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$version:Lorg/json/JSONObject;

    iget-object v6, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$mc:Ljava/lang/String;

    iget-object v7, p0, Lgit/artdeell/mojo/ext/browser/InstallDialog$5;->val$loader:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lgit/artdeell/mojo/ext/browser/InstallHelper;->run(Landroid/app/Activity;Lorg/json/JSONObject;ILorg/json/JSONObject;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
