###### Class m3.i (m3.i)
.class public final Lm3/i;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Li3/a;Li3/f;)F
    .registers 3

    instance-of v0, p0, Li3/a$a;

    if-eqz v0, :cond_a

    check-cast p0, Li3/a$a;

    iget p0, p0, Li3/a$a;->a:I

    int-to-float p0, p0

    return p0

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p1, 0x1

    if-ne p0, p1, :cond_17

    const p0, 0x7f7fffff    # Float.MAX_VALUE

    return p0

    :cond_17
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1d
    const/4 p0, 0x1

    return p0
.end method

.method public static final b(Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap$Config;
    .registers 3

    if-eqz p0, :cond_10

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_f

    invoke-static {}, Landroidx/appcompat/app/t;->d()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    if-ne p0, v0, :cond_f

    goto :goto_10

    :cond_f
    return-object p0

    :cond_10
    :goto_10
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    return-object p0
.end method
