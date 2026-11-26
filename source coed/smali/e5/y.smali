###### Class e5.y (e5.y)
.class public final Le5/y;
.super Le5/q;


# virtual methods
.method public final b(Ljava/nio/ByteBuffer;)V
    .registers 11

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v1

    sub-int v2, v1, v0

    iget-object v3, p0, Le5/q;->b:Le5/g$a;

    iget v3, v3, Le5/g$a;->c:I

    const/high16 v4, 0x30000000

    const/high16 v5, 0x20000000

    const/high16 v6, 0x10000000

    const/4 v7, 0x4

    const/4 v8, 0x3

    if-eq v3, v8, :cond_29

    if-eq v3, v7, :cond_2c

    if-eq v3, v6, :cond_2e

    if-eq v3, v5, :cond_27

    if-ne v3, v4, :cond_21

    goto :goto_2c

    :cond_21
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_27
    div-int/lit8 v2, v2, 0x3

    :cond_29
    mul-int/lit8 v2, v2, 0x2

    goto :goto_2e

    :cond_2c
    :goto_2c
    div-int/lit8 v2, v2, 0x2

    :cond_2e
    :goto_2e
    invoke-virtual {p0, v2}, Le5/q;->i(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Le5/q;->b:Le5/g$a;

    iget v3, v3, Le5/g$a;->c:I

    if-eq v3, v8, :cond_af

    if-eq v3, v7, :cond_89

    if-eq v3, v6, :cond_74

    if-eq v3, v5, :cond_5d

    if-ne v3, v4, :cond_57

    :goto_40
    if-ge v0, v1, :cond_c4

    add-int/lit8 v3, v0, 0x2

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v0, 0x3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x4

    goto :goto_40

    :cond_57
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_5d
    :goto_5d
    if-ge v0, v1, :cond_c4

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v0, 0x2

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x3

    goto :goto_5d

    :cond_74
    :goto_74
    if-ge v0, v1, :cond_c4

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x2

    goto :goto_74

    :cond_89
    :goto_89
    if-ge v0, v1, :cond_c4

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v3

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v4, v5}, Ld7/j0;->j(FFF)F

    move-result v3

    const v4, 0x46fffe00    # 32767.0f

    mul-float v3, v3, v4

    float-to-int v3, v3

    int-to-short v3, v3

    and-int/lit16 v4, v3, 0xff

    int-to-byte v4, v4

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x4

    goto :goto_89

    :cond_af
    :goto_af
    if-ge v0, v1, :cond_c4

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v3, v3, -0x80

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_af

    :cond_c4
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method

.method public final e(Le5/g$a;)Le5/g$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation

    iget v0, p1, Le5/g$a;->c:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v1, :cond_1e

    if-eq v0, v2, :cond_1e

    const/high16 v1, 0x10000000

    if-eq v0, v1, :cond_1e

    const/high16 v1, 0x20000000

    if-eq v0, v1, :cond_1e

    const/high16 v1, 0x30000000

    if-eq v0, v1, :cond_1e

    const/4 v1, 0x4

    if-ne v0, v1, :cond_18

    goto :goto_1e

    :cond_18
    new-instance v0, Le5/g$b;

    invoke-direct {v0, p1}, Le5/g$b;-><init>(Le5/g$a;)V

    throw v0

    :cond_1e
    :goto_1e
    if-eq v0, v2, :cond_2a

    new-instance v0, Le5/g$a;

    iget v1, p1, Le5/g$a;->a:I

    iget p1, p1, Le5/g$a;->b:I

    invoke-direct {v0, v1, p1, v2}, Le5/g$a;-><init>(III)V

    return-object v0

    :cond_2a
    sget-object p1, Le5/g$a;->e:Le5/g$a;

    return-object p1
.end method
