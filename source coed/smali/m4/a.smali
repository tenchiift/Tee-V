###### Class m4.a (m4.a)
.class public final Lm4/a;
.super Lm4/f;


# instance fields
.field public f:Lb5/f;

.field public g:Lb5/e;

.field public h:Z


# virtual methods
.method public final b(Li4/b;Li4/j;)I
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-wide v5, v1, Li4/b;->c:J

    iget-object v2, v0, Lm4/f;->c:Lm4/c;

    iget-object v7, v0, Lm4/f;->b:Lb5/m;

    invoke-virtual {v2, v1, v7}, Lm4/c;->a(Li4/b;Lb5/m;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_12

    return v2

    :cond_12
    iget-object v1, v7, Lb5/m;->a:[B

    iget-object v3, v0, Lm4/a;->f:Lb5/f;

    const-wide/32 v8, 0xf4240

    const/4 v10, 0x4

    const/4 v11, 0x0

    if-nez v3, :cond_5c

    new-instance v2, Lb5/f;

    invoke-direct {v2, v1}, Lb5/f;-><init>([B)V

    iput-object v2, v0, Lm4/a;->f:Lb5/f;

    const/16 v2, 0x9

    iget v3, v7, Lb5/m;->c:I

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    const/16 v2, -0x80

    aput-byte v2, v1, v10

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    iget-object v1, v0, Lm4/a;->f:Lb5/f;

    iget v2, v1, Lb5/f;->e:I

    iget v3, v1, Lb5/f;->c:I

    mul-int v14, v2, v3

    iget-wide v4, v1, Lb5/f;->f:J

    mul-long v4, v4, v8

    int-to-long v8, v3

    div-long v16, v4, v8

    iget v1, v1, Lb5/f;->d:I

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/4 v12, 0x0

    const-string v13, "audio/x-flac"

    const/4 v15, -0x1

    move/from16 v18, v1

    move/from16 v19, v3

    invoke-static/range {v12 .. v22}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v1

    iget-object v2, v0, Lm4/f;->d:Li4/m;

    invoke-interface {v2, v1}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    goto/16 :goto_13f

    :cond_5c
    aget-byte v1, v1, v11

    const/4 v12, 0x1

    if-ne v1, v2, :cond_10c

    iget-boolean v1, v0, Lm4/a;->h:Z

    if-nez v1, :cond_83

    iget-object v2, v0, Lm4/a;->g:Lb5/e;

    if-eqz v2, :cond_7a

    iget-object v13, v0, Lm4/f;->e:Li4/f;

    iget v1, v3, Lb5/f;->c:I

    int-to-long v3, v1

    new-instance v1, Lb5/d;

    invoke-direct/range {v1 .. v6}, Lb5/d;-><init>(Lb5/e;JJ)V

    invoke-interface {v13, v1}, Li4/f;->d(Li4/l;)V

    const/4 v1, 0x0

    iput-object v1, v0, Lm4/a;->g:Lb5/e;

    goto :goto_81

    :cond_7a
    iget-object v1, v0, Lm4/f;->e:Li4/f;

    sget-object v2, Li4/l;->a:Li4/l$a;

    invoke-interface {v1, v2}, Li4/f;->d(Li4/l;)V

    :goto_81
    iput-boolean v12, v0, Lm4/a;->h:Z

    :cond_83
    iget-object v1, v0, Lm4/f;->d:Li4/m;

    iget v2, v7, Lb5/m;->c:I

    invoke-interface {v1, v2, v7}, Li4/m;->i(ILb5/m;)V

    invoke-virtual {v7, v11}, Lb5/m;->w(I)V

    iget-object v1, v0, Lm4/a;->f:Lb5/f;

    invoke-virtual {v7, v10}, Lb5/m;->x(I)V

    iget-object v2, v7, Lb5/m;->a:[B

    iget v3, v7, Lb5/m;->b:I

    aget-byte v2, v2, v3

    int-to-long v2, v2

    const/4 v4, 0x7

    const/4 v5, 0x7

    :goto_9b
    const/4 v6, 0x6

    if-ltz v5, :cond_b6

    shl-int v10, v12, v5

    int-to-long v13, v10

    and-long/2addr v13, v2

    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    if-nez v17, :cond_b3

    if-ge v5, v6, :cond_af

    sub-int/2addr v10, v12

    int-to-long v13, v10

    and-long/2addr v2, v13

    sub-int/2addr v4, v5

    goto :goto_b7

    :cond_af
    if-ne v5, v4, :cond_b6

    const/4 v4, 0x1

    goto :goto_b7

    :cond_b3
    add-int/lit8 v5, v5, -0x1

    goto :goto_9b

    :cond_b6
    const/4 v4, 0x0

    :goto_b7
    if-eqz v4, :cond_100

    :goto_b9
    if-ge v12, v4, :cond_dc

    iget-object v5, v7, Lb5/m;->a:[B

    iget v10, v7, Lb5/m;->b:I

    add-int/2addr v10, v12

    aget-byte v5, v5, v10

    and-int/lit16 v10, v5, 0xc0

    const/16 v13, 0x80

    if-ne v10, v13, :cond_d0

    shl-long/2addr v2, v6

    and-int/lit8 v5, v5, 0x3f

    int-to-long v13, v5

    or-long/2addr v2, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_b9

    :cond_d0
    new-instance v1, Ljava/lang/NumberFormatException;

    const-string v4, "Invalid UTF-8 sequence continuation byte: "

    invoke-static {v2, v3, v4}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_dc
    iget v5, v7, Lb5/m;->b:I

    add-int/2addr v5, v4

    iput v5, v7, Lb5/m;->b:I

    iget v4, v1, Lb5/f;->a:I

    iget v5, v1, Lb5/f;->b:I

    if-ne v4, v5, :cond_ea

    int-to-long v4, v4

    mul-long v2, v2, v4

    :cond_ea
    mul-long v2, v2, v8

    iget v1, v1, Lb5/f;->c:I

    int-to-long v4, v1

    div-long v13, v2, v4

    iget-object v12, v0, Lm4/f;->d:Li4/m;

    iget v1, v7, Lb5/m;->c:I

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    move/from16 v16, v1

    invoke-interface/range {v12 .. v18}, Li4/m;->g(JIII[B)V

    goto :goto_13f

    :cond_100
    new-instance v1, Ljava/lang/NumberFormatException;

    const-string v4, "Invalid UTF-8 sequence first byte: "

    invoke-static {v2, v3, v4}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_10c
    and-int/lit8 v1, v1, 0x7f

    const/4 v2, 0x3

    if-ne v1, v2, :cond_13f

    iget-object v1, v0, Lm4/a;->g:Lb5/e;

    if-nez v1, :cond_13f

    invoke-virtual {v7, v12}, Lb5/m;->x(I)V

    invoke-virtual {v7}, Lb5/m;->p()I

    move-result v1

    div-int/lit8 v1, v1, 0x12

    new-array v2, v1, [J

    new-array v3, v1, [J

    const/4 v4, 0x0

    :goto_123
    if-ge v4, v1, :cond_138

    invoke-virtual {v7}, Lb5/m;->j()J

    move-result-wide v5

    aput-wide v5, v2, v4

    invoke-virtual {v7}, Lb5/m;->j()J

    move-result-wide v5

    aput-wide v5, v3, v4

    const/4 v5, 0x2

    invoke-virtual {v7, v5}, Lb5/m;->x(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_123

    :cond_138
    new-instance v1, Lb5/e;

    invoke-direct {v1, v2, v3}, Lb5/e;-><init>([J[J)V

    iput-object v1, v0, Lm4/a;->g:Lb5/e;

    :cond_13f
    :goto_13f
    invoke-virtual {v7}, Lb5/m;->t()V

    return v11
.end method
