###### Class c7.h (c7.h)
.class public final Lc7/h;
.super Lc7/e;


# instance fields
.field public e:Lc7/l;

.field public f:[B

.field public g:I

.field public h:I


# virtual methods
.method public final close()V
    .registers 3

    iget-object v0, p0, Lc7/h;->f:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iput-object v1, p0, Lc7/h;->f:[B

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_a
    iput-object v1, p0, Lc7/h;->e:Lc7/l;

    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/h;->e:Lc7/l;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lc7/l;->a:Landroid/net/Uri;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lc7/e;->s(Lc7/l;)V

    iput-object p1, p0, Lc7/h;->e:Lc7/l;

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    iget-wide v1, p1, Lc7/l;->f:J

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "data"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unsupported scheme: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Ld7/a;->a(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v3

    sget v4, Ld7/j0;->a:I

    const/4 v4, -0x1

    const-string v5, ","

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-ne v4, v5, :cond_9d

    aget-object v0, v3, v6

    aget-object v3, v3, v7

    const-string v4, ";base64"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_58

    :try_start_44
    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    iput-object v3, p0, Lc7/h;->f:[B
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_44 .. :try_end_4a} :catch_4b

    goto :goto_6a

    :catch_4b
    move-exception p1

    const-string v1, "Error while parsing Base64 encoded string: "

    invoke-static {v1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lc5/c1;

    invoke-direct {v1, v0, p1, v6, v7}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    throw v1

    :cond_58
    sget-object v3, Lp9/c;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Lc7/h;->f:[B

    :goto_6a
    iget-wide v3, p1, Lc7/l;->e:J

    iget-object v0, p0, Lc7/h;->f:[B

    array-length v5, v0

    int-to-long v5, v5

    cmp-long v7, v3, v5

    if-gtz v7, :cond_93

    long-to-int v4, v3

    iput v4, p0, Lc7/h;->g:I

    array-length v0, v0

    sub-int/2addr v0, v4

    iput v0, p0, Lc7/h;->h:I

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_89

    int-to-long v3, v0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v0, v3

    iput v0, p0, Lc7/h;->h:I

    :cond_89
    invoke-virtual {p0, p1}, Lc7/e;->t(Lc7/l;)V

    if-eqz v5, :cond_8f

    return-wide v1

    :cond_8f
    iget p1, p0, Lc7/h;->h:I

    int-to-long v0, p1

    return-wide v0

    :cond_93
    iput-object v8, p0, Lc7/h;->f:[B

    new-instance p1, Lc7/j;

    const/16 v0, 0x7d8

    invoke-direct {p1, v0}, Lc7/j;-><init>(I)V

    throw p1

    :cond_9d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected URI format: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lc5/c1;

    invoke-direct {v0, p1, v8, v6, v7}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    throw v0
.end method

.method public final read([BII)I
    .registers 6

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget v0, p0, Lc7/h;->h:I

    if-nez v0, :cond_a

    const/4 p1, -0x1

    return p1

    :cond_a
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v0, p0, Lc7/h;->f:[B

    sget v1, Ld7/j0;->a:I

    iget v1, p0, Lc7/h;->g:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lc7/h;->g:I

    add-int/2addr p1, p3

    iput p1, p0, Lc7/h;->g:I

    iget p1, p0, Lc7/h;->h:I

    sub-int/2addr p1, p3

    iput p1, p0, Lc7/h;->h:I

    invoke-virtual {p0, p3}, Lc7/e;->q(I)V

    return p3
.end method
