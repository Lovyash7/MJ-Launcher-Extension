.class Lgit/artdeell/mojo/ext/RendererConfigDialog$4;
.super Ljava/lang/Object;
.source "RendererConfigDialog.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgit/artdeell/mojo/ext/RendererConfigDialog;->row(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lgit/artdeell/mojo/ext/ExtRenderers$Def;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cfg:Landroid/content/SharedPreferences;

.field final synthetic val$kCk:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 108
    iput-object p1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;->val$cfg:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;->val$kCk:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .prologue
    .line 110
    iget-object v0, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;->val$cfg:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/ext/RendererConfigDialog$4;->val$kCk:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 111
    return-void
.end method
