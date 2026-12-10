.class Lgit/artdeell/mojo/ext/browser/PxCheck$1;
.super Ljava/lang/Object;
.source "PxCheck.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/browser/PxCheck;-><init>(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/browser/PxCheck;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/browser/PxCheck;)V
    .locals 0

    .prologue
    .line 21
    iput-object p1, p0, Lgit/artdeell/mojo/ext/browser/PxCheck$1;->this$0:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lgit/artdeell/mojo/ext/browser/PxCheck$1;->this$0:Lgit/artdeell/mojo/ext/browser/PxCheck;

    invoke-virtual {v0}, Lgit/artdeell/mojo/ext/browser/PxCheck;->toggle()V

    .line 25
    return-void
.end method
