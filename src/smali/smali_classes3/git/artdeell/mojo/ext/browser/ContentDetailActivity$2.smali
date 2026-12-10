.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$2;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 231
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 234
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$2;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->onBackPressed()V

    .line 235
    return-void
.end method
