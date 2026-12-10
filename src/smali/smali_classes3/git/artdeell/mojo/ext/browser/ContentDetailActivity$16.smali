.class Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;
.super Ljava/lang/Object;
.source "ContentDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->showVersions(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$Group;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

.field final synthetic val$chipViews:Ljava/util/List;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$ids:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 909
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$chipViews:Ljava/util/List;

    iput-object p4, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$ids:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 912
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$2902(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 913
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    iget-object v1, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$chipViews:Ljava/util/List;

    iget-object v2, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->val$ids:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3000(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;Ljava/util/List;[Ljava/lang/String;)V

    .line 914
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity$16;->this$0:Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;

    invoke-static {v0}, Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;->access$3100(Lgit/artdeell/mojo/ext/browser/ContentDetailActivity;)V

    .line 915
    return-void
.end method
