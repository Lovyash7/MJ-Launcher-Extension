.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;
.super Ljava/lang/Object;
.source "OfflineSkinPreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;)V
    .locals 0

    .prologue
    .line 144
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;->this$1:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 146
    iget-object v2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;->this$1:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v2, v2, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;->this$1:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    if-ne p2, v0, :cond_0

    :goto_0
    invoke-static {v2, v3, v0}, Lgit/artdeell/mojo/ext/OfflineSkin;->setSlim(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 147
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 148
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2$1;->this$1:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$2;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$fill:[Ljava/lang/Runnable;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 149
    return-void

    :cond_0
    move v0, v1

    .line 146
    goto :goto_0
.end method
