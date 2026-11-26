###### Class pg.c (pg.c)
.class public final Lpg/c;
.super Ljava/lang/Object;

# interfaces
.implements Le5/g;


# instance fields
.field public volatile b:J

.field public c:I

.field public d:[B

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:Ljava/nio/ByteBuffer;

.field public j:Z

.field public k:[B


# virtual methods
.method public final a()Ljava/nio/ByteBuffer;
    .registers 3

    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    sget-object v1, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public final b(Ljava/nio/ByteBuffer;)V
    .registers 12

    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-wide v0, p0, Lpg/c;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_12b

    iget v2, p0, Lpg/c;->c:I

    if-gtz v2, :cond_15

    goto/16 :goto_12b

    :cond_15
    if-lez v4, :cond_d8

    iget-object v3, p0, Lpg/c;->d:[B

    if-nez v3, :cond_44

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    if-ge v1, v0, :cond_36

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    goto :goto_3b

    :cond_36
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_3b
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void

    :cond_44
    int-to-long v4, v2

    mul-long v4, v4, v0

    long-to-int v0, v4

    array-length v1, v3

    if-le v0, v1, :cond_4c

    move v0, v1

    :cond_4c
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    iget v2, p0, Lpg/c;->g:I

    const/4 v4, 0x0

    if-ge v2, v0, :cond_76

    sub-int/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lpg/c;->k:[B

    array-length v1, v1

    if-ge v1, v0, :cond_63

    new-array v1, v0, [B

    iput-object v1, p0, Lpg/c;->k:[B

    :cond_63
    iget-object v1, p0, Lpg/c;->k:[B

    invoke-virtual {p1, v1, v4, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v3, v1, v0}, Lpg/c;->e([B[BI)V

    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_76

    sget-object p1, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    return-void

    :cond_76
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    if-ge v1, v0, :cond_91

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    goto :goto_96

    :cond_91
    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_96
    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lpg/c;->k:[B

    array-length v2, v2

    if-ge v2, v0, :cond_a1

    new-array v2, v0, [B

    iput-object v2, p0, Lpg/c;->k:[B

    :cond_a1
    iget-object v2, p0, Lpg/c;->k:[B

    iget v5, p0, Lpg/c;->g:I

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x0

    :goto_aa
    if-lez v5, :cond_c3

    array-length v7, v3

    iget v8, p0, Lpg/c;->f:I

    sub-int/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    iget v8, p0, Lpg/c;->f:I

    invoke-static {v3, v8, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v8, p0, Lpg/c;->f:I

    add-int/2addr v8, v7

    array-length v9, v3

    rem-int/2addr v8, v9

    iput v8, p0, Lpg/c;->f:I

    add-int/2addr v6, v7

    sub-int/2addr v5, v7

    goto :goto_aa

    :cond_c3
    :goto_c3
    if-ge v6, v0, :cond_cb

    add-int/lit8 v5, v6, 0x1

    aput-byte v4, v2, v6

    move v6, v5

    goto :goto_c3

    :cond_cb
    invoke-virtual {v1, v2, v4, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v2, v4, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v3, v2, v0}, Lpg/c;->e([B[BI)V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void

    :cond_d8
    neg-long v0, v0

    int-to-long v2, v2

    mul-long v2, v2, v0

    long-to-int v0, v2

    iget v1, p0, Lpg/c;->h:I

    if-ge v1, v0, :cond_102

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v1, p0, Lpg/c;->h:I

    add-int/2addr v1, v0

    iput v1, p0, Lpg/c;->h:I

    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_102

    sget-object p1, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    return-void

    :cond_102
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    if-ge v1, v0, :cond_11d

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    goto :goto_122

    :cond_11d
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_122
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void

    :cond_12b
    :goto_12b
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    if-ge v1, v0, :cond_146

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    goto :goto_14b

    :cond_146
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_14b
    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method

.method public final c(Le5/g$a;)Le5/g$a;
    .registers 4

    iget v0, p1, Le5/g$a;->d:I

    if-lez v0, :cond_d

    iget v1, p1, Le5/g$a;->a:I

    if-lez v1, :cond_d

    mul-int v1, v1, v0

    div-int/lit16 v1, v1, 0x3e8

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    iput v1, p0, Lpg/c;->c:I

    if-lez v1, :cond_1f

    mul-int/lit16 v1, v1, 0x1388

    iget-object v0, p0, Lpg/c;->d:[B

    if-eqz v0, :cond_1b

    array-length v0, v0

    if-ge v0, v1, :cond_1f

    :cond_1b
    new-array v0, v1, [B

    iput-object v0, p0, Lpg/c;->d:[B

    :cond_1f
    return-object p1
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lpg/c;->j:Z

    return-void
.end method

.method public final e([B[BI)V
    .registers 9

    const/4 v0, 0x0

    move v1, p3

    :goto_2
    if-lez v1, :cond_1b

    array-length v2, p1

    iget v3, p0, Lpg/c;->e:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v3, p0, Lpg/c;->e:I

    invoke-static {p2, v0, p1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Lpg/c;->e:I

    add-int/2addr v3, v2

    array-length v4, p1

    rem-int/2addr v3, v4

    iput v3, p0, Lpg/c;->e:I

    add-int/2addr v0, v2

    sub-int/2addr v1, v2

    goto :goto_2

    :cond_1b
    iget p2, p0, Lpg/c;->g:I

    add-int/2addr p2, p3

    array-length p1, p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lpg/c;->g:I

    return-void
.end method

.method public final flush()V
    .registers 2

    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lpg/c;->j:Z

    iput v0, p0, Lpg/c;->e:I

    iput v0, p0, Lpg/c;->f:I

    iput v0, p0, Lpg/c;->g:I

    iput v0, p0, Lpg/c;->h:I

    return-void
.end method

.method public final isActive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final isEnded()Z
    .registers 3

    iget-boolean v0, p0, Lpg/c;->j:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lpg/c;->i:Ljava/nio/ByteBuffer;

    sget-object v1, Le5/g;->a:Ljava/nio/ByteBuffer;

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final reset()V
    .registers 3

    invoke-virtual {p0}, Lpg/c;->flush()V

    sget-object v0, Le5/g$a;->e:Le5/g$a;

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/c;->d:[B

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lpg/c;->k:[B

    iput v0, p0, Lpg/c;->c:I

    return-void
.end method
