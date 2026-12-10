.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$7;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->buildGroups()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V
    .locals 0

    .prologue
    .line 463
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$7;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)I
    .locals 2

    .prologue
    .line 466
    iget v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->order:I

    iget v1, p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->order:I

    if-eq v0, v1, :cond_1

    .line 467
    iget v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->order:I

    iget v1, p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->order:I

    if-ge v0, v1, :cond_0

    const/4 v0, -0x1

    .line 475
    :goto_0
    return v0

    .line 467
    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 469
    :cond_1
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    iget-object v1, p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->mc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 470
    if-eqz v0, :cond_2

    .line 471
    neg-int v0, v0

    goto :goto_0

    .line 473
    :cond_2
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    if-nez v0, :cond_3

    const-string v0, ""

    .line 474
    :goto_1
    iget-object v1, p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    if-nez v1, :cond_4

    const-string v1, ""

    .line 475
    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    .line 473
    :cond_3
    iget-object v0, p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    goto :goto_1

    .line 474
    :cond_4
    iget-object v1, p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;->loader:Ljava/lang/String;

    goto :goto_2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 463
    check-cast p1, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    check-cast p2, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;

    invoke-virtual {p0, p1, p2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$7;->compare(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)I

    move-result v0

    return v0
.end method
