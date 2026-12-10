.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$3;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V
    .locals 0

    .prologue
    .line 234
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 237
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$3;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->finish()V

    .line 238
    return-void
.end method
