.class Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$1;
.super Ljava/lang/Object;
.source "ContentBrowserEntry.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x0
    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    new-instance v0, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$2;
    invoke-direct {v0, p1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry$2;-><init>(Landroid/view/View;)V

    const/16 v1, 0xb4
    invoke-static {v1}, Lgit/artdeell/mojo/ext/SpeedController;->dur(I)I
    move-result v1
    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
