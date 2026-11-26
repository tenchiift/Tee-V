###### Class t5.i (t5.i)
.class public final Lt5/i;
.super Lt5/h;


# instance fields
.field public n:Lt5/i$a;

.field public o:I

.field public p:Z

.field public q:Ll5/x$c;

.field public r:Ll5/x$a;


# virtual methods
.method public final a(J)V
    .registers 7

    iput-wide p1, p0, Lt5/h;->g:J

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-eqz v3, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    iput-boolean p1, p0, Lt5/i;->p:Z

    iget-object p1, p0, Lt5/i;->q:Ll5/x$c;

    if-eqz p1, :cond_14

    iget v2, p1, Ll5/x$c;->e:I

    :cond_14
    iput v2, p0, Lt5/i;->o:I

    return-void
.end method

.method public final b(Ld7/x;)J
    .registers 14

    iget-object v0, p1, Ld7/x;->a:[B

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    and-int/lit8 v2, v0, 0x1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_d

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_d
    iget-object v2, p0, Lt5/i;->n:Lt5/i$a;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget v4, v2, Lt5/i$a;->d:I

    iget-object v5, v2, Lt5/i$a;->a:Ll5/x$c;

    shr-int/2addr v0, v3

    const/16 v6, 0xff

    const/16 v7, 0x8

    rsub-int/lit8 v4, v4, 0x8

    ushr-int v4, v6, v4

    and-int/2addr v0, v4

    iget-object v2, v2, Lt5/i$a;->c:[Ll5/x$b;

    aget-object v0, v2, v0

    iget-boolean v0, v0, Ll5/x$b;->a:Z

    if-nez v0, :cond_2b

    iget v0, v5, Ll5/x$c;->e:I

    goto :goto_2d

    :cond_2b
    iget v0, v5, Ll5/x$c;->f:I

    :goto_2d
    iget-boolean v2, p0, Lt5/i;->p:Z

    if-eqz v2, :cond_36

    iget v1, p0, Lt5/i;->o:I

    add-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x4

    :cond_36
    int-to-long v1, v1

    iget-object v4, p1, Ld7/x;->a:[B

    array-length v5, v4

    iget v6, p1, Ld7/x;->c:I

    add-int/lit8 v6, v6, 0x4

    if-ge v5, v6, :cond_49

    invoke-static {v4, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    array-length v5, v4

    invoke-virtual {p1, v5, v4}, Ld7/x;->y(I[B)V

    goto :goto_4c

    :cond_49
    invoke-virtual {p1, v6}, Ld7/x;->z(I)V

    :goto_4c
    iget-object v4, p1, Ld7/x;->a:[B

    iget p1, p1, Ld7/x;->c:I

    add-int/lit8 v5, p1, -0x4

    const-wide/16 v8, 0xff

    and-long v10, v1, v8

    long-to-int v6, v10

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    add-int/lit8 v5, p1, -0x3

    ushr-long v6, v1, v7

    and-long/2addr v6, v8

    long-to-int v7, v6

    int-to-byte v6, v7

    aput-byte v6, v4, v5

    add-int/lit8 v5, p1, -0x2

    const/16 v6, 0x10

    ushr-long v6, v1, v6

    and-long/2addr v6, v8

    long-to-int v7, v6

    int-to-byte v6, v7

    aput-byte v6, v4, v5

    sub-int/2addr p1, v3

    const/16 v5, 0x18

    ushr-long v5, v1, v5

    and-long/2addr v5, v8

    long-to-int v6, v5

    int-to-byte v5, v6

    aput-byte v5, v4, p1

    iput-boolean v3, p0, Lt5/i;->p:Z

    iput v0, p0, Lt5/i;->o:I

    return-wide v1
.end method

.method public final c(Ld7/x;JLt5/h$a;)Z
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "#3.format"
        }
        result = false
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    iget-object v3, v0, Lt5/i;->n:Lt5/i$a;

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    iget-object v1, v2, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v4

    :cond_11
    iget-object v3, v0, Lt5/i;->q:Ll5/x$c;

    const/4 v5, 0x1

    const/4 v6, 0x4

    if-nez v3, :cond_66

    invoke-static {v5, v1, v4}, Ll5/x;->b(ILd7/x;Z)Z

    invoke-virtual {v1}, Ld7/x;->i()I

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v10

    invoke-virtual {v1}, Ld7/x;->i()I

    move-result v11

    invoke-virtual {v1}, Ld7/x;->f()I

    move-result v3

    if-gtz v3, :cond_2d

    const/4 v12, -0x1

    goto :goto_2e

    :cond_2d
    move v12, v3

    :goto_2e
    invoke-virtual {v1}, Ld7/x;->f()I

    move-result v3

    if-gtz v3, :cond_36

    const/4 v13, -0x1

    goto :goto_37

    :cond_36
    move v13, v3

    :goto_37
    invoke-virtual {v1}, Ld7/x;->f()I

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v3

    and-int/lit8 v4, v3, 0xf

    int-to-double v14, v4

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    invoke-static {v8, v9, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v14

    double-to-int v14, v14

    and-int/lit16 v3, v3, 0xf0

    shr-int/2addr v3, v6

    int-to-double v3, v3

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-int v15, v3

    invoke-virtual {v1}, Ld7/x;->q()I

    iget-object v3, v1, Ld7/x;->a:[B

    iget v1, v1, Ld7/x;->c:I

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v16

    new-instance v9, Ll5/x$c;

    invoke-direct/range {v9 .. v16}, Ll5/x$c;-><init>(IIIIII[B)V

    iput-object v9, v0, Lt5/i;->q:Ll5/x$c;

    :goto_63
    const/4 v8, 0x0

    goto/16 :goto_3d6

    :cond_66
    iget-object v8, v0, Lt5/i;->r:Ll5/x$a;

    if-nez v8, :cond_71

    invoke-static {v1, v5, v5}, Ll5/x;->a(Ld7/x;ZZ)Ll5/x$a;

    move-result-object v1

    iput-object v1, v0, Lt5/i;->r:Ll5/x$a;

    goto :goto_63

    :cond_71
    iget v8, v1, Ld7/x;->c:I

    new-array v9, v8, [B

    iget-object v10, v1, Ld7/x;->a:[B

    invoke-static {v10, v4, v9, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v8, v3, Ll5/x$c;->a:I

    const/4 v10, 0x5

    invoke-static {v10, v1, v4}, Ll5/x;->b(ILd7/x;Z)Z

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v11

    add-int/2addr v11, v5

    new-instance v12, La5/h;

    iget-object v13, v1, Ld7/x;->a:[B

    invoke-direct {v12, v13}, La5/h;-><init>([B)V

    iget v1, v1, Ld7/x;->b:I

    const/16 v13, 0x8

    mul-int/lit8 v1, v1, 0x8

    invoke-virtual {v12, v1}, La5/h;->e(I)V

    const/4 v1, 0x0

    :goto_96
    const/16 v14, 0x18

    const/16 v4, 0x10

    if-ge v1, v11, :cond_1a1

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v7

    const/16 p1, 0x8

    const v13, 0x564342

    if-ne v7, v13, :cond_186

    invoke-virtual {v12, v4}, La5/h;->c(I)I

    move-result v4

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v7

    new-array v13, v7, [J

    invoke-virtual {v12}, La5/h;->b()Z

    move-result v14

    const-wide/16 v17, 0x0

    if-nez v14, :cond_f1

    invoke-virtual {v12}, La5/h;->b()Z

    move-result v14

    const/4 v5, 0x0

    const/16 v19, 0x1

    :goto_c0
    if-ge v5, v7, :cond_ec

    if-eqz v14, :cond_db

    invoke-virtual {v12}, La5/h;->b()Z

    move-result v20

    if-eqz v20, :cond_d6

    invoke-virtual {v12, v10}, La5/h;->c(I)I

    move-result v20

    add-int/lit8 v15, v20, 0x1

    move/from16 v21, v7

    int-to-long v6, v15

    aput-wide v6, v13, v5

    goto :goto_e6

    :cond_d6
    move/from16 v21, v7

    aput-wide v17, v13, v5

    goto :goto_e6

    :cond_db
    move/from16 v21, v7

    invoke-virtual {v12, v10}, La5/h;->c(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    int-to-long v6, v6

    aput-wide v6, v13, v5

    :goto_e6
    add-int/lit8 v5, v5, 0x1

    move/from16 v7, v21

    const/4 v6, 0x4

    goto :goto_c0

    :cond_ec
    move v6, v7

    :cond_ed
    move/from16 v22, v11

    const/4 v5, 0x4

    goto :goto_128

    :cond_f1
    move/from16 v21, v7

    const/16 v19, 0x1

    invoke-virtual {v12, v10}, La5/h;->c(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    move/from16 v6, v21

    const/4 v7, 0x0

    :goto_fe
    if-ge v7, v6, :cond_ed

    sub-int v14, v6, v7

    const/4 v15, 0x0

    :goto_103
    if-lez v14, :cond_10a

    add-int/lit8 v15, v15, 0x1

    ushr-int/lit8 v14, v14, 0x1

    goto :goto_103

    :cond_10a
    invoke-virtual {v12, v15}, La5/h;->c(I)I

    move-result v14

    const/4 v15, 0x0

    :goto_10f
    if-ge v15, v14, :cond_120

    if-ge v7, v6, :cond_120

    move/from16 v22, v11

    int-to-long v10, v5

    aput-wide v10, v13, v7

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v15, v15, 0x1

    move/from16 v11, v22

    const/4 v10, 0x5

    goto :goto_10f

    :cond_120
    move/from16 v22, v11

    add-int/lit8 v5, v5, 0x1

    move/from16 v11, v22

    const/4 v10, 0x5

    goto :goto_fe

    :goto_128
    invoke-virtual {v12, v5}, La5/h;->c(I)I

    move-result v7

    const/4 v10, 0x2

    if-gt v7, v10, :cond_172

    const/4 v11, 0x1

    if-eq v7, v11, :cond_134

    if-ne v7, v10, :cond_166

    :cond_134
    const/16 v10, 0x20

    invoke-virtual {v12, v10}, La5/h;->e(I)V

    invoke-virtual {v12, v10}, La5/h;->e(I)V

    invoke-virtual {v12, v5}, La5/h;->c(I)I

    move-result v10

    add-int/2addr v10, v11

    invoke-virtual {v12, v11}, La5/h;->e(I)V

    if-ne v7, v11, :cond_15b

    if-eqz v4, :cond_15f

    int-to-long v5, v6

    int-to-long v13, v4

    long-to-double v4, v5

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    long-to-double v13, v13

    div-double/2addr v6, v13

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-long v4, v4

    move-wide/from16 v17, v4

    goto :goto_15f

    :cond_15b
    int-to-long v5, v6

    int-to-long v13, v4

    mul-long v17, v5, v13

    :cond_15f
    :goto_15f
    int-to-long v4, v10

    mul-long v4, v4, v17

    long-to-int v5, v4

    invoke-virtual {v12, v5}, La5/h;->e(I)V

    :cond_166
    add-int/lit8 v1, v1, 0x1

    move/from16 v11, v22

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x4

    const/4 v10, 0x5

    const/16 v13, 0x8

    goto/16 :goto_96

    :cond_172
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "lookup type greater than 2 not decodable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_186
    const/4 v2, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "expected code book to start with [0x56, 0x43, 0x42] at "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v12, La5/h;->b:I

    mul-int/lit8 v3, v3, 0x8

    iget v4, v12, La5/h;->c:I

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_1a1
    const/16 p1, 0x8

    const/4 v1, 0x6

    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v5

    const/16 v19, 0x1

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x0

    :goto_1ad
    if-ge v6, v5, :cond_1c0

    invoke-virtual {v12, v4}, La5/h;->c(I)I

    move-result v7

    if-nez v7, :cond_1b8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1ad

    :cond_1b8
    const-string v1, "placeholder of time domain transforms not zeroed out"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_1c0
    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v5

    const/4 v11, 0x1

    add-int/2addr v5, v11

    const/4 v6, 0x0

    :goto_1c7
    const/4 v7, 0x3

    if-ge v6, v5, :cond_287

    invoke-virtual {v12, v4}, La5/h;->c(I)I

    move-result v10

    if-eqz v10, :cond_253

    if-ne v10, v11, :cond_23f

    const/4 v11, 0x5

    invoke-virtual {v12, v11}, La5/h;->c(I)I

    move-result v10

    new-array v11, v10, [I

    const/4 v13, 0x0

    const/4 v15, -0x1

    :goto_1db
    if-ge v13, v10, :cond_1ed

    const/4 v14, 0x4

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v1

    aput v1, v11, v13

    if-le v1, v15, :cond_1e7

    move v15, v1

    :cond_1e7
    add-int/lit8 v13, v13, 0x1

    const/4 v1, 0x6

    const/16 v14, 0x18

    goto :goto_1db

    :cond_1ed
    add-int/lit8 v15, v15, 0x1

    new-array v1, v15, [I

    const/4 v13, 0x0

    :goto_1f2
    if-ge v13, v15, :cond_221

    invoke-virtual {v12, v7}, La5/h;->c(I)I

    move-result v14

    const/16 v19, 0x1

    add-int/lit8 v14, v14, 0x1

    aput v14, v1, v13

    const/4 v14, 0x2

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v22

    const/16 v14, 0x8

    if-lez v22, :cond_20a

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    :cond_20a
    const/4 v7, 0x0

    :goto_20b
    shl-int v4, v19, v22

    if-ge v7, v4, :cond_219

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    add-int/lit8 v7, v7, 0x1

    const/16 v14, 0x8

    const/16 v19, 0x1

    goto :goto_20b

    :cond_219
    add-int/lit8 v13, v13, 0x1

    const/16 p1, 0x8

    const/16 v4, 0x10

    const/4 v7, 0x3

    goto :goto_1f2

    :cond_221
    const/4 v14, 0x2

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    const/4 v14, 0x4

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v4

    const/4 v7, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_22d
    if-ge v7, v10, :cond_27b

    aget v15, v11, v7

    aget v15, v1, v15

    add-int/2addr v13, v15

    :goto_234
    if-ge v14, v13, :cond_23c

    invoke-virtual {v12, v4}, La5/h;->e(I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_234

    :cond_23c
    add-int/lit8 v7, v7, 0x1

    goto :goto_22d

    :cond_23f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "floor type greater than 1 not decodable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_253
    const/16 v14, 0x8

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    const/16 v1, 0x10

    invoke-virtual {v12, v1}, La5/h;->e(I)V

    invoke-virtual {v12, v1}, La5/h;->e(I)V

    const/4 v1, 0x6

    invoke-virtual {v12, v1}, La5/h;->e(I)V

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    const/4 v1, 0x4

    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v4

    const/16 v19, 0x1

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x0

    :goto_271
    if-ge v1, v4, :cond_27b

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    add-int/lit8 v1, v1, 0x1

    const/16 v14, 0x8

    goto :goto_271

    :cond_27b
    add-int/lit8 v6, v6, 0x1

    const/16 p1, 0x8

    const/4 v1, 0x6

    const/16 v4, 0x10

    const/4 v11, 0x1

    const/16 v14, 0x18

    goto/16 :goto_1c7

    :cond_287
    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v4

    const/16 v19, 0x1

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    :goto_290
    if-ge v5, v4, :cond_300

    const/16 v6, 0x10

    invoke-virtual {v12, v6}, La5/h;->c(I)I

    move-result v7

    const/4 v14, 0x2

    if-gt v7, v14, :cond_2f8

    const/16 v6, 0x18

    invoke-virtual {v12, v6}, La5/h;->e(I)V

    invoke-virtual {v12, v6}, La5/h;->e(I)V

    invoke-virtual {v12, v6}, La5/h;->e(I)V

    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    const/16 v14, 0x8

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    new-array v1, v7, [I

    const/4 v10, 0x0

    :goto_2b4
    if-ge v10, v7, :cond_2d3

    const/4 v11, 0x3

    invoke-virtual {v12, v11}, La5/h;->c(I)I

    move-result v13

    invoke-virtual {v12}, La5/h;->b()Z

    move-result v15

    if-eqz v15, :cond_2c7

    const/4 v15, 0x5

    invoke-virtual {v12, v15}, La5/h;->c(I)I

    move-result v16

    goto :goto_2ca

    :cond_2c7
    const/4 v15, 0x5

    const/16 v16, 0x0

    :goto_2ca
    mul-int/lit8 v16, v16, 0x8

    add-int v16, v16, v13

    aput v16, v1, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2b4

    :cond_2d3
    const/4 v11, 0x3

    const/4 v15, 0x5

    const/4 v10, 0x0

    :goto_2d6
    if-ge v10, v7, :cond_2f2

    const/4 v13, 0x0

    :goto_2d9
    if-ge v13, v14, :cond_2ed

    aget v16, v1, v10

    const/16 v19, 0x1

    shl-int v17, v19, v13

    and-int v16, v16, v17

    if-eqz v16, :cond_2e8

    invoke-virtual {v12, v14}, La5/h;->e(I)V

    :cond_2e8
    add-int/lit8 v13, v13, 0x1

    const/16 v14, 0x8

    goto :goto_2d9

    :cond_2ed
    add-int/lit8 v10, v10, 0x1

    const/16 v14, 0x8

    goto :goto_2d6

    :cond_2f2
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x6

    const/16 v19, 0x1

    goto :goto_290

    :cond_2f8
    const-string v1, "residueType greater than 2 is not decodable"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_300
    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v4

    const/16 v19, 0x1

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x0

    :goto_309
    if-ge v1, v4, :cond_39c

    const/16 v6, 0x10

    invoke-virtual {v12, v6}, La5/h;->c(I)I

    move-result v5

    if-eqz v5, :cond_32a

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mapping type other than 0 not supported: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "VorbisUtil"

    invoke-static {v6, v5}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x4

    const/4 v14, 0x2

    goto/16 :goto_390

    :cond_32a
    invoke-virtual {v12}, La5/h;->b()Z

    move-result v5

    if-eqz v5, :cond_33a

    const/4 v14, 0x4

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v5

    const/16 v19, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_33d

    :cond_33a
    const/16 v19, 0x1

    const/4 v5, 0x1

    :goto_33d
    invoke-virtual {v12}, La5/h;->b()Z

    move-result v6

    if-eqz v6, :cond_36a

    const/16 v14, 0x8

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x0

    :goto_34c
    if-ge v7, v6, :cond_36a

    add-int/lit8 v10, v8, -0x1

    move v11, v10

    const/4 v13, 0x0

    :goto_352
    if-lez v11, :cond_359

    add-int/lit8 v13, v13, 0x1

    ushr-int/lit8 v11, v11, 0x1

    goto :goto_352

    :cond_359
    invoke-virtual {v12, v13}, La5/h;->e(I)V

    const/4 v11, 0x0

    :goto_35d
    if-lez v10, :cond_364

    add-int/lit8 v11, v11, 0x1

    ushr-int/lit8 v10, v10, 0x1

    goto :goto_35d

    :cond_364
    invoke-virtual {v12, v11}, La5/h;->e(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_34c

    :cond_36a
    const/4 v14, 0x2

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    move-result v6

    if-nez v6, :cond_394

    const/4 v11, 0x1

    if-le v5, v11, :cond_37e

    const/4 v6, 0x0

    :goto_375
    if-ge v6, v8, :cond_37e

    const/4 v7, 0x4

    invoke-virtual {v12, v7}, La5/h;->e(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_375

    :cond_37e
    const/4 v7, 0x4

    const/4 v6, 0x0

    :goto_380
    if-ge v6, v5, :cond_390

    const/16 v10, 0x8

    invoke-virtual {v12, v10}, La5/h;->e(I)V

    invoke-virtual {v12, v10}, La5/h;->e(I)V

    invoke-virtual {v12, v10}, La5/h;->e(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_380

    :cond_390
    :goto_390
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_309

    :cond_394
    const-string v1, "to reserved bits must be zero after mapping coupling steps"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_39c
    const/4 v1, 0x6

    invoke-virtual {v12, v1}, La5/h;->c(I)I

    move-result v1

    add-int/lit8 v4, v1, 0x1

    new-array v5, v4, [Ll5/x$b;

    const/4 v6, 0x0

    :goto_3a6
    if-ge v6, v4, :cond_3c3

    invoke-virtual {v12}, La5/h;->b()Z

    move-result v7

    const/16 v8, 0x10

    invoke-virtual {v12, v8}, La5/h;->c(I)I

    invoke-virtual {v12, v8}, La5/h;->c(I)I

    const/16 v14, 0x8

    invoke-virtual {v12, v14}, La5/h;->c(I)I

    new-instance v10, Ll5/x$b;

    invoke-direct {v10, v7}, Ll5/x$b;-><init>(Z)V

    aput-object v10, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3a6

    :cond_3c3
    invoke-virtual {v12}, La5/h;->b()Z

    move-result v4

    if-eqz v4, :cond_413

    const/4 v4, 0x0

    :goto_3ca
    if-lez v1, :cond_3d1

    add-int/lit8 v4, v4, 0x1

    ushr-int/lit8 v1, v1, 0x1

    goto :goto_3ca

    :cond_3d1
    new-instance v8, Lt5/i$a;

    invoke-direct {v8, v3, v9, v5, v4}, Lt5/i$a;-><init>(Ll5/x$c;[B[Ll5/x$b;I)V

    :goto_3d6
    iput-object v8, v0, Lt5/i;->n:Lt5/i$a;

    if-nez v8, :cond_3dd

    const/16 v19, 0x1

    return v19

    :cond_3dd
    iget-object v1, v8, Lt5/i$a;->a:Ll5/x$c;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v1, Ll5/x$c;->g:[B

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v8, Lt5/i$a;->b:[B

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v5, "audio/vorbis"

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget v5, v1, Ll5/x$c;->d:I

    iput v5, v4, Lcom/google/android/exoplayer2/Format$b;->f:I

    iget v5, v1, Ll5/x$c;->c:I

    iput v5, v4, Lcom/google/android/exoplayer2/Format$b;->g:I

    iget v5, v1, Ll5/x$c;->a:I

    iput v5, v4, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v1, v1, Ll5/x$c;->b:I

    iput v1, v4, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v3, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object v1, v2, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    const/16 v19, 0x1

    return v19

    :cond_413
    const-string v1, "framing bit after modes not set as expected"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1
.end method

.method public final d(Z)V
    .registers 2

    invoke-super {p0, p1}, Lt5/h;->d(Z)V

    if-eqz p1, :cond_c

    const/4 p1, 0x0

    iput-object p1, p0, Lt5/i;->n:Lt5/i$a;

    iput-object p1, p0, Lt5/i;->q:Ll5/x$c;

    iput-object p1, p0, Lt5/i;->r:Ll5/x$a;

    :cond_c
    const/4 p1, 0x0

    iput p1, p0, Lt5/i;->o:I

    iput-boolean p1, p0, Lt5/i;->p:Z

    return-void
.end method

###### Class t5.i.a (t5.i$a)
.class public final Lt5/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll5/x$c;

.field public final b:[B

.field public final c:[Ll5/x$b;

.field public final d:I


# direct methods
.method public constructor <init>(Ll5/x$c;[B[Ll5/x$b;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt5/i$a;->a:Ll5/x$c;

    iput-object p2, p0, Lt5/i$a;->b:[B

    iput-object p3, p0, Lt5/i$a;->c:[Ll5/x$b;

    iput p4, p0, Lt5/i$a;->d:I

    return-void
.end method
