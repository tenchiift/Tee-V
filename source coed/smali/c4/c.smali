###### Class c4.c (c4.c)
.class public final Lc4/c;
.super Ljava/lang/Object;

# interfaces
.implements Lye/f;


# instance fields
.field public a:I


# virtual methods
.method public a(I[BI)I
    .registers 7

    add-int/2addr p3, p1

    add-int/lit8 p3, p3, -0x4

    move v0, p1

    :goto_4
    if-gt v0, p3, :cond_2f

    aget-byte v1, p2, v0

    and-int/lit16 v1, v1, 0xfc

    const/16 v2, 0x48

    if-ne v1, v2, :cond_2c

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p2, v1

    and-int/lit8 v1, v1, 0x3

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2c

    invoke-static {v0, p2}, Lcd/q0;->c(I[B)I

    move-result v1

    iget v2, p0, Lc4/c;->a:I

    add-int/2addr v2, v0

    sub-int/2addr v2, p1

    neg-int v2, v2

    add-int/2addr v1, v2

    const v2, 0x3fffffc

    and-int/2addr v1, v2

    const v2, 0x48000001

    or-int/2addr v1, v2

    invoke-static {v0, p2, v1}, Lcd/q0;->i(I[BI)V

    :cond_2c
    add-int/lit8 v0, v0, 0x4

    goto :goto_4

    :cond_2f
    sub-int/2addr v0, p1

    iget p1, p0, Lc4/c;->a:I

    add-int/2addr p1, v0

    iput p1, p0, Lc4/c;->a:I

    return v0
.end method
