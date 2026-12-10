.class Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;
.super Ljava/lang/Object;
.source "ContentBrowserActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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
    .line 355
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .prologue
    .line 358
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$800(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$900(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;Ljava/lang/String;)V

    .line 359
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity$6;->this$0:Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;->access$600(Lgit/artdeell/mojo/ext/browser/ContentBrowserActivity;)V

    .line 360
    return-void
.end method
