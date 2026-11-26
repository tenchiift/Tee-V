###### Class ye.a (ye.a)
.class public final Lye/a;
.super Ljava/lang/Object;

# interfaces
.implements Lye/f;


# instance fields
.field public a:I


# virtual methods
.method public final a(I[BI)I
    .registers 10

    add-int/2addr p3, p1

    add-int/lit8 p3, p3, -0x4

    move v0, p1

    :goto_4
    if-gt v0, p3, :cond_6a

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p2, v1

    and-int/lit16 v2, v1, 0xfc

    const/16 v3, 0x94

    if-ne v2, v3, :cond_27

    invoke-static {v0, p2}, Lcd/q0;->d(I[B)I

    move-result v1

    iget v2, p0, Lye/a;->a:I

    add-int/2addr v2, v0

    sub-int/2addr v2, p1

    ushr-int/lit8 v2, v2, 0x2

    neg-int v2, v2

    add-int/2addr v1, v2

    const v2, 0x3ffffff

    and-int/2addr v1, v2

    const/high16 v2, -0x6c000000

    or-int/2addr v1, v2

    invoke-static {v0, p2, v1}, Lcd/q0;->j(I[BI)V

    goto :goto_67

    :cond_27
    and-int/lit16 v1, v1, 0x9f

    const/16 v2, 0x90

    if-ne v1, v2, :cond_67

    invoke-static {v0, p2}, Lcd/q0;->d(I[B)I

    move-result v1

    ushr-int/lit8 v2, v1, 0x1d

    and-int/lit8 v2, v2, 0x3

    ushr-int/lit8 v3, v1, 0x3

    const v4, 0x1ffffc

    and-int/2addr v3, v4

    or-int/2addr v2, v3

    const/high16 v3, 0x20000

    add-int v4, v2, v3

    const/high16 v5, 0x1c0000

    and-int/2addr v4, v5

    if-eqz v4, :cond_46

    goto :goto_67

    :cond_46
    iget v4, p0, Lye/a;->a:I

    add-int/2addr v4, v0

    sub-int/2addr v4, p1

    ushr-int/lit8 v4, v4, 0xc

    neg-int v4, v4

    add-int/2addr v2, v4

    const v4, -0x6fffffe1

    and-int/2addr v1, v4

    and-int/lit8 v4, v2, 0x3

    shl-int/lit8 v4, v4, 0x1d

    or-int/2addr v1, v4

    const v4, 0x3fffc

    and-int/2addr v4, v2

    shl-int/lit8 v4, v4, 0x3

    or-int/2addr v1, v4

    and-int/2addr v2, v3

    neg-int v2, v2

    const/high16 v3, 0xe00000

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    invoke-static {v0, p2, v1}, Lcd/q0;->j(I[BI)V

    :cond_67
    :goto_67
    add-int/lit8 v0, v0, 0x4

    goto :goto_4

    :cond_6a
    sub-int/2addr v0, p1

    iget p1, p0, Lye/a;->a:I

    add-int/2addr p1, v0

    iput p1, p0, Lye/a;->a:I

    return v0
.end method
