.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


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
    .line 217
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    .prologue
    const/high16 v3, 0x41400000    # 12.0f

    .line 220
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v0

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    .line 221
    invoke-static {v1, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    .line 222
    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v2

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    const/high16 v4, 0x41000000    # 8.0f

    .line 223
    invoke-static {v3, v4}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$100(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;F)I

    move-result v3

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v4

    add-int/2addr v3, v4

    .line 220
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 224
    return-object p2
.end method
