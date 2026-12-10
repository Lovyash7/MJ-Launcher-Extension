.class Lgit/artdeell/mojo/ext/RendererListPreference$1;
.super Ljava/lang/Object;
.source "RendererListPreference.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererListPreference;->onBindViewHolder(Landroidx/preference/PreferenceViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgit/artdeell/mojo/ext/RendererListPreference;


# direct methods
.method constructor <init>(Lgit/artdeell/mojo/ext/RendererListPreference;)V
    .locals 0

    .prologue
    .line 45
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererListPreference$1;->this$0:Lgit/artdeell/mojo/ext/RendererListPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/RendererConfigDialog;->show(Landroid/content/Context;)V

    .line 48
    return-void
.end method
