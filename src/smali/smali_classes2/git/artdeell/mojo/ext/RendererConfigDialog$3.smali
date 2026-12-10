.class Lgit/artdeell/mojo/ext/RendererConfigDialog$3;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererConfigDialog;->row(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sw:Landroidx/appcompat/widget/SwitchCompat;


# direct methods
.method constructor <init>(Landroidx/appcompat/widget/SwitchCompat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 98
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$3;->val$sw:Landroidx/appcompat/widget/SwitchCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$3;->val$sw:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->toggle()V

    return-void
.end method
