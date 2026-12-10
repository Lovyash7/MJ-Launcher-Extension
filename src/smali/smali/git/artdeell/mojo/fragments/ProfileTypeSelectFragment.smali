.class public Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileTypeSelectFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ProfileTypeSelectFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0036

    .line 20
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;Landroid/view/View;)V
    .locals 4

    .line 28
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/instances/Instances;->createDefaultInstance()Lgit/artdeell/mojo/instances/Instance;

    move-result-object p2

    .line 29
    invoke-static {p2}, Lgit/artdeell/mojo/instances/Instances;->setSelectedInstance(Lgit/artdeell/mojo/instances/DisplayInstance;)V

    .line 30
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class v0, Lgit/artdeell/mojo/fragments/InstanceEditorFragment;

    const-string v1, "InstanceEditorFragment"

    new-instance v2, Landroid/os/Bundle;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/os/Bundle;-><init>(I)V

    invoke-static {p2, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 33
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lgit/artdeell/mojo/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 40
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/OptiFineInstallFragment;

    const-string v1, "OptiFineInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 43
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/FabricInstallFragment;

    const-string v1, "FabricInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$3$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 45
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/ForgeInstallFragment;

    const-string v1, "ForgeInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$4$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry;->open(Landroid/app/Activity;I)V

    return-void
.end method

.method synthetic lambda$onViewCreated$5$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 49
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/QuiltInstallFragment;

    const-string v1, "QuiltInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$6$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 51
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/BTAInstallFragment;

    const-string v1, "BTAInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$7$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 53
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/NeoforgeInstallFragment;

    const-string v1, "NeoforgeInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$8$git-artdeell-mojo-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 55
    invoke-virtual {p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lgit/artdeell/mojo/fragments/LegacyFabricInstallFragment;

    const-string v1, "LegacyFabricInstallFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 25
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a023a

    .line 26
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda0;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0199

    .line 40
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda1;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0180

    .line 42
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda2;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0181

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda3;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0183

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda4;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0185

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda5;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a017f

    .line 50
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda6;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0184

    .line 52
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda7;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0182

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda8;-><init>(Lgit/artdeell/mojo/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
