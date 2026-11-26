###### Class androidx.mediarouter.app.q (androidx.mediarouter.app.q)
.class public final Landroidx/mediarouter/app/q;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Z)Landroid/view/ContextThemeWrapper;
    .registers 3

    if-nez p1, :cond_6

    const p1, 0x7f0401ea

    goto :goto_9

    :cond_6
    const p1, 0x7f040032

    :goto_9
    invoke-static {p1, p0}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result p1

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-direct {v0, p0, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    const p0, 0x7f040442

    invoke-static {p0, v0}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result p0

    if-eqz p0, :cond_25

    new-instance p0, Landroid/view/ContextThemeWrapper;

    invoke-static {v0}, Landroidx/mediarouter/app/q;->e(Landroid/content/Context;)I

    move-result p1

    invoke-direct {p0, v0, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    return-object p0

    :cond_25
    return-object v0
.end method

.method public static b(Landroid/content/Context;)I
    .registers 6

    const v0, 0x7f040166

    invoke-static {v0, p0}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result p0

    const/4 v0, -0x1

    invoke-static {v0, p0}, Ll0/a;->d(II)D

    move-result-wide v1

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    cmpl-double p0, v1, v3

    if-ltz p0, :cond_13

    return v0

    :cond_13
    const/high16 p0, -0x22000000

    return p0
.end method

.method public static c(Landroid/content/Context;)F
    .registers 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x1010033

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_18

    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    move-result p0

    return p0

    :cond_18
    const/high16 p0, 0x3f000000    # 0.5f

    return p0
.end method

.method public static d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 4

    filled-new-array {p0}, [I

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {p1}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_21

    const v1, 0x7f060448

    invoke-static {v1, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_21
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public static e(Landroid/content/Context;)I
    .registers 3

    invoke-static {p0}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, -0x22000000

    if-eqz v0, :cond_16

    invoke-static {p0}, Landroidx/mediarouter/app/q;->b(Landroid/content/Context;)I

    move-result p0

    if-ne p0, v1, :cond_12

    const p0, 0x7f140472

    return p0

    :cond_12
    const p0, 0x7f140473

    return p0

    :cond_16
    invoke-static {p0}, Landroidx/mediarouter/app/q;->b(Landroid/content/Context;)I

    move-result p0

    if-ne p0, v1, :cond_20

    const p0, 0x7f140474

    return p0

    :cond_20
    const p0, 0x7f140471

    return p0
.end method

.method public static f(ILandroid/content/Context;)I
    .registers 5

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p0, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_1c

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    return p0

    :cond_1c
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0
.end method

.method public static g(ILandroid/content/Context;)I
    .registers 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, p0, v0, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_13

    iget p0, v0, Landroid/util/TypedValue;->resourceId:I

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x7f04034d

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_18

    iget p0, v0, Landroid/util/TypedValue;->data:I

    if-eqz p0, :cond_18

    return v2

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public static i(Landroid/content/Context;Landroid/widget/ProgressBar;)V
    .registers 3

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->isIndeterminate()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p0}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    const v0, 0x7f060440

    goto :goto_14

    :cond_11
    const v0, 0x7f06043f

    :goto_14
    invoke-static {v0, p0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p0

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p0, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method
