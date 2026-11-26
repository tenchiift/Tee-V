###### Class m3.c (m3.c)
.class public final Lm3/c;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Landroid/graphics/Bitmap$Config;)Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    invoke-static {}, Landroidx/appcompat/app/t;->d()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    if-ne p0, v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static final b(Li3/a;Li3/f;)I
    .registers 3

    instance-of v0, p0, Li3/a$a;

    if-eqz v0, :cond_9

    check-cast p0, Li3/a$a;

    iget p0, p0, Li3/a$a;->a:I

    return p0

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p1, 0x1

    if-ne p0, p1, :cond_16

    const p0, 0x7fffffff

    return p0

    :cond_16
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1c
    const/high16 p0, -0x80000000

    return p0
.end method
