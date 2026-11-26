###### Class se.a (se.a)
.class public final Lse/a;
.super La8/d;


# direct methods
.method public static s(I[B)Lse/c;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    aget-byte v0, p1, p0

    if-nez v0, :cond_16

    add-int/lit8 p0, p0, 0x1

    aget-byte p0, p1, p0

    and-int/lit16 p1, p0, 0xff

    const/16 v0, 0x10

    if-ge p1, v0, :cond_16

    new-instance p1, Lse/c;

    invoke-direct {p1}, Lse/c;-><init>()V

    iput p0, p1, Lse/c;->a:I

    return-object p1

    :cond_16
    new-instance p0, Lqe/y;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method public static t(Ljava/io/InputStream;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_38

    and-int/lit8 v2, v0, 0x7f

    int-to-long v2, v2

    const/4 v4, 0x0

    :goto_b
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_37

    add-int/lit8 v4, v4, 0x1

    const/16 v0, 0x9

    if-ge v4, v0, :cond_31

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eq v0, v1, :cond_2b

    if-eqz v0, :cond_25

    and-int/lit8 v5, v0, 0x7f

    int-to-long v5, v5

    mul-int/lit8 v7, v4, 0x7

    shl-long/2addr v5, v7

    or-long/2addr v2, v5

    goto :goto_b

    :cond_25
    new-instance p0, Lqe/f;

    invoke-direct {p0}, Lqe/f;-><init>()V

    throw p0

    :cond_2b
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_31
    new-instance p0, Lqe/f;

    invoke-direct {p0}, Lqe/f;-><init>()V

    throw p0

    :cond_37
    return-wide v2

    :cond_38
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static u(II[BI)Z
    .registers 8

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    invoke-virtual {v0, p2, p0, p1}, Ljava/util/zip/CRC32;->update([BII)V

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_e
    const/4 v2, 0x4

    if-ge v1, v2, :cond_21

    mul-int/lit8 v2, v1, 0x8

    ushr-long v2, p0, v2

    long-to-int v3, v2

    int-to-byte v2, v3

    add-int v3, p3, v1

    aget-byte v3, p2, v3

    if-eq v2, v3, :cond_1e

    return v0

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_21
    const/4 p0, 0x1

    return p0
.end method
