.class public Lgit/artdeell/mojo/LauncherActivity;
.super Lgit/artdeell/mojo/BaseActivity;
.source "LauncherActivity.java"


# static fields
.field public static final SETTING_FRAGMENT_TAG:Ljava/lang/String; = "SETTINGS_FRAGMENT"

.field private static mRequestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mBackPreferenceListener:Lgit/artdeell/mojo/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgit/artdeell/mojo/extra/ExtraListener<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mDoubleLaunchPreventionListener:Lgit/artdeell/mojo/progresskeeper/TaskCountListener;

.field private final mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private mFragmentView:Landroidx/fragment/app/FragmentContainerView;

.field private final mLaunchGameListener:Lgit/artdeell/mojo/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgit/artdeell/mojo/extra/ExtraListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

.field private mProgressServiceKeeper:Lgit/artdeell/mojo/services/ProgressServiceKeeper;

.field private final mSelectAuthMethod:Lgit/artdeell/mojo/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgit/artdeell/mojo/extra/ExtraListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mSettingButtonListener:Landroid/view/View$OnClickListener;

.field private mSettingsButton:Landroid/widget/ImageButton;


# direct methods
.method public static synthetic $r8$lambda$KK6MCoOirg1f587MDdFQ0KBjHEw(Lgit/artdeell/mojo/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lgit/artdeell/mojo/LauncherActivity;->checkPreviousInstalls()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Lgit/artdeell/mojo/BaseActivity;-><init>()V

    .line 62
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$1;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$1;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    .line 71
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mBackPreferenceListener:Lgit/artdeell/mojo/extra/ExtraListener;

    .line 77
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSelectAuthMethod:Lgit/artdeell/mojo/extra/ExtraListener;

    .line 90
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSettingButtonListener:Landroid/view/View$OnClickListener;

    .line 102
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mLaunchGameListener:Lgit/artdeell/mojo/extra/ExtraListener;

    .line 138
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mDoubleLaunchPreventionListener:Lgit/artdeell/mojo/progresskeeper/TaskCountListener;

    return-void
.end method

.method static synthetic access$000(Lgit/artdeell/mojo/LauncherActivity;)Landroid/widget/ImageButton;
    .locals 0

    .line 51
    iget-object p0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method private bindViews()V
    .locals 1

    const v0, 0x7f0a008f

    .line 327
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentContainerView;

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    const v0, 0x7f0a01e2

    .line 328
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    const v0, 0x7f0a01ae

    .line 329
    invoke-virtual {p0, v0}, Lgit/artdeell/mojo/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/mcgui/ProgressLayout;

    iput-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    return-void
.end method

.method private checkNotificationPermission()V
    .locals 2

    .line 284
    sget-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    if-nez v0, :cond_1

    const/16 v0, 0x21

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 285
    invoke-virtual {p0, v0, v1}, Lgit/artdeell/mojo/LauncherActivity;->checkForPermission(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 288
    :cond_0
    invoke-direct {p0}, Lgit/artdeell/mojo/LauncherActivity;->showNotificationPermissionReasoning()V

    :cond_1
    :goto_0
    return-void
.end method

.method private checkPreviousInstalls()V
    .locals 4

    .line 293
    const-string v0, "git.artdeell.mojo.debug"

    const-string v1, "git.artdeell.mojo.pub"

    const-string v2, "git.artdeell.mojo"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 294
    aget-object v2, v0, v1

    .line 295
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 297
    :cond_0
    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    invoke-static {v0}, Lgit/artdeell/mojo/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method private getVisibleFragment(I)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 264
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 265
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getVisibleFragment(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 255
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 256
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private handleNoNotificationPermission()V
    .locals 3

    const/4 v0, 0x1

    .line 319
    sput-boolean v0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    .line 320
    sget-object v1, Lgit/artdeell/mojo/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "skipNotificationPermissionCheck"

    .line 321
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 322
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$checkPreviousInstalls$10(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p0, 0x0

    .line 302
    sput-boolean p0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_MIGRATION_NOTICE:Z

    return-void
.end method

.method static synthetic lambda$checkPreviousInstalls$9(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 301
    sget-object p0, Lgit/artdeell/mojo/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "migrationNotice"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$onCreate$8(Lgit/artdeell/mojo/JVersionList;)V
    .locals 1

    .line 196
    const-string v0, "release_table"

    invoke-static {v0, p0}, Lgit/artdeell/mojo/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private showNotificationPermissionReasoning()V
    .locals 3

    .line 309
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10018b

    .line 310
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10018a

    .line 311
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    const v2, 0x104000a

    .line 312
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    const/high16 v2, 0x1040000

    .line 314
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 315
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public askForPermission(ILjava/lang/String;)V
    .locals 1

    .line 272
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, p1, :cond_0

    return-void

    .line 273
    :cond_0
    sget-object p1, Lgit/artdeell/mojo/LauncherActivity;->mRequestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p1, p2}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method public checkForPermission(ILjava/lang/String;)Z
    .locals 1

    .line 276
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, p1, :cond_1

    .line 277
    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public checkForPermissionRationale(ILjava/lang/String;)Z
    .locals 0

    .line 280
    invoke-virtual {p0, p1, p2}, Lgit/artdeell/mojo/LauncherActivity;->checkForPermission(ILjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0, p2}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$checkPreviousInstalls$11$git-artdeell-mojo-LauncherActivity()V
    .locals 3

    .line 298
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100143

    .line 299
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10013b

    .line 300
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda10;-><init>()V

    const v2, 0x104000a

    .line 301
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda11;-><init>()V

    .line 302
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$new$0$git-artdeell-mojo-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 72
    const-string/jumbo p1, "true"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->onBackPressed()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$new$1$git-artdeell-mojo-LauncherActivity(Ljava/lang/String;Ljava/lang/Boolean;)Z
    .locals 2

    .line 79
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 80
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->isStateSaved()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    iget-object p2, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentContainerView;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 83
    instance-of p1, p1, Lgit/artdeell/mojo/fragments/MainMenuFragment;

    if-nez p1, :cond_1

    return v0

    .line 85
    :cond_1
    const-class p1, Lgit/artdeell/mojo/fragments/SelectAuthFragment;

    const-string p2, "AUTH_SELECT_FRAGMENT"

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_2
    :goto_0
    return v0
.end method

.method synthetic lambda$new$2$git-artdeell-mojo-LauncherActivity(Landroid/view/View;)V
    .locals 2

    .line 91
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 92
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->isStateSaved()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 93
    :cond_0
    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentContainerView;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 94
    instance-of p1, p1, Lgit/artdeell/mojo/fragments/MainMenuFragment;

    if-eqz p1, :cond_1

    .line 95
    const-class p1, Lgit/artdeell/mojo/prefs/screens/LauncherPreferenceFragment;

    const-string v0, "SETTINGS_FRAGMENT"

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lgit/artdeell/mojo/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void

    .line 98
    :cond_1
    invoke-static {p0}, Lgit/artdeell/mojo/Tools;->backToMainMenu(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method

.method synthetic lambda$new$3$git-artdeell-mojo-LauncherActivity(Ljava/lang/String;Ljava/lang/Boolean;)Z
    .locals 4

    .line 103
    invoke-static {p0}, Lcom/kdt/mcgui/ProgressLayout;->ensureNoOngoingTasks(Landroid/content/Context;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 105
    :cond_0
    invoke-static {}, Lgit/artdeell/mojo/instances/Instances;->loadSelectedInstance()Lgit/artdeell/mojo/instances/Instance;

    move-result-object p1

    const/4 v0, 0x1

    if-nez p1, :cond_1

    const p1, 0x7f100180

    .line 108
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return p2

    .line 112
    :cond_1
    iget-object v1, p1, Lgit/artdeell/mojo/instances/Instance;->installer:Lgit/artdeell/mojo/instances/InstanceInstaller;

    if-eqz v1, :cond_2

    .line 113
    iget-object p1, p1, Lgit/artdeell/mojo/instances/Instance;->installer:Lgit/artdeell/mojo/instances/InstanceInstaller;

    invoke-virtual {p1}, Lgit/artdeell/mojo/instances/InstanceInstaller;->start()V

    return p2

    .line 117
    :cond_2
    iget-object v1, p1, Lgit/artdeell/mojo/instances/Instance;->versionId:Ljava/lang/String;

    invoke-static {v1}, Lgit/artdeell/mojo/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const p1, 0x7f1000ac

    .line 118
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return p2

    .line 122
    :cond_3
    invoke-static {}, Lgit/artdeell/mojo/authenticator/accounts/Accounts;->getCurrent()Lgit/artdeell/mojo/authenticator/accounts/Account;

    move-result-object v1

    if-nez v1, :cond_4

    const p1, 0x7f100181

    .line 123
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 124
    const-string p1, "start_login_procedure"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lgit/artdeell/mojo/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return p2

    .line 127
    :cond_4
    iget-object p1, p1, Lgit/artdeell/mojo/instances/Instance;->versionId:Ljava/lang/String;

    invoke-static {p1}, Lgit/artdeell/mojo/tasks/mojson/MoJsonExtras;->normalizeVersionId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-static {p1}, Lgit/artdeell/mojo/tasks/mojson/MoJsonExtras;->getListedVersion(Ljava/lang/String;)Lgit/artdeell/mojo/JVersionList$Version;

    move-result-object v0

    .line 129
    new-instance v1, Lgit/artdeell/mojo/tasks/mojson/MoJsonDownloader;

    invoke-direct {v1}, Lgit/artdeell/mojo/tasks/mojson/MoJsonDownloader;-><init>()V

    .line 130
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Lgit/artdeell/mojo/utils/lifecycle/ContextAwareDoneListener;

    invoke-direct {v3, p0, p1}, Lgit/artdeell/mojo/utils/lifecycle/ContextAwareDoneListener;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v1, v2, v0, p1, v3}, Lgit/artdeell/mojo/tasks/mojson/MoJsonDownloader;->start(Landroid/content/res/AssetManager;Lgit/artdeell/mojo/JVersionList$Version;Ljava/lang/String;Lgit/artdeell/mojo/tasks/mojson/MoJsonExtras$DoneListener;)V

    return p2
.end method

.method synthetic lambda$new$4$git-artdeell-mojo-LauncherActivity()V
    .locals 2

    .line 143
    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method synthetic lambda$new$5$git-artdeell-mojo-LauncherActivity(I)Z
    .locals 0

    .line 0
    if-lez p1, :cond_0

    .line 142
    new-instance p1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    invoke-static {p1}, Lgit/artdeell/mojo/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$onCreate$6$git-artdeell-mojo-LauncherActivity()V
    .locals 2

    .line 0
    const v0, 0x7f10018c

    const/4 v1, 0x1

    .line 178
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onCreate$7$git-artdeell-mojo-LauncherActivity(Ljava/lang/Boolean;)V
    .locals 0

    .line 178
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    invoke-static {p1}, Lgit/artdeell/mojo/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showNotificationPermissionReasoning$12$git-artdeell-mojo-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/16 p1, 0x21

    .line 313
    const-string p2, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, p1, p2}, Lgit/artdeell/mojo/LauncherActivity;->askForPermission(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showNotificationPermissionReasoning$13$git-artdeell-mojo-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 314
    invoke-direct {p0}, Lgit/artdeell/mojo/LauncherActivity;->handleNoNotificationPermission()V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 242
    const-string v0, "MICROSOFT_LOGIN_FRAGMENT"

    invoke-direct {p0, v0}, Lgit/artdeell/mojo/LauncherActivity;->getVisibleFragment(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/fragments/MicrosoftLoginFragment;

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {v0}, Lgit/artdeell/mojo/fragments/MicrosoftLoginFragment;->canGoBack()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 245
    invoke-virtual {v0}, Lgit/artdeell/mojo/fragments/MicrosoftLoginFragment;->goBack()V

    return-void

    .line 250
    :cond_0
    invoke-super {p0}, Lgit/artdeell/mojo/BaseActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 160
    invoke-super {p0, p1}, Lgit/artdeell/mojo/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0020

    .line 161
    invoke-virtual {p0, p1}, Lgit/artdeell/mojo/LauncherActivity;->setContentView(I)V

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/ContentBrowserEntry;->attach(Landroid/app/Activity;)V

    .line 162
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1}, Lgit/artdeell/mojo/tasks/mojson/MoJsonDownloader;->prepareSubstitutionMap(Landroid/content/res/AssetManager;)V

    .line 165
    :try_start_0
    const-string p1, "TMPDIR"

    sget-object v0, Lgit/artdeell/mojo/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    invoke-static {}, Lgit/artdeell/mojo/modding/modpacks/imagecache/IconCacheJanitor;->runJanitor()V

    .line 173
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 174
    invoke-direct {p0}, Lgit/artdeell/mojo/LauncherActivity;->bindViews()V

    .line 175
    new-instance p1, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {p1}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda14;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    invoke-virtual {p0, p1, v0}, Lgit/artdeell/mojo/LauncherActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    sput-object p1, Lgit/artdeell/mojo/LauncherActivity;->mRequestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 181
    invoke-direct {p0}, Lgit/artdeell/mojo/LauncherActivity;->checkNotificationPermission()V

    .line 182
    sget-boolean p1, Lgit/artdeell/mojo/prefs/LauncherPreferences;->PREF_MIGRATION_NOTICE:Z

    if-eqz p1, :cond_0

    .line 183
    sget-object p1, Lgit/artdeell/mojo/MojoApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lgit/artdeell/mojo/LauncherActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 185
    :cond_0
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Lgit/artdeell/mojo/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    iput-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mNotificationManager:Landroid/app/NotificationManager;

    .line 186
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mDoubleLaunchPreventionListener:Lgit/artdeell/mojo/progresskeeper/TaskCountListener;

    invoke-static {p1}, Lgit/artdeell/mojo/progresskeeper/ProgressKeeper;->addTaskCountListener(Lgit/artdeell/mojo/progresskeeper/TaskCountListener;)V

    .line 187
    new-instance p1, Lgit/artdeell/mojo/services/ProgressServiceKeeper;

    invoke-direct {p1, p0}, Lgit/artdeell/mojo/services/ProgressServiceKeeper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressServiceKeeper:Lgit/artdeell/mojo/services/ProgressServiceKeeper;

    invoke-static {p1}, Lgit/artdeell/mojo/progresskeeper/ProgressKeeper;->addTaskCountListener(Lgit/artdeell/mojo/progresskeeper/TaskCountListener;)V

    .line 189
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSettingButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {p1}, Lgit/artdeell/mojo/progresskeeper/ProgressKeeper;->addTaskCountListener(Lgit/artdeell/mojo/progresskeeper/TaskCountListener;)V

    .line 191
    const-string p1, "back_preference"

    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mBackPreferenceListener:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {p1, v0}, Lgit/artdeell/mojo/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 192
    const-string p1, "start_login_procedure"

    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mSelectAuthMethod:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {p1, v0}, Lgit/artdeell/mojo/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 194
    const-string p1, "launch_game"

    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mLaunchGameListener:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {p1, v0}, Lgit/artdeell/mojo/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 196
    new-instance p1, Lgit/artdeell/mojo/tasks/AsyncVersionList;

    invoke-direct {p1}, Lgit/artdeell/mojo/tasks/AsyncVersionList;-><init>()V

    new-instance v0, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lgit/artdeell/mojo/LauncherActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, v0}, Lgit/artdeell/mojo/tasks/AsyncVersionList;->getVersionList(Lgit/artdeell/mojo/tasks/AsyncVersionList$VersionDoneListener;)V

    .line 198
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "download_minecraft"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 199
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string/jumbo v0, "unpack_runtime"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 200
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "install_modpack"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 201
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "authenticate"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 202
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "download_verlist"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 203
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "instance_install"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 204
    iget-object p1, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "data_migration"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    .line 168
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method protected onDestroy()V
    .locals 2

    .line 228
    invoke-super {p0}, Lgit/artdeell/mojo/BaseActivity;->onDestroy()V

    .line 229
    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-virtual {v0}, Lcom/kdt/mcgui/ProgressLayout;->cleanUpObservers()V

    .line 230
    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {v0}, Lgit/artdeell/mojo/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lgit/artdeell/mojo/progresskeeper/TaskCountListener;)V

    .line 231
    iget-object v0, p0, Lgit/artdeell/mojo/LauncherActivity;->mProgressServiceKeeper:Lgit/artdeell/mojo/services/ProgressServiceKeeper;

    invoke-static {v0}, Lgit/artdeell/mojo/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lgit/artdeell/mojo/progresskeeper/TaskCountListener;)V

    .line 232
    const-string v0, "back_preference"

    iget-object v1, p0, Lgit/artdeell/mojo/LauncherActivity;->mBackPreferenceListener:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 233
    const-string v0, "start_login_procedure"

    iget-object v1, p0, Lgit/artdeell/mojo/LauncherActivity;->mSelectAuthMethod:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 234
    const-string v0, "launch_game"

    iget-object v1, p0, Lgit/artdeell/mojo/LauncherActivity;->mLaunchGameListener:Lgit/artdeell/mojo/extra/ExtraListener;

    invoke-static {v0, v1}, Lgit/artdeell/mojo/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lgit/artdeell/mojo/extra/ExtraListener;)V

    .line 236
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 216
    invoke-super {p0}, Lgit/artdeell/mojo/BaseActivity;->onPause()V

    .line 217
    invoke-static {}, Lgit/artdeell/mojo/utils/lifecycle/ContextExecutor;->clearActivity()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 209
    invoke-super {p0}, Lgit/artdeell/mojo/BaseActivity;->onResume()V

    .line 210
    invoke-static {p0}, Lgit/artdeell/mojo/utils/lifecycle/ContextExecutor;->setActivity(Landroid/app/Activity;)V

    .line 211
    invoke-static {p0}, Lgit/artdeell/mojo/instances/InstanceInstaller;->postInstallCheck(Landroid/content/Context;)V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 222
    invoke-super {p0}, Lgit/artdeell/mojo/BaseActivity;->onStart()V

    .line 223
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lgit/artdeell/mojo/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    return-void
.end method

.method public setFullscreen()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected shouldIgnoreNotch()Z
    .locals 2

    .line 150
    invoke-virtual {p0}, Lgit/artdeell/mojo/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
