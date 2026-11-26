###### Class h9.g (h9.g)
.class public final Lh9/g;
.super Lh9/e;


# virtual methods
.method public final b(Z)Z
    .registers 5

    invoke-super {p0, p1}, Lh9/e;->b(Z)Z

    move-result v0

    invoke-virtual {p0}, Lh9/e;->isRunning()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    if-eqz p1, :cond_15

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x16

    if-le p1, v1, :cond_14

    goto :goto_15

    :cond_14
    throw v2

    :cond_15
    :goto_15
    return v0

    :cond_16
    throw v2
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 4

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_1f

    :cond_18
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    throw v0

    :cond_1f
    :goto_1f
    return-void
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final getIntrinsicWidth()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method
