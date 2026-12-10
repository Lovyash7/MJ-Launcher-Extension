.class public final Lgit/artdeell/mojo/ext/SpeedController;
.super Ljava/lang/Object;
.source "SpeedController.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field public static final KEY:Ljava/lang/String; = "ui_speed_pct"

.field private static final TAG:Ljava/lang/String; = "SpeedController"

.field private static exempted:Z

.field private static final ids:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static inst:Lgit/artdeell/mojo/ext/SpeedController;

.field private static volatile scale:F

.field private static volatile scaleWorks:Z

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    .line 135
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lgit/artdeell/mojo/ext/SpeedController;->ids:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()F
    .locals 1

    .prologue
    .line 23
    sget v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    return v0
.end method

.method static synthetic access$100()V
    .locals 0

    .prologue
    .line 23
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->refresh()V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 23
    invoke-static {p0}, Lgit/artdeell/mojo/ext/SpeedController;->transition(Landroid/app/Activity;)V

    return-void
.end method

.method private static applyAnimatorScale(F)V
    .locals 1

    .prologue
    .line 100
    :try_start_0
    invoke-static {p0}, Lgit/artdeell/mojo/ext/SpeedController;->setDurationScale(F)V

    .line 101
    const/4 v0, 0x1

    sput-boolean v0, Lgit/artdeell/mojo/ext/SpeedController;->scaleWorks:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    :goto_0
    return-void

    .line 102
    :catch_0
    move-exception v0

    .line 103
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->exemptHiddenApis()V

    .line 105
    :try_start_1
    invoke-static {p0}, Lgit/artdeell/mojo/ext/SpeedController;->setDurationScale(F)V

    .line 106
    const/4 v0, 0x1

    sput-boolean v0, Lgit/artdeell/mojo/ext/SpeedController;->scaleWorks:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 107
    :catch_1
    move-exception v0

    .line 108
    const/4 v0, 0x0

    sput-boolean v0, Lgit/artdeell/mojo/ext/SpeedController;->scaleWorks:Z

    goto :goto_0
.end method

