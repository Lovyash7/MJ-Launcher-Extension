.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;
.super Ljava/lang/Object;
.source "OfflineSkinPreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkinPreference;->detail(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$user:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 111
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$user:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 113
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$user:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 114
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$user:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/OfflineSkin;->capeFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 115
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$user:Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lgit/artdeell/mojo/ext/OfflineSkin;->setSlim(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 116
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;->val$ctx:Landroid/content/Context;

    const-string v2, "ext_deleted_all"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 117
    return-void
.end method
