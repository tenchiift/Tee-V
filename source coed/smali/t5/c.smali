###### Class t5.c (t5.c)
.class public final Lt5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public a:Ll5/j;

.field public b:Lt5/h;

.field public c:Z


# virtual methods
.method public final a(Ll5/i;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "streamReader"
        }
        result = true
    .end annotation

    new-instance v0, Lt5/e;

    invoke-direct {v0}, Lt5/e;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lt5/e;->a(Ll5/i;Z)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_7f

    iget v2, v0, Lt5/e;->a:I

    const/4 v4, 0x2

    and-int/2addr v2, v4

    if-eq v2, v4, :cond_14

    goto :goto_7f

    :cond_14
    iget v0, v0, Lt5/e;->e:I

    const/16 v2, 0x8

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-instance v4, Ld7/x;

    invoke-direct {v4, v0}, Ld7/x;-><init>(I)V

    iget-object v5, v4, Ld7/x;->a:[B

    invoke-interface {p1, v3, v5, v0}, Ll5/i;->f(I[BI)V

    invoke-virtual {v4, v3}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->a()I

    move-result p1

    const/4 v0, 0x5

    if-lt p1, v0, :cond_4b

    invoke-virtual {v4}, Ld7/x;->q()I

    move-result p1

    const/16 v0, 0x7f

    if-ne p1, v0, :cond_4b

    invoke-virtual {v4}, Ld7/x;->r()J

    move-result-wide v5

    const-wide/32 v7, 0x464c4143

    cmp-long p1, v5, v7

    if-nez p1, :cond_4b

    new-instance p1, Lt5/b;

    invoke-direct {p1}, Lt5/h;-><init>()V

    iput-object p1, p0, Lt5/c;->b:Lt5/h;

    return v1

    :cond_4b
    invoke-virtual {v4, v3}, Ld7/x;->A(I)V

    :try_start_4e
    invoke-static {v1, v4, v1}, Ll5/x;->b(ILd7/x;Z)Z

    move-result p1
    :try_end_52
    .catch Lc5/c1; {:try_start_4e .. :try_end_52} :catch_53

    goto :goto_55

    :catch_53
    nop

    const/4 p1, 0x0

    :goto_55
    if-eqz p1, :cond_5f

    new-instance p1, Lt5/i;

    invoke-direct {p1}, Lt5/h;-><init>()V

    iput-object p1, p0, Lt5/c;->b:Lt5/h;

    goto :goto_7e

    :cond_5f
    invoke-virtual {v4, v3}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->a()I

    move-result p1

    if-ge p1, v2, :cond_6a

    const/4 p1, 0x0

    goto :goto_75

    :cond_6a
    new-array p1, v2, [B

    invoke-virtual {v4, v3, p1, v2}, Ld7/x;->c(I[BI)V

    sget-object v0, Lt5/g;->o:[B

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    :goto_75
    if-eqz p1, :cond_7f

    new-instance p1, Lt5/g;

    invoke-direct {p1}, Lt5/h;-><init>()V

    iput-object p1, p0, Lt5/c;->b:Lt5/h;

    :goto_7e
    return v1

    :cond_7f
    :goto_7f
    return v3
.end method

.method public final b(JJ)V
    .registers 11

    iget-object v0, p0, Lt5/c;->b:Lt5/h;

    if-eqz v0, :cond_44

    iget-object v1, v0, Lt5/h;->a:Lt5/d;

    iget-object v2, v1, Lt5/d;->a:Lt5/e;

    const/4 v3, 0x0

    iput v3, v2, Lt5/e;->a:I

    const-wide/16 v4, 0x0

    iput-wide v4, v2, Lt5/e;->b:J

    iput v3, v2, Lt5/e;->c:I

    iput v3, v2, Lt5/e;->d:I

    iput v3, v2, Lt5/e;->e:I

    iget-object v2, v1, Lt5/d;->b:Ld7/x;

    invoke-virtual {v2, v3}, Ld7/x;->x(I)V

    const/4 v2, -0x1

    iput v2, v1, Lt5/d;->c:I

    iput-boolean v3, v1, Lt5/d;->e:Z

    cmp-long v1, p1, v4

    if-nez v1, :cond_2b

    iget-boolean p1, v0, Lt5/h;->l:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lt5/h;->d(Z)V

    return-void

    :cond_2b
    iget p1, v0, Lt5/h;->h:I

    if-eqz p1, :cond_44

    iget p1, v0, Lt5/h;->i:I

    int-to-long p1, p1

    mul-long p1, p1, p3

    const-wide/32 p3, 0xf4240

    div-long/2addr p1, p3

    iput-wide p1, v0, Lt5/h;->e:J

    iget-object p3, v0, Lt5/h;->d:Lt5/f;

    sget p4, Ld7/j0;->a:I

    invoke-interface {p3, p1, p2}, Lt5/f;->c(J)V

    const/4 p1, 0x2

    iput p1, v0, Lt5/h;->h:I

    :cond_44
    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lt5/c;->a:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Lt5/c;->a(Ll5/i;)Z

    move-result p1
    :try_end_4
    .catch Lc5/c1; {:try_start_0 .. :try_end_4} :catch_5

    return p1

    :catch_5
    const/4 p1, 0x0

    return p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lt5/c;->a:Ll5/j;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v2, v0, Lt5/c;->b:Lt5/h;

    if-nez v2, :cond_1f

    invoke-virtual/range {p0 .. p1}, Lt5/c;->a(Ll5/i;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ll5/i;->d()V

    goto :goto_1f

    :cond_17
    const-string v1, "Failed to determine bitstream type"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_1f
    :goto_1f
    iget-boolean v2, v0, Lt5/c;->c:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_3d

    iget-object v2, v0, Lt5/c;->a:Ll5/j;

    invoke-interface {v2, v3, v4}, Ll5/j;->b(II)Ll5/w;

    move-result-object v2

    iget-object v5, v0, Lt5/c;->a:Ll5/j;

    invoke-interface {v5}, Ll5/j;->e()V

    iget-object v5, v0, Lt5/c;->b:Lt5/h;

    iget-object v6, v0, Lt5/c;->a:Ll5/j;

    iput-object v6, v5, Lt5/h;->c:Ll5/j;

    iput-object v2, v5, Lt5/h;->b:Ll5/w;

    invoke-virtual {v5, v4}, Lt5/h;->d(Z)V

    iput-boolean v4, v0, Lt5/c;->c:Z

    :cond_3d
    iget-object v8, v0, Lt5/c;->b:Lt5/h;

    iget-object v2, v8, Lt5/h;->a:Lt5/d;

    iget-object v5, v8, Lt5/h;->b:Ll5/w;

    invoke-static {v5}, Ld7/a;->e(Ljava/lang/Object;)V

    sget v5, Ld7/j0;->a:I

    iget v5, v8, Lt5/h;->h:I

    const-wide/16 v6, -0x1

    const/4 v9, -0x1

    const/4 v10, 0x3

    const/4 v11, 0x2

    if-eqz v5, :cond_e5

    if-eq v5, v4, :cond_dc

    if-eq v5, v11, :cond_5e

    if-ne v5, v10, :cond_58

    return v9

    :cond_58
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_5e
    iget-object v5, v8, Lt5/h;->d:Lt5/f;

    invoke-interface {v5, v1}, Lt5/f;->a(Ll5/i;)J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v5, v11, v13

    if-ltz v5, :cond_6f

    move-object/from16 v5, p2

    iput-wide v11, v5, Ll5/t;->a:J

    return v4

    :cond_6f
    cmp-long v5, v11, v6

    if-gez v5, :cond_7a

    const-wide/16 v15, 0x2

    add-long/2addr v11, v15

    neg-long v11, v11

    invoke-virtual {v8, v11, v12}, Lt5/h;->a(J)V

    :cond_7a
    iget-boolean v5, v8, Lt5/h;->l:Z

    if-nez v5, :cond_8e

    iget-object v5, v8, Lt5/h;->d:Lt5/f;

    invoke-interface {v5}, Lt5/f;->b()Ll5/u;

    move-result-object v5

    invoke-static {v5}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v11, v8, Lt5/h;->c:Ll5/j;

    invoke-interface {v11, v5}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v4, v8, Lt5/h;->l:Z

    :cond_8e
    iget-wide v4, v8, Lt5/h;->k:J

    cmp-long v11, v4, v13

    if-gtz v11, :cond_9e

    invoke-virtual {v2, v1}, Lt5/d;->b(Ll5/i;)Z

    move-result v1

    if-eqz v1, :cond_9b

    goto :goto_9e

    :cond_9b
    iput v10, v8, Lt5/h;->h:I

    return v9

    :cond_9e
    :goto_9e
    iput-wide v13, v8, Lt5/h;->k:J

    iget-object v1, v2, Lt5/d;->b:Ld7/x;

    invoke-virtual {v8, v1}, Lt5/h;->b(Ld7/x;)J

    move-result-wide v4

    cmp-long v2, v4, v13

    if-ltz v2, :cond_d6

    iget-wide v9, v8, Lt5/h;->g:J

    add-long v11, v9, v4

    iget-wide v13, v8, Lt5/h;->e:J

    cmp-long v2, v11, v13

    if-ltz v2, :cond_d6

    const-wide/32 v11, 0xf4240

    mul-long v9, v9, v11

    iget v2, v8, Lt5/h;->i:I

    int-to-long v11, v2

    div-long v14, v9, v11

    iget-object v2, v8, Lt5/h;->b:Ll5/w;

    iget v9, v1, Ld7/x;->c:I

    invoke-interface {v2, v9, v1}, Ll5/w;->a(ILd7/x;)V

    iget-object v13, v8, Lt5/h;->b:Ll5/w;

    iget v1, v1, Ld7/x;->c:I

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x1

    move/from16 v17, v1

    invoke-interface/range {v13 .. v19}, Ll5/w;->d(JIIILl5/w$a;)V

    iput-wide v6, v8, Lt5/h;->e:J

    :cond_d6
    iget-wide v1, v8, Lt5/h;->g:J

    add-long/2addr v1, v4

    iput-wide v1, v8, Lt5/h;->g:J

    return v3

    :cond_dc
    iget-wide v4, v8, Lt5/h;->f:J

    long-to-int v2, v4

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    iput v11, v8, Lt5/h;->h:I

    return v3

    :cond_e5
    :goto_e5
    invoke-virtual {v2, v1}, Lt5/d;->b(Ll5/i;)Z

    move-result v5

    iget-object v12, v2, Lt5/d;->b:Ld7/x;

    if-nez v5, :cond_f0

    iput v10, v8, Lt5/h;->h:I

    return v9

    :cond_f0
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v13

    move-wide v15, v6

    iget-wide v6, v8, Lt5/h;->f:J

    sub-long/2addr v13, v6

    iput-wide v13, v8, Lt5/h;->k:J

    iget-object v5, v8, Lt5/h;->j:Lt5/h$a;

    invoke-virtual {v8, v12, v6, v7, v5}, Lt5/h;->c(Ld7/x;JLt5/h$a;)Z

    move-result v5

    if-eqz v5, :cond_10a

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v5

    iput-wide v5, v8, Lt5/h;->f:J

    move-wide v6, v15

    goto :goto_e5

    :cond_10a
    iget-object v5, v8, Lt5/h;->j:Lt5/h$a;

    iget-object v5, v5, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    iget v6, v5, Lcom/google/android/exoplayer2/Format;->z:I

    iput v6, v8, Lt5/h;->i:I

    iget-boolean v6, v8, Lt5/h;->m:Z

    if-nez v6, :cond_11d

    iget-object v6, v8, Lt5/h;->b:Ll5/w;

    invoke-interface {v6, v5}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v4, v8, Lt5/h;->m:Z

    :cond_11d
    iget-object v5, v8, Lt5/h;->j:Lt5/h$a;

    iget-object v5, v5, Lt5/h$a;->b:Lt5/b$a;

    if-eqz v5, :cond_128

    iput-object v5, v8, Lt5/h;->d:Lt5/f;

    :goto_125
    move-object v1, v12

    const/4 v2, 0x2

    goto :goto_15e

    :cond_128
    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v5

    cmp-long v7, v5, v15

    if-nez v7, :cond_138

    new-instance v1, Lt5/h$b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, v8, Lt5/h;->d:Lt5/f;

    goto :goto_125

    :cond_138
    iget-object v2, v2, Lt5/d;->a:Lt5/e;

    iget v5, v2, Lt5/e;->a:I

    and-int/lit8 v5, v5, 0x4

    if-eqz v5, :cond_143

    const/16 v17, 0x1

    goto :goto_145

    :cond_143
    const/16 v17, 0x0

    :goto_145
    new-instance v7, Lt5/a;

    iget-wide v9, v8, Lt5/h;->f:J

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v4

    iget v1, v2, Lt5/e;->d:I

    iget v6, v2, Lt5/e;->e:I

    add-int/2addr v1, v6

    int-to-long v13, v1

    iget-wide v1, v2, Lt5/e;->b:J

    move-wide v15, v1

    move-object v1, v12

    const/4 v2, 0x2

    move-wide v11, v4

    invoke-direct/range {v7 .. v17}, Lt5/a;-><init>(Lt5/h;JJJJZ)V

    iput-object v7, v8, Lt5/h;->d:Lt5/f;

    :goto_15e
    iput v2, v8, Lt5/h;->h:I

    iget-object v2, v1, Ld7/x;->a:[B

    array-length v4, v2

    const v5, 0xfe01

    if-ne v4, v5, :cond_169

    return v3

    :cond_169
    iget v4, v1, Ld7/x;->c:I

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    iget v4, v1, Ld7/x;->c:I

    invoke-virtual {v1, v4, v2}, Ld7/x;->y(I[B)V

    return v3
.end method

.method public final release()V
    .registers 1

    return-void
.end method
