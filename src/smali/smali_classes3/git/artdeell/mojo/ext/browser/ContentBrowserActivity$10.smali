.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$10;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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
    .line 392
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$10;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    .line 395
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$10;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$000(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Z)V

    .line 396
    const/4 v0, 0x1

    return v0
.end method
