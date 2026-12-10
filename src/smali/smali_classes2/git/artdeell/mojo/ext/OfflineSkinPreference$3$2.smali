.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;
.super Ljava/lang/Object;
.source "OfflineSkinPreference.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;)V
    .locals 0

    .prologue
    .line 139
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 141
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v4, "ext_skin_model"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v5, "ext_model_classic"

    new-array v6, v1, [Ljava/lang/Object;

    .line 142
    invoke-static {v4, v5, v6}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v5, "ext_model_slim"

    new-array v6, v1, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    .line 143
    iget-object v4, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v4, v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v5, v5, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    invoke-static {v4, v5}, Lgit/artdeell/mojo/ext/OfflineSkin;->slim(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    :goto_0
    new-instance v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;

    invoke-direct {v4, p0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;-><init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;)V

    .line 142
    invoke-virtual {v2, v3, v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    const-string v3, "ext_cancel"

    new-array v1, v1, [Ljava/lang/Object;

    .line 150
    invoke-static {v2, v3, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 151
    return-void

    :cond_0
    move v0, v1

    .line 143
    goto :goto_0
.end method
