###### Class m3.l (m3.l)
.class public final Lm3/l;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$Config;Li3/g;Li3/f;Z)Landroid/graphics/Bitmap;
    .registers 10

    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_58

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    if-eqz p1, :cond_1a

    invoke-static {p1}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_1a

    :cond_18
    move-object v2, p1

    goto :goto_1c

    :cond_1a
    :goto_1a
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_1c
    if-ne v1, v2, :cond_58

    if-eqz p4, :cond_21

    goto :goto_57

    :cond_21
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Li3/g;->c:Li3/g;

    invoke-static {p2, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    goto :goto_3c

    :cond_36
    iget-object v3, p2, Li3/g;->a:Li3/a;

    invoke-static {v3, p3}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result v3

    :goto_3c
    invoke-static {p2, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    goto :goto_4d

    :cond_47
    iget-object v2, p2, Li3/g;->b:Li3/a;

    invoke-static {v2, p3}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result v2

    :goto_4d
    invoke-static {p4, v1, v3, v2, p3}, La4/c;->g(IIIILi3/f;)D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpg-double p4, v1, v3

    if-nez p4, :cond_58

    :goto_57
    return-object v0

    :cond_58
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    sget-object p4, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    instance-of p4, p0, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v0, 0x0

    if-eqz p4, :cond_67

    move-object v1, p0

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_68

    :cond_67
    move-object v1, v0

    :goto_68
    if-eqz v1, :cond_75

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_75

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    goto :goto_79

    :cond_75
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    :goto_79
    const/16 v2, 0x200

    if-lez v1, :cond_7e

    goto :goto_80

    :cond_7e
    const/16 v1, 0x200

    :goto_80
    if-eqz p4, :cond_85

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    :cond_85
    if-eqz v0, :cond_92

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p4

    if-eqz p4, :cond_92

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    goto :goto_96

    :cond_92
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p4

    :goto_96
    if-lez p4, :cond_99

    move v2, p4

    :cond_99
    sget-object p4, Li3/g;->c:Li3/g;

    invoke-static {p2, p4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    move v0, v1

    goto :goto_a9

    :cond_a3
    iget-object v0, p2, Li3/g;->a:Li3/a;

    invoke-static {v0, p3}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result v0

    :goto_a9
    invoke-static {p2, p4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_b1

    move p2, v2

    goto :goto_b7

    :cond_b1
    iget-object p2, p2, Li3/g;->b:Li3/a;

    invoke-static {p2, p3}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result p2

    :goto_b7
    invoke-static {v1, v2, v0, p2, p3}, La4/c;->g(IIIILi3/f;)D

    move-result-wide p2

    int-to-double v0, v1

    mul-double v0, v0, p2

    invoke-static {v0, v1}, La4/b;->l(D)I

    move-result p4

    int-to-double v0, v2

    mul-double p2, p2, v0

    invoke-static {p2, p3}, La4/b;->l(D)I

    move-result p2

    if-eqz p1, :cond_d1

    invoke-static {p1}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result p3

    if-eqz p3, :cond_d3

    :cond_d1
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_d3
    invoke-static {p4, p2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    iget v0, p3, Landroid/graphics/Rect;->left:I

    iget v1, p3, Landroid/graphics/Rect;->top:I

    iget v2, p3, Landroid/graphics/Rect;->right:I

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, p4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0, v0, v1, v2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object p1
.end method
