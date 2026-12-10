.class Lcom/kdt/mcgui/AccountSpinner$Adapter;
.super Landroid/widget/ArrayAdapter;
.source "AccountSpinner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kdt/mcgui/AccountSpinner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lgit/artdeell/mojo/authenticator/accounts/Account;",
        ">;"
    }
.end annotation


# instance fields
.field private final mInflater:Landroid/view/LayoutInflater;

.field private final mSkinHeadCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/drawable/BitmapDrawable;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/kdt/mcgui/AccountSpinner;


# direct methods
.method public constructor <init>(Lcom/kdt/mcgui/AccountSpinner;Landroid/content/Context;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->this$0:Lcom/kdt/mcgui/AccountSpinner;

    const p1, 0x7f0d0039

    .line 271
    invoke-direct {p0, p2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 266
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mSkinHeadCache:Ljava/util/HashMap;

    .line 272
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private populateView(Landroid/view/View;IZ)V
    .locals 6

    invoke-static {p1, p0, p2, p3}, Lgit/artdeell/mojo/ext/browser/AccountHead;->bind(Landroid/view/View;Landroid/widget/BaseAdapter;IZ)V

    .line 295
    iget-object v0, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->this$0:Lcom/kdt/mcgui/AccountSpinner;

    invoke-virtual {v0}, Lcom/kdt/mcgui/AccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 296
    invoke-virtual {p0}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f0a002e

    .line 298
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lfr/spse/extended_view/ExtendedTextView;

    const v3, 0x7f0a00b5

    .line 299
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-nez p2, :cond_2

    const p2, 0x7f080077

    .line 303
    invoke-static {v0, p2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 304
    invoke-virtual {v2, p2, v5, v5, v5}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const p2, 0x7f1000f9

    .line 305
    invoke-virtual {v2, p2}, Lfr/spse/extended_view/ExtendedTextView;->setText(I)V

    .line 306
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez p3, :cond_1

    .line 309
    invoke-virtual {p0}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->getCount()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    new-instance p2, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/mcgui/AccountSpinner$Adapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_2
    if-eqz p3, :cond_3

    const/4 p1, 0x0

    .line 314
    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 315
    new-instance p1, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/mcgui/AccountSpinner$Adapter;I)V

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 317
    :cond_3
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 321
    :goto_1
    invoke-virtual {p0, p2}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgit/artdeell/mojo/authenticator/accounts/Account;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgit/artdeell/mojo/authenticator/accounts/Account;

    .line 323
    iget-object p2, p1, Lgit/artdeell/mojo/authenticator/accounts/Account;->authType:Lgit/artdeell/mojo/authenticator/AuthType;

    iget p2, p2, Lgit/artdeell/mojo/authenticator/AuthType;->iconResource:I

    if-eqz p2, :cond_4

    .line 327
    invoke-static {v0, p2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_2

    :cond_4
    move-object p2, v5

    .line 330
    :goto_2
    invoke-static {p1}, Lgit/artdeell/mojo/ext/browser/AccountHead;->key(Ljava/lang/Object;)I

    move-result p3

    .line 331
    iget-object v1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mSkinHeadCache:Ljava/util/HashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v1, :cond_5

    .line 333
    invoke-virtual {p1}, Lgit/artdeell/mojo/authenticator/accounts/Account;->getSkinFace()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 334
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 335
    iget-object v0, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mSkinHeadCache:Ljava/util/HashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v0, p3, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v3

    .line 338
    :cond_5
    iget-object p1, p1, Lgit/artdeell/mojo/authenticator/accounts/Account;->username:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lfr/spse/extended_view/ExtendedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    invoke-virtual {v2, v1, v5, p2, v5}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private showDeleteDialog(Landroid/content/Context;I)V
    .locals 2

    .line 343
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p1, 0x7f100227

    .line 344
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 345
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lcom/kdt/mcgui/AccountSpinner$Adapter$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/mcgui/AccountSpinner$Adapter;I)V

    const p2, 0x7f1000c9

    .line 346
    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 351
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 288
    iget-object p2, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0d0039

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_0
    const/4 p3, 0x1

    .line 290
    invoke-direct {p0, p2, p1, p3}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->populateView(Landroid/view/View;IZ)V

    return-object p2
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 279
    iget-object p2, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0d0039

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 281
    :cond_0
    invoke-direct {p0, p2, p1, v0}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->populateView(Landroid/view/View;IZ)V

    return-object p2
.end method

.method synthetic lambda$populateView$0$com-kdt-mcgui-AccountSpinner$Adapter(Landroid/view/View;)V
    .locals 0

    .line 309
    iget-object p1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->this$0:Lcom/kdt/mcgui/AccountSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/AccountSpinner;->access$200(Lcom/kdt/mcgui/AccountSpinner;)V

    return-void
.end method

.method synthetic lambda$populateView$1$com-kdt-mcgui-AccountSpinner$Adapter(ILandroid/view/View;)V
    .locals 0

    .line 315
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->showDeleteDialog(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$showDeleteDialog$2$com-kdt-mcgui-AccountSpinner$Adapter(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 347
    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/AccountSpinner$Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgit/artdeell/mojo/authenticator/accounts/Account;

    .line 348
    invoke-static {p1}, Lgit/artdeell/mojo/authenticator/accounts/Accounts;->delete(Lgit/artdeell/mojo/authenticator/accounts/Account;)V

    .line 349
    iget-object p1, p0, Lcom/kdt/mcgui/AccountSpinner$Adapter;->this$0:Lcom/kdt/mcgui/AccountSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/AccountSpinner;->access$100(Lcom/kdt/mcgui/AccountSpinner;)V

    return-void
.end method
