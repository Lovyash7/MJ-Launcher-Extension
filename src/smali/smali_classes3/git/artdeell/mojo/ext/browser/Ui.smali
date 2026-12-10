.class final Lgit/artdeell/mojo/ext/browser/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field static final FALLBACK_BG:I = -0xe7e7e8

.field static final FALLBACK_PANEL:I = -0xb9b9ba

.field static final FALLBACK_ROW:I = -0xdbdbdc

.field static final HEART_PINK:I = -0x905b


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method static accent(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 78
    const-string v0, "minebutton_color"

    const v1, -0x6e2005

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static bg(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 58
    const-string v0, "background_app"

    const v1, -0xe7e7e8

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static button(Landroid/content/Context;Ljava/lang/String;)Lcom/kdt/mcgui/MineButton;
    .locals 1

    .prologue
    .line 107
    new-instance v0, Lcom/kdt/mcgui/MineButton;

    invoke-direct {v0, p0}, Lcom/kdt/mcgui/MineButton;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v0, p1}, Lcom/kdt/mcgui/MineButton;->setText(Ljava/lang/CharSequence;)V

    .line 109
    return-object v0
.end method

.method static chip(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 5

    .prologue
    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41000000    # 8.0f

    .line 114
    const/high16 v1, 0x41500000    # 13.0f

    if-eqz p2, :cond_0

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    :goto_0
    const/4 v2, 0x1

    invoke-static {p0, p1, v1, v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 115
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 116
    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v4}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 117
    invoke-static {p0, v0, p2}, Lgit/artdeell/mojo/ext/browser/Ui;->styleChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    .line 118
    return-object v0

    .line 114
    :cond_0
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v0

    goto :goto_0
.end method

.method static color(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .prologue
    .line 34
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 35
    if-eqz v0, :cond_0

    .line 36
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result p2

    .line 40
    :cond_0
    :goto_0
    return p2

    .line 38
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 2

    .prologue
    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static favJsonForType(Landroid/content/Context;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 206
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 208
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 209
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fav:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 210
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 213
    :cond_1
    return-object v2
.end method

.method static favKey(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static flat(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .prologue
    .line 83
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 84
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 85
    return-object v0
.end method

.method static flatBorder(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .prologue
    .line 89
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 90
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 91
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 92
    return-object v0
.end method

.method static font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 3

    .prologue
    .line 45
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 46
    if-eqz v0, :cond_0

    .line 47
    invoke-static {p0, v0}, Landroidx/core/content/res/ResourcesCompat;->getFont(Landroid/content/Context;I)Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 48
    if-eqz v0, :cond_0

    .line 54
    :goto_0
    return-object v0

    .line 52
    :catch_0
    move-exception v0

    .line 54
    :cond_0
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_0
.end method

.method static icon(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/drawable/Drawable;
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 130
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 131
    if-nez v1, :cond_1

    .line 143
    :cond_0
    :goto_0
    return-object v0

    .line 134
    :cond_1
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 135
    if-eqz v1, :cond_0

    .line 138
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 139
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 140
    invoke-virtual {v1, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 141
    goto :goto_0

    .line 142
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static iconText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FIZF)Landroid/widget/TextView;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 163
    invoke-static {p0, p2, p3, p4, p5}, Lgit/artdeell/mojo/ext/browser/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 164
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 165
    invoke-static {p0, p6}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1, v1, p4}, Lgit/artdeell/mojo/ext/browser/Ui;->icon(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 166
    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 167
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 168
    return-object v0
.end method

.method static iconView(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/ImageView;
    .locals 4

    .prologue
    .line 148
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 150
    if-eqz v1, :cond_0

    .line 151
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 152
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 154
    :cond_0
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 155
    invoke-static {p0, p2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setMinimumWidth(I)V

    .line 156
    invoke-static {p0, p2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setMinimumHeight(I)V

    .line 157
    return-object v0
.end method

.method static isFav(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .prologue
    .line 192
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fav:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static panel(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 62
    const-string v0, "background_overlay"

    const v1, -0xb9b9ba

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .prologue
    .line 184
    const-string v0, "mj_content_browser"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static row(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 66
    const-string v0, "background_status_bar"

    const v1, -0xdbdbdc

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static setChipIcon(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;ZI)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 173
    if-nez p3, :cond_0

    .line 174
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 180
    :goto_0
    return-void

    .line 177
    :cond_0
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p2, v0, p4}, Lgit/artdeell/mojo/ext/browser/Ui;->icon(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 178
    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 179
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    goto :goto_0
.end method

.method static setFav(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    .prologue
    .line 196
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 197
    if-eqz p3, :cond_0

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fav:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 202
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 203
    return-void

    .line 200
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fav:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0
.end method

.method static styleChip(Landroid/content/Context;Landroid/widget/TextView;Z)V
    .locals 3

    .prologue
    .line 122
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v1

    if-eqz p2, :cond_0

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    :goto_0
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v0, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->flatBorder(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    if-eqz p2, :cond_1

    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    return-void

    .line 122
    :cond_0
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->row(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 123
    :cond_1
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->textSecondary(Landroid/content/Context;)I

    move-result v0

    goto :goto_1
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .prologue
    .line 96
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    const/4 v1, 0x2

    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 99
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    if-eqz p4, :cond_0

    .line 101
    const-string v1, "noto_sans_bold"

    invoke-static {p0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 103
    :cond_0
    return-object v0
.end method

.method static textPrimary(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 70
    const-string v0, "primary_text"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static textSecondary(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 74
    const-string v0, "secondary_text"

    const v1, -0x4d4d4e

    invoke-static {p0, v0, v1}, Lgit/artdeell/mojo/ext/browser/Ui;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static backArrow(Landroid/widget/ImageView;)V
    .locals 5

    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    const/4 v0, 0x0
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v1

    const/high16 v2, 0x42400000    # 48.0f
    invoke-static {v1, v2}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I
    move-result v2

    const/high16 v3, 0x41000000    # 8.0f
    invoke-static {v1, v3}, Lgit/artdeell/mojo/ext/browser/Ui;->dp(Landroid/content/Context;F)I
    move-result v3

    invoke-virtual {p0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->width:I
    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->height:I
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static click(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    if-eqz p1, :done
    invoke-static {p0}, Lgit/artdeell/mojo/ext/browser/Ui;->ripple(Landroid/view/View;)V
    :done
    return-void
.end method

.method static ripple(Landroid/view/View;)V
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x17
    if-lt v0, v1, :done

    const v0, 0x33ffffff
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const/4 v2, -0x1
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    const/4 v3, 0x0
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;
    invoke-direct {v4, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p0, v4}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :done
    return-void
.end method
