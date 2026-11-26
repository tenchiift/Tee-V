###### Class h9.b (h9.b)
.class public final Lh9/b;
.super Lh9/e;


# virtual methods
.method public final b(Z)Z
    .registers 2

    invoke-super {p0, p1}, Lh9/e;->b(Z)Z

    const/4 p1, 0x0

    throw p1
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

.method public final jumpToCurrentState()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onLevelChange(I)Z
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
