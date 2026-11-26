###### Class nc.f (nc.f)
.class public final Lnc/f;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/io/Reader;Lpc/l;)V
    .registers 4

    instance-of v0, p0, Ljava/io/BufferedReader;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/io/BufferedReader;

    goto :goto_f

    :cond_7
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v1, 0x2000

    invoke-direct {v0, p0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object p0, v0

    :goto_f
    :try_start_f
    new-instance v0, Lnc/e;

    invoke-direct {v0, p0}, Lnc/e;-><init>(Ljava/io/BufferedReader;)V

    new-instance v1, Lwc/a;

    invoke-direct {v1, v0}, Lwc/a;-><init>(Lwc/h;)V

    invoke-virtual {v1}, Lwc/a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :catchall_2b
    move-exception p1

    goto :goto_33

    :cond_2d
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_2f
    .catchall {:try_start_f .. :try_end_2f} :catchall_2b

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void

    :goto_33
    :try_start_33
    throw p1
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_34

    :catchall_34
    move-exception v0

    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static b(Ld7/x;II)J
    .registers 10

    invoke-virtual {p0, p1}, Ld7/x;->A(I)V

    invoke-virtual {p0}, Ld7/x;->a()I

    move-result p1

    const/4 v0, 0x5

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-ge p1, v0, :cond_10

    return-wide v1

    :cond_10
    invoke-virtual {p0}, Ld7/x;->d()I

    move-result p1

    const/high16 v0, 0x800000

    and-int/2addr v0, p1

    if-eqz v0, :cond_1a

    return-wide v1

    :cond_1a
    const v0, 0x1fff00

    and-int/2addr v0, p1

    shr-int/lit8 v0, v0, 0x8

    if-eq v0, p2, :cond_23

    return-wide v1

    :cond_23
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_70

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result p1

    const/4 p2, 0x7

    if-lt p1, p2, :cond_70

    invoke-virtual {p0}, Ld7/x;->a()I

    move-result p1

    if-lt p1, p2, :cond_70

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result p1

    const/16 v0, 0x10

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_70

    const/4 p1, 0x6

    new-array v0, p1, [B

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Ld7/x;->c(I[BI)V

    aget-byte p0, v0, v1

    int-to-long p0, p0

    const-wide/16 v1, 0xff

    and-long/2addr p0, v1

    const/16 v3, 0x19

    shl-long/2addr p0, v3

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    int-to-long v4, v4

    and-long/2addr v4, v1

    const/16 v6, 0x11

    shl-long/2addr v4, v6

    or-long/2addr p0, v4

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    int-to-long v4, v4

    and-long/2addr v4, v1

    const/16 v6, 0x9

    shl-long/2addr v4, v6

    or-long/2addr p0, v4

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    int-to-long v4, v4

    and-long/2addr v4, v1

    shl-long v3, v4, v3

    or-long/2addr p0, v3

    const/4 v3, 0x4

    aget-byte v0, v0, v3

    int-to-long v3, v0

    and-long/2addr v1, v3

    shr-long v0, v1, p2

    or-long/2addr p0, v0

    return-wide p0

    :cond_70
    return-wide v1
.end method

.method public static final c(Ljava/io/Reader;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [C

    invoke-virtual {p0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    :goto_d
    if-ltz v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/Writer;->write([CII)V

    invoke-virtual {p0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    goto :goto_d

    :cond_18
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