.method public static applyDialog(Landroid/view/Window;)V
    .locals 1

    .prologue
    .line 164
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->dialogStyle()I

    move-result v0

    .line 165
    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setWindowAnimations(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 168
    :cond_0
    :goto_0
    return-void

    .line 166
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static dialogCreated(Landroid/app/Dialog;)V
    .locals 1

    .prologue
    .line 172
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lgit/artdeell/mojo/ext/SpeedController;->applyDialog(Landroid/view/Window;)V

    .line 173
    return-void
.end method

.method public static dialogStyle()I
    .locals 4

    .prologue
    .line 158
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->step()I

    move-result v0

    .line 159
    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const-string v1, "style"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ExtAnimDialog_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/SpeedController;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_0
.end method

.method public static dur(I)I
    .locals 3

    .prologue
    .line 214
    int-to-float v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    sget v2, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public static durKeep(I)I
    .locals 1

    .prologue
    .line 219
    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_0

    :goto_0
    return p0

    :cond_0
    invoke-static {p0}, Lgit/artdeell/mojo/ext/SpeedController;->dur(I)I

    move-result p0

    goto :goto_0
.end method

.method private static exemptHiddenApis()V
    .locals 8

    .prologue
    const/4 v1, 0x1

    .line 84
    sget-boolean v0, Lgit/artdeell/mojo/ext/SpeedController;->exempted:Z

    if-eqz v0, :cond_0

    .line 96
    :goto_0
    return-void

    .line 85
    :cond_0
    sput-boolean v1, Lgit/artdeell/mojo/ext/SpeedController;->exempted:Z

    .line 87
    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "forName"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 88
    const-class v1, Ljava/lang/Class;

    const-string v2, "getDeclaredMethod"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-class v5, [Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 89
    const/4 v1, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "dalvik.system.VMRuntime"

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 90
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "getRuntime"

    aput-object v4, v1, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    aput-object v4, v1, v3

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    .line 91
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "setHiddenApiExemptions"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, [Ljava/lang/String;

    aput-object v7, v5, v6

    aput-object v5, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    .line 92
    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "L"

    aput-object v6, v4, v5

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 93
    :catch_0
    move-exception v0

    .line 94
    const-string v1, "SpeedController"

    const-string v2, "hidden api exemption failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 6

    .prologue
    .line 33
    const-class v1, Lgit/artdeell/mojo/ext/SpeedController;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->inst:Lgit/artdeell/mojo/ext/SpeedController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 65
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    .line 34
    :cond_1
    :try_start_1
    new-instance v0, Lgit/artdeell/mojo/ext/SpeedController;

    invoke-direct {v0}, Lgit/artdeell/mojo/ext/SpeedController;-><init>()V

    sput-object v0, Lgit/artdeell/mojo/ext/SpeedController;->inst:Lgit/artdeell/mojo/ext/SpeedController;

    .line 35
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_4

    move-object v0, p0

    :goto_1
    invoke-static {v0}, Lgit/artdeell/mojo/ext/ExitReport;->check(Landroid/content/Context;)V

    .line 39
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    const-string v2, "ext_ram_migrated"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 40
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "ext_ram_migrated"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 41
    sget-object v2, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    const-string v3, "allocation"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    const-string v3, "allocation"

    const/4 v4, -0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x800

    if-ne v2, v3, :cond_2

    const-string v2, "allocation"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 42
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    :cond_3
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    sget-object v2, Lgit/artdeell/mojo/ext/SpeedController;->inst:Lgit/artdeell/mojo/ext/SpeedController;

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 45
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->refresh()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 47
    new-instance v2, Lgit/artdeell/mojo/ext/SpeedController$1;

    invoke-direct {v2, v0}, Lgit/artdeell/mojo/ext/SpeedController$1;-><init>(Landroid/os/Handler;)V

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 54
    instance-of v2, v0, Landroid/app/Application;

    if-eqz v2, :cond_0

    .line 55
    check-cast v0, Landroid/app/Application;

    new-instance v2, Lgit/artdeell/mojo/ext/SpeedController$2;

    invoke-direct {v2}, Lgit/artdeell/mojo/ext/SpeedController$2;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 33
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 36
    :cond_4
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v0

    goto :goto_1
.end method

.method public static popup(Landroid/widget/PopupWindow;)V
    .locals 4

    .prologue
    .line 178
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->step()I

    move-result v0

    .line 179
    const/16 v1, 0x64

    if-lt v0, v1, :cond_1

    .line 184
    :cond_0
    :goto_0
    return-void

    .line 180
    :cond_1
    const-string v1, "style"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ExtAnimDrop_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/SpeedController;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 181
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 182
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static refresh()V
    .locals 5

    .prologue
    const/16 v1, 0x19

    const/16 v0, 0x64

    .line 73
    :try_start_0
    sget-object v2, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    const-string v3, "ui_speed_pct"

    const/16 v4, 0x64

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 74
    if-ge v2, v1, :cond_1

    .line 75
    :goto_0
    if-le v1, v0, :cond_0

    .line 76
    :goto_1
    const/high16 v1, 0x42c80000    # 100.0f

    int-to-float v0, v0

    div-float v0, v1, v0

    sput v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    .line 77
    sget v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    invoke-static {v0}, Lgit/artdeell/mojo/ext/SpeedController;->applyAnimatorScale(F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    :goto_2
    return-void

    .line 78
    :catch_0
    move-exception v0

    .line 79
    const-string v1, "SpeedController"

    const-string v2, "refresh failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_0
.end method

.method private static resId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .prologue
    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 145
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->ids:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 146
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 154
    :goto_0
    return v0

    .line 147
    :cond_0
    const/4 v0, 0x0

    .line 148
    invoke-static {}, Lgit/artdeell/mojo/ext/ExtRenderers;->app()Landroid/content/Context;

    move-result-object v2

    .line 149
    if-eqz v2, :cond_1

    .line 150
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, p0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 151
    if-nez v0, :cond_1

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "git.artdeell.mjlaunch"

    invoke-virtual {v0, p1, p0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 153
    :cond_1
    sget-object v2, Lgit/artdeell/mojo/ext/SpeedController;->ids:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public static scaleAnimation(Landroid/view/animation/Animation;)V
    .locals 2

    .prologue
    .line 121
    if-eqz p0, :cond_0

    sget v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 124
    :cond_0
    :goto_0
    return-void

    .line 122
    :cond_1
    invoke-virtual {p0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v0

    long-to-float v0, v0

    sget v1, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 123
    invoke-virtual {p0}, Landroid/view/animation/Animation;->getStartOffset()J

    move-result-wide v0

    long-to-float v0, v0

    sget v1, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setStartOffset(J)V

    goto :goto_0
.end method

.method public static scaleAnimator(Landroid/animation/Animator;)V
    .locals 4

    .prologue
    .line 128
    if-eqz p0, :cond_0

    sget v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    sget-boolean v0, Lgit/artdeell/mojo/ext/SpeedController;->scaleWorks:Z

    if-eqz v0, :cond_1

    .line 131
    :cond_0
    :goto_0
    return-void

    .line 129
    :cond_1
    invoke-virtual {p0}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v0

    .line 130
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    long-to-float v0, v0

    sget v1, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    goto :goto_0
.end method

.method private static setDurationScale(F)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 114
    const-class v0, Landroid/animation/ValueAnimator;

    const-string v1, "setDurationScale"

    new-array v2, v4, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 115
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 116
    const/4 v1, 0x0

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    return-void
.end method

.method private static step()I
    .locals 3

    .prologue
    const/16 v1, 0x64

    .line 138
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    move v0, v1

    .line 139
    :goto_0
    int-to-float v0, v0

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    .line 140
    const/16 v2, 0x19

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 138
    :cond_0
    sget-object v0, Lgit/artdeell/mojo/ext/SpeedController;->sp:Landroid/content/SharedPreferences;

    const-string v2, "ui_speed_pct"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0
.end method

.method private static transition(Landroid/app/Activity;)V
    .locals 7

    .prologue
    .line 187
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_1

    .line 204
    :cond_0
    :goto_0
    return-void

    .line 189
    :cond_1
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->step()I

    move-result v0

    .line 190
    const-class v1, Landroid/app/Activity;

    const-string v2, "overrideActivityTransition"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 191
    const-class v2, Landroid/app/Activity;

    const-string v3, "clearOverrideActivityTransition"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 192
    const/16 v3, 0x64

    if-lt v0, v3, :cond_2

    .line 193
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 201
    :catch_0
    move-exception v0

    .line 202
    const-string v1, "SpeedController"

    const-string v2, "activity transition override failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 197
    :cond_2
    :try_start_1
    const-string v2, "anim"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ext_fade_in_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgit/artdeell/mojo/ext/SpeedController;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const-string v3, "anim"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ext_fade_out_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lgit/artdeell/mojo/ext/SpeedController;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 198
    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    .line 199
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v4

    const/4 v2, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v2

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method public static vel(I)I
    .locals 2

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 208
    sget v0, Lgit/artdeell/mojo/ext/SpeedController;->scale:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v1, v0

    .line 209
    int-to-float v1, p0

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 68
    const-string v0, "ui_speed_pct"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lgit/artdeell/mojo/ext/SpeedController;->refresh()V

    .line 69
    :cond_0
    return-void
.end method
