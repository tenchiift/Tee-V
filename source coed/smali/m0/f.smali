###### Class m0.f (m0.f)
.class public final Lm0/f;
.super Lm0/e;


# static fields
.field public static h:Ljava/lang/reflect/Method;


# direct methods
.method public static f()V
    .registers 3

    sget-object v0, Lm0/f;->h:Ljava/lang/reflect/Method;

    if-nez v0, :cond_18

    :try_start_4
    const-class v0, Landroid/graphics/drawable/Drawable;

    const-string v1, "isProjected"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lm0/f;->h:Ljava/lang/reflect/Method;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    const-string v1, "WrappedDrawableApi21"

    const-string v2, "Failed to retrieve Drawable#isProjected() method"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_18
    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-nez v1, :cond_1b

    instance-of v1, v0, Landroid/graphics/drawable/DrawableContainer;

    if-nez v1, :cond_1b

    instance-of v1, v0, Landroid/graphics/drawable/InsetDrawable;

    if-nez v1, :cond_1b

    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_1a

    goto :goto_1b

    :cond_1a
    return v2

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    return v0

    :cond_1d
    return v2
.end method

.method public final getDirtyBounds()Landroid/graphics/Rect;
    .registers 2

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getDirtyBounds()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public final getOutline(Landroid/graphics/Outline;)V
    .registers 3

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    return-void
.end method

.method public final isProjected()Z
    .registers 4

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1c

    sget-object v1, Lm0/f;->h:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1c

    const/4 v2, 0x0

    :try_start_9
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    return v0

    :catch_14
    move-exception v0

    const-string v1, "WrappedDrawableApi21"

    const-string v2, "Error calling Drawable#isProjected() method"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public final setHotspot(FF)V
    .registers 4

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V

    return-void
.end method

.method public final setHotspotBounds(IIII)V
    .registers 6

    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V

    return-void
.end method

.method public final setState([I)Z
    .registers 2

    invoke-super {p0, p1}, Lm0/e;->setState([I)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final setTint(I)V
    .registers 3

    invoke-virtual {p0}, Lm0/f;->c()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-super {p0, p1}, Lm0/e;->setTint(I)V

    return-void

    :cond_a
    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    return-void
.end method

.method public final setTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    invoke-virtual {p0}, Lm0/f;->c()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-super {p0, p1}, Lm0/e;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_a
    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public final setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 3

    invoke-virtual {p0}, Lm0/f;->c()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-super {p0, p1}, Lm0/e;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    return-void

    :cond_a
    iget-object v0, p0, Lm0/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    return-void
.end method
