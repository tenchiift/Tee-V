###### Class ye.b (ye.b)
.class public final Lye/b;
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
    if-gt v0, p3, :cond_3f

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xeb

    if-ne v1, v2, :cond_3c

    add-int/lit8 v1, v0, 0x2

    aget-byte v2, p2, v1

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    add-int/lit8 v3, v0, 0x1

    aget-byte v4, p2, v3

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    aget-byte v4, p2, v0

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v2, v4

    shl-int/lit8 v2, v2, 0x2

    iget v4, p0, Lye/b;->a:I

    add-int/2addr v4, v0

    sub-int/2addr v4, p1

    sub-int/2addr v2, v4

    ushr-int/lit8 v4, v2, 0x2

    ushr-int/lit8 v5, v2, 0x12

    int-to-byte v5, v5

    aput-byte v5, p2, v1

    ushr-int/lit8 v1, v2, 0xa

    int-to-byte v1, v1

    aput-byte v1, p2, v3

    int-to-byte v1, v4

    aput-byte v1, p2, v0

    :cond_3c
    add-int/lit8 v0, v0, 0x4

    goto :goto_4

    :cond_3f
    sub-int/2addr v0, p1

    iget p1, p0, Lye/b;->a:I

    add-int/2addr p1, v0

    iput p1, p0, Lye/b;->a:I

    return v0
.end method
