.class public Lgit/artdeell/mojo/ext/OfflineSkinPreference;
.super Landroidx/preference/Preference;
.source "OfflineSkinPreference.java"


# static fields
.field private static final GRAY:I = -0x4c4c4d

.field private static final WHITE:I = -0x1


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0, p1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 30
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->detail(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 30
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->head(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;I)I
    .locals 1

    .prologue
    .line 30
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 30
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->describe(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 30
    invoke-static {p0, p1, p2, p3}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->pick(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 1

    .prologue
    .line 30
    invoke-static {p0, p1, p2, p3}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private static describe(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 81
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ext_not_set"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :goto_0
    return-object v0

    .line 82
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 83
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 84
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private static detail(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    .prologue
    const/16 v3, 0x18

    const/4 v4, 0x4

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 103
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 106
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 109
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "ext_skin_cape_title"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object p1, v4, v5

    invoke-static {p0, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "ext_close"

    new-array v3, v5, [Ljava/lang/Object;

    .line 110
    invoke-static {p0, v2, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "ext_delete_all"

    new-array v3, v5, [Ljava/lang/Object;

    .line 111
    invoke-static {p0, v2, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;

    invoke-direct {v3, p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 119
    new-array v2, v6, [Ljava/lang/Runnable;

    .line 120
    new-instance v3, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;

    invoke-direct {v3, v0, p0, p1, v2}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$3;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Runnable;)V

    aput-object v3, v2, v5

    .line 161
    aget-object v0, v2, v5

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 162
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 163
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 3

    .prologue
    .line 69
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method private static head(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 11

    .prologue
    const/4 v8, 0x0

    const/4 v0, 0x0

    .line 89
    invoke-static {p0, p1}, Lgit/artdeell/mojo/ext/OfflineSkin;->skinFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 90
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 99
    :cond_0
    :goto_0
    return-object v0

    .line 91
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 92
    if-eqz v2, :cond_0

    .line 93
    const/4 v1, 0x1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x40

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 94
    mul-int/lit8 v1, v3, 0x8

    mul-int/lit8 v4, v3, 0x8

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 95
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 96
    new-instance v5, Landroid/graphics/Rect;

    mul-int/lit8 v6, v3, 0x8

    mul-int/lit8 v7, v3, 0x8

    invoke-direct {v5, v8, v8, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 97
    new-instance v6, Landroid/graphics/Rect;

    mul-int/lit8 v7, v3, 0x8

    mul-int/lit8 v8, v3, 0x8

    mul-int/lit8 v9, v3, 0x10

    mul-int/lit8 v10, v3, 0x10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v4, v2, v6, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 98
    new-instance v6, Landroid/graphics/Rect;

    mul-int/lit8 v7, v3, 0x28

    mul-int/lit8 v8, v3, 0x8

    mul-int/lit8 v9, v3, 0x30

    mul-int/lit8 v3, v3, 0x10

    invoke-direct {v6, v7, v8, v9, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v4, v2, v6, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    move-object v0, v1

    .line 99
    goto :goto_0
.end method

.method private static pick(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 2

    .prologue
    .line 166
    sput-object p3, Lgit/artdeell/mojo/ext/SkinPickActivity;->onDone:Ljava/lang/Runnable;

    .line 167
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgit/artdeell/mojo/ext/SkinPickActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 168
    const-string v1, "user"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 169
    const-string v1, "cape"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 170
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 171
    return-void
.end method

.method private static row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 5

    .prologue
    const/16 v2, 0xc

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 174
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 175
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 176
    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 177
    const/16 v1, 0x10

    const/4 v2, -0x1

    invoke-static {p0, p1, v1, v2}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    const/16 v1, 0xe

    const v2, -0x4c4c4d

    invoke-static {p0, p2, v1, v2}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    if-eqz p3, :cond_1

    .line 180
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 181
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x101030e

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 182
    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 184
    :cond_0
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    :cond_1
    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 73
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    const/4 v1, 0x2

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 76
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    return-object v0
.end method


# virtual methods
.method protected onClick()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 40
    invoke-virtual {p0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 41
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 43
    :try_start_0
    invoke-static {}, Lgit/artdeell/mojo/authenticator/accounts/Accounts;->load()Lgit/artdeell/mojo/authenticator/accounts/Accounts;

    move-result-object v0

    .line 44
    iget-object v0, v0, Lgit/artdeell/mojo/authenticator/accounts/Accounts;->accounts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgit/artdeell/mojo/authenticator/accounts/Account;

    .line 45
    iget-object v4, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    sget-object v5, Lgit/artdeell/mojo/authenticator/AuthType;->LOCAL:Lgit/artdeell/mojo/authenticator/AuthType;

    if-ne v4, v5, :cond_0

    iget-object v4, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v4, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v0, v0, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 47
    :catch_0
    move-exception v0

    .line 48
    const-string v3, "OfflineSkin"

    const-string v4, "cannot list accounts"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 51
    const-string v0, "ext_no_accounts"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 66
    :goto_1
    return-void

    .line 54
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v7, :cond_3

    .line 55
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference;->detail(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 58
    :cond_3
    new-array v0, v6, [Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 59
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "ext_pick_account"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v1, v3, v4}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v3, -0x1

    new-instance v4, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;

    invoke-direct {v4, p0, v1, v0}, Lgit/artdeell/mojo/ext/OfflineSkinPreference$1;-><init>(Lgit/artdeell/mojo/ext/OfflineSkinPreference;Landroid/content/Context;[Ljava/lang/String;)V

    .line 60
    invoke-virtual {v2, v0, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "ext_cancel"

    new-array v3, v6, [Ljava/lang/Object;

    .line 65
    invoke-static {v1, v2, v3}, Lgit/artdeell/mojo/ext/L;->s(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_1
.end method
