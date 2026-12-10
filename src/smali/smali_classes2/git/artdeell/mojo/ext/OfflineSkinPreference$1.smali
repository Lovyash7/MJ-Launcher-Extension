.class Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;
.super Ljava/lang/Object;
.source "OfflineSkinPreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/OfflineSkinPreference;->onClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference;

.field final synthetic val$arr:[Ljava/lang/String;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference;Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 60
    iput-object p1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;->this$0:Lgit/artdeell/mojo/ext/OfflineSkinPreference;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;->val$arr:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 62
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 63
    iget-object v0, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;->val$arr:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 64
    return-void
.end method
