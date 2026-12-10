.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;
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
    .line 153
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 154
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v0, v0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v1, v1, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$user:Ljava/lang/String;

    const/4 v2, 0x1

    iget-object v3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3$3;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    iget-object v3, v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;->val$fill:[Ljava/lang/Runnable;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-static {v0, v1, v2, v3}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$400(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/Runnable;)V

    return-void
.end method
