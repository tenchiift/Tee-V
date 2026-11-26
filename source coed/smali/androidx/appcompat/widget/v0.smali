###### Class androidx.appcompat.widget.v0 (androidx.appcompat.widget.v0)
.class public final Landroidx/appcompat/widget/v0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/w;


# instance fields
.field public final a:Landroidx/appcompat/widget/Toolbar;

.field public b:I

.field public final c:Landroid/view/View;

.field public d:Landroid/graphics/drawable/Drawable;

.field public e:Landroid/graphics/drawable/Drawable;

.field public f:Landroid/graphics/drawable/Drawable;

.field public g:Z

.field public h:Ljava/lang/CharSequence;

.field public i:Ljava/lang/CharSequence;

.field public final j:Ljava/lang/CharSequence;

.field public k:Landroid/view/Window$Callback;

.field public l:Z

.field public m:Landroidx/appcompat/widget/ActionMenuPresenter;

.field public final n:I

.field public final o:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;Z)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/v0;->n:I

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Landroidx/appcompat/widget/v0;->i:Ljava/lang/CharSequence;

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    if-eqz v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    iput-boolean v1, p0, Landroidx/appcompat/widget/v0;->g:Z

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getNavigationIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Landroidx/appcompat/widget/v0;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Li/a;->a:[I

    const v3, 0x7f040007

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3}, Landroidx/appcompat/widget/q0;->e(Landroid/content/Context;Landroid/util/AttributeSet;[II)Landroidx/appcompat/widget/q0;

    move-result-object v1

    iget-object v2, v1, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    const/16 v3, 0xf

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/q0;->b(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iput-object v5, p0, Landroidx/appcompat/widget/v0;->o:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_12e

    const/16 p2, 0x1b

    invoke-virtual {v2, p2}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4c

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/v0;->setTitle(Ljava/lang/CharSequence;)V

    :cond_4c
    const/16 p2, 0x19

    invoke-virtual {v2, p2}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5b

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/v0;->j(Ljava/lang/CharSequence;)V

    :cond_5b
    const/16 p2, 0x14

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/q0;->b(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_68

    iput-object p2, p0, Landroidx/appcompat/widget/v0;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->v()V

    :cond_68
    const/16 p2, 0x11

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/q0;->b(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_73

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/v0;->setIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_73
    iget-object p2, p0, Landroidx/appcompat/widget/v0;->f:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_8a

    iget-object p2, p0, Landroidx/appcompat/widget/v0;->o:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_8a

    iput-object p2, p0, Landroidx/appcompat/widget/v0;->f:Landroid/graphics/drawable/Drawable;

    iget v3, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_87

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    goto :goto_8a

    :cond_87
    invoke-virtual {p1, v4}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_8a
    :goto_8a
    const/16 p2, 0xa

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/v0;->i(I)V

    const/16 p2, 0x9

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_c8

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-virtual {v3, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    iget-object v3, p0, Landroidx/appcompat/widget/v0;->c:Landroid/view/View;

    if-eqz v3, :cond_b4

    iget v5, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v5, v5, 0x10

    if-eqz v5, :cond_b4

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b4
    iput-object p2, p0, Landroidx/appcompat/widget/v0;->c:Landroid/view/View;

    if-eqz p2, :cond_c1

    iget v3, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_c1

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_c1
    iget p2, p0, Landroidx/appcompat/widget/v0;->b:I

    or-int/lit8 p2, p2, 0x10

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/v0;->i(I)V

    :cond_c8
    const/16 p2, 0xd

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result p2

    if-lez p2, :cond_d9

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iput p2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d9
    const/4 p2, 0x7

    const/4 v3, -0x1

    invoke-virtual {v2, p2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    if-gez p2, :cond_e8

    if-ltz v3, :cond_f8

    :cond_e8
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->d()V

    iget-object v5, p1, Landroidx/appcompat/widget/Toolbar;->t:Landroidx/appcompat/widget/j0;

    invoke-virtual {v5, p2, v3}, Landroidx/appcompat/widget/j0;->a(II)V

    :cond_f8
    const/16 p2, 0x1c

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_10d

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iput p2, p1, Landroidx/appcompat/widget/Toolbar;->l:I

    iget-object v5, p1, Landroidx/appcompat/widget/Toolbar;->b:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v5, :cond_10d

    invoke-virtual {v5, v3, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setTextAppearance(Landroid/content/Context;I)V

    :cond_10d
    const/16 p2, 0x1a

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_122

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iput p2, p1, Landroidx/appcompat/widget/Toolbar;->m:I

    iget-object v5, p1, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v5, :cond_122

    invoke-virtual {v5, v3, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setTextAppearance(Landroid/content/Context;I)V

    :cond_122
    const/16 p2, 0x16

    invoke-virtual {v2, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_13f

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setPopupTheme(I)V

    goto :goto_13f

    :cond_12e
    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getNavigationIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_13b

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getNavigationIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/appcompat/widget/v0;->o:Landroid/graphics/drawable/Drawable;

    goto :goto_13d

    :cond_13b
    const/16 v3, 0xb

    :goto_13d
    iput v3, p0, Landroidx/appcompat/widget/v0;->b:I

    :cond_13f
    :goto_13f
    invoke-virtual {v1}, Landroidx/appcompat/widget/q0;->f()V

    iget p2, p0, Landroidx/appcompat/widget/v0;->n:I

    const v0, 0x7f130002

    if-ne v0, p2, :cond_14a

    goto :goto_168

    :cond_14a
    iput v0, p0, Landroidx/appcompat/widget/v0;->n:I

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getNavigationContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_168

    iget p2, p0, Landroidx/appcompat/widget/v0;->n:I

    if-nez p2, :cond_15b

    goto :goto_163

    :cond_15b
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_163
    iput-object v4, p0, Landroidx/appcompat/widget/v0;->j:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->u()V

    :cond_168
    :goto_168
    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar;->getNavigationContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    iput-object p2, p0, Landroidx/appcompat/widget/v0;->j:Ljava/lang/CharSequence;

    new-instance p2, Landroidx/appcompat/widget/u0;

    invoke-direct {p2, p0}, Landroidx/appcompat/widget/u0;-><init>(Landroidx/appcompat/widget/v0;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_12

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_12

    iget-boolean v0, v0, Landroidx/appcompat/widget/ActionMenuView;->s:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final b()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_12

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Landroidx/appcompat/widget/ActionMenuPresenter;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->j()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->u()Z

    move-result v0

    return v0
.end method

.method public final collapseActionView()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_a

    :cond_8
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar$f;->b:Landroidx/appcompat/view/menu/j;

    :goto_a
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/j;->collapseActionView()Z

    :cond_f
    return-void
.end method

.method public final d(Landroid/view/Menu;Landroidx/appcompat/view/menu/m$a;)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->m:Landroidx/appcompat/widget/ActionMenuPresenter;

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    if-nez v0, :cond_11

    new-instance v0, Landroidx/appcompat/widget/ActionMenuPresenter;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/appcompat/widget/ActionMenuPresenter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/appcompat/widget/v0;->m:Landroidx/appcompat/widget/ActionMenuPresenter;

    :cond_11
    iget-object v0, p0, Landroidx/appcompat/widget/v0;->m:Landroidx/appcompat/widget/ActionMenuPresenter;

    iput-object p2, v0, Landroidx/appcompat/view/menu/b;->e:Landroidx/appcompat/view/menu/m$a;

    check-cast p1, Landroidx/appcompat/view/menu/h;

    if-nez p1, :cond_1e

    iget-object p2, v1, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-nez p2, :cond_1e

    goto :goto_27

    :cond_1e
    invoke-virtual {v1}, Landroidx/appcompat/widget/Toolbar;->f()V

    iget-object p2, v1, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    iget-object p2, p2, Landroidx/appcompat/widget/ActionMenuView;->p:Landroidx/appcompat/view/menu/h;

    if-ne p2, p1, :cond_28

    :goto_27
    return-void

    :cond_28
    if-eqz p2, :cond_34

    iget-object v2, v1, Landroidx/appcompat/widget/Toolbar;->L:Landroidx/appcompat/widget/ActionMenuPresenter;

    invoke-virtual {p2, v2}, Landroidx/appcompat/view/menu/h;->r(Landroidx/appcompat/view/menu/m;)V

    iget-object v2, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    invoke-virtual {p2, v2}, Landroidx/appcompat/view/menu/h;->r(Landroidx/appcompat/view/menu/m;)V

    :cond_34
    iget-object p2, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    if-nez p2, :cond_3f

    new-instance p2, Landroidx/appcompat/widget/Toolbar$f;

    invoke-direct {p2, v1}, Landroidx/appcompat/widget/Toolbar$f;-><init>(Landroidx/appcompat/widget/Toolbar;)V

    iput-object p2, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    :cond_3f
    const/4 p2, 0x1

    iput-boolean p2, v0, Landroidx/appcompat/widget/ActionMenuPresenter;->q:Z

    if-eqz p1, :cond_51

    iget-object p2, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroid/content/Context;

    invoke-virtual {p1, v0, p2}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    iget-object p2, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    iget-object v2, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroid/content/Context;

    invoke-virtual {p1, p2, v2}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    goto :goto_66

    :cond_51
    iget-object p1, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroid/content/Context;

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/widget/ActionMenuPresenter;->i(Landroid/content/Context;Landroidx/appcompat/view/menu/h;)V

    iget-object p1, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    iget-object v2, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroid/content/Context;

    invoke-virtual {p1, v2, p2}, Landroidx/appcompat/widget/Toolbar$f;->i(Landroid/content/Context;Landroidx/appcompat/view/menu/h;)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->e()V

    iget-object p1, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    invoke-virtual {p1}, Landroidx/appcompat/widget/Toolbar$f;->e()V

    :goto_66
    iget-object p1, v1, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    iget p2, v1, Landroidx/appcompat/widget/Toolbar;->k:I

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/ActionMenuView;->setPopupTheme(I)V

    iget-object p1, v1, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionMenuView;->setPresenter(Landroidx/appcompat/widget/ActionMenuPresenter;)V

    iput-object v0, v1, Landroidx/appcompat/widget/Toolbar;->L:Landroidx/appcompat/widget/ActionMenuPresenter;

    invoke-virtual {v1}, Landroidx/appcompat/widget/Toolbar;->v()V

    return-void
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_12

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Landroidx/appcompat/widget/ActionMenuPresenter;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->k()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/widget/v0;->l:Z

    return-void
.end method

.method public final g()Z
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_16

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Landroidx/appcompat/widget/ActionMenuPresenter;

    if-eqz v0, :cond_16

    iget-object v1, v0, Landroidx/appcompat/widget/ActionMenuPresenter;->u:Landroidx/appcompat/widget/ActionMenuPresenter$c;

    if-nez v1, :cond_14

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->k()Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public final getContext()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public final getTitle()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public final h()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    if-eqz v0, :cond_c

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar$f;->b:Landroidx/appcompat/view/menu/j;

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final i(I)V
    .registers 6

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    xor-int/2addr v0, p1

    iput p1, p0, Landroidx/appcompat/widget/v0;->b:I

    if-eqz v0, :cond_5c

    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    if-eqz v1, :cond_29

    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_15

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->u()V

    :cond_15
    iget v1, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_26

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->f:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_20

    goto :goto_22

    :cond_20
    iget-object v1, p0, Landroidx/appcompat/widget/v0;->o:Landroid/graphics/drawable/Drawable;

    :goto_22
    invoke-virtual {v3, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    goto :goto_29

    :cond_26
    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_29
    :goto_29
    and-int/lit8 v1, v0, 0x3

    if-eqz v1, :cond_30

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->v()V

    :cond_30
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_49

    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_43

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->i:Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    goto :goto_49

    :cond_43
    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    :cond_49
    :goto_49
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_5c

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->c:Landroid/view/View;

    if-eqz v0, :cond_5c

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_59

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_59
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_5c
    return-void
.end method

.method public final j(Ljava/lang/CharSequence;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->i:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_d

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method

.method public final k(IJ)Lt0/p0;
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-static {v0}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object v0

    if-nez p1, :cond_b

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {v0, v1}, Lt0/p0;->a(F)V

    invoke-virtual {v0, p2, p3}, Lt0/p0;->c(J)V

    new-instance p2, Landroidx/appcompat/widget/v0$a;

    invoke-direct {p2, p0, p1}, Landroidx/appcompat/widget/v0$a;-><init>(Landroidx/appcompat/widget/v0;I)V

    invoke-virtual {v0, p2}, Lt0/p0;->d(Lt0/q0;)V

    return-object v0
.end method

.method public final l()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0803bc

    invoke-static {v2, v1}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Landroidx/appcompat/widget/v0;->f:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_1e

    if-eqz v1, :cond_18

    goto :goto_1a

    :cond_18
    iget-object v1, p0, Landroidx/appcompat/widget/v0;->o:Landroid/graphics/drawable/Drawable;

    :goto_1a
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_1e
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final m()V
    .registers 3

    const-string v0, "ToolbarWidgetWrapper"

    const-string v1, "Progress display unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final n(Z)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setCollapsible(Z)V

    return-void
.end method

.method public final o()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_1c

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Landroidx/appcompat/widget/ActionMenuPresenter;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->j()Z

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuPresenter;->t:Landroidx/appcompat/widget/ActionMenuPresenter$a;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/l;->b()Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v0, v0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    invoke-interface {v0}, Landroidx/appcompat/view/menu/p;->dismiss()V

    :cond_1c
    return-void
.end method

.method public final p()V
    .registers 1

    return-void
.end method

.method public final q(I)V
    .registers 3

    if-eqz p1, :cond_d

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iput-object p1, p0, Landroidx/appcompat/widget/v0;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->v()V

    return-void
.end method

.method public final r(I)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final s()I
    .registers 2

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    return v0
.end method

.method public final setIcon(I)V
    .registers 3

    if-eqz p1, :cond_d

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/v0;->setIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v0;->v()V

    return-void
.end method

.method public final setTitle(Ljava/lang/CharSequence;)V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/widget/v0;->g:Z

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Landroidx/appcompat/widget/v0;->g:Z

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lt0/i0;->r(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_1b
    return-void
.end method

.method public final setWindowCallback(Landroid/view/Window$Callback;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->k:Landroid/view/Window$Callback;

    return-void
.end method

.method public final setWindowTitle(Ljava/lang/CharSequence;)V
    .registers 4

    iget-boolean v0, p0, Landroidx/appcompat/widget/v0;->g:Z

    if-nez v0, :cond_1c

    iput-object p1, p0, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1c

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Landroidx/appcompat/widget/v0;->g:Z

    if-eqz v1, :cond_1c

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lt0/i0;->r(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_1c
    return-void
.end method

.method public final t()V
    .registers 3

    const-string v0, "ToolbarWidgetWrapper"

    const-string v1, "Progress display unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final u()V
    .registers 3

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->j:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    iget-object v1, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    if-eqz v0, :cond_16

    iget v0, p0, Landroidx/appcompat/widget/v0;->n:I

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/Toolbar;->setNavigationContentDescription(I)V

    return-void

    :cond_16
    iget-object v0, p0, Landroidx/appcompat/widget/v0;->j:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/Toolbar;->setNavigationContentDescription(Ljava/lang/CharSequence;)V

    :cond_1b
    return-void
.end method

.method public final v()V
    .registers 3

    iget v0, p0, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_15

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroidx/appcompat/widget/v0;->e:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_f

    goto :goto_16

    :cond_f
    iget-object v0, p0, Landroidx/appcompat/widget/v0;->d:Landroid/graphics/drawable/Drawable;

    goto :goto_16

    :cond_12
    iget-object v0, p0, Landroidx/appcompat/widget/v0;->d:Landroid/graphics/drawable/Drawable;

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    iget-object v1, p0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/Toolbar;->setLogo(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class androidx.appcompat.widget.v0.a (androidx.appcompat.widget.v0$a)
.class public final Landroidx/appcompat/widget/v0$a;
.super Lag/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public a:Z

.field public final synthetic b:I

.field public final synthetic c:Landroidx/appcompat/widget/v0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/v0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/v0$a;->c:Landroidx/appcompat/widget/v0;

    iput p2, p0, Landroidx/appcompat/widget/v0$a;->b:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/appcompat/widget/v0$a;->a:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/v0$a;->c:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final b()V
    .registers 3

    iget-boolean v0, p0, Landroidx/appcompat/widget/v0$a;->a:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Landroidx/appcompat/widget/v0$a;->c:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget v1, p0, Landroidx/appcompat/widget/v0$a;->b:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_d
    return-void
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/widget/v0$a;->a:Z

    return-void
.end method
