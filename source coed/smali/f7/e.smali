###### Class f7.e (f7.e)
.class public final Lf7/e;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ld7/x;)Ljava/util/ArrayList;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld7/x;",
            ")",
            "Ljava/util/ArrayList<",
            "Lf7/d$a;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    :cond_9
    :goto_9
    move-object/from16 v20, v2

    goto/16 :goto_1c5

    :cond_d
    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Ld7/x;->B(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v3

    const v4, 0x64666c38

    const/4 v5, 0x1

    if-ne v3, v4, :cond_39

    new-instance v3, Ld7/x;

    invoke-direct {v3}, Ld7/x;-><init>()V

    new-instance v4, Ljava/util/zip/Inflater;

    invoke-direct {v4, v5}, Ljava/util/zip/Inflater;-><init>(Z)V

    :try_start_25
    invoke-static {v0, v3, v4}, Ld7/j0;->C(Ld7/x;Ld7/x;Ljava/util/zip/Inflater;)Z

    move-result v0
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_34

    if-nez v0, :cond_2f

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    return-object v2

    :cond_2f
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    move-object v0, v3

    goto :goto_3f

    :catchall_34
    move-exception v0

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    throw v0

    :cond_39
    const v4, 0x72617720

    if-eq v3, v4, :cond_3f

    goto :goto_9

    :cond_3f
    :goto_3f
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget v4, v0, Ld7/x;->b:I

    iget v6, v0, Ld7/x;->c:I

    :goto_48
    if-ge v4, v6, :cond_1c6

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v7

    add-int/2addr v7, v4

    if-le v7, v4, :cond_9

    if-le v7, v6, :cond_54

    goto :goto_9

    :cond_54
    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v4

    const v8, 0x6d657368

    if-ne v4, v8, :cond_1b1

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v4

    const/16 v8, 0x2710

    if-le v4, v8, :cond_70

    :goto_65
    move-object v1, v2

    move-object/from16 v20, v1

    move/from16 v25, v6

    const/16 v16, 0x7

    const/16 v17, 0x1

    goto/16 :goto_1aa

    :cond_70
    new-array v8, v4, [F

    const/4 v10, 0x0

    :goto_73
    if-ge v10, v4, :cond_82

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    aput v11, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_73

    :cond_82
    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v10

    const/16 v11, 0x7d00

    if-le v10, v11, :cond_8b

    goto :goto_65

    :cond_8b
    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    move-result-wide v13

    move-object v15, v2

    const/16 v16, 0x7

    int-to-double v1, v4

    mul-double v1, v1, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    div-double/2addr v1, v13

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    new-instance v2, Ld7/w;

    const/16 v17, 0x1

    iget-object v5, v0, Ld7/x;->a:[B

    array-length v9, v5

    invoke-direct {v2, v5, v9}, Ld7/w;-><init>([BI)V

    iget v5, v0, Ld7/x;->b:I

    const/16 v9, 0x8

    mul-int/lit8 v5, v5, 0x8

    invoke-virtual {v2, v5}, Ld7/w;->j(I)V

    mul-int/lit8 v5, v10, 0x5

    new-array v5, v5, [F

    move-wide/from16 v18, v11

    const/4 v11, 0x5

    new-array v12, v11, [I

    move-object/from16 v20, v15

    const/4 v15, 0x0

    const/16 v21, 0x0

    :goto_c2
    if-ge v15, v10, :cond_f7

    const/4 v9, 0x0

    const/16 v22, 0x8

    :goto_c7
    if-ge v9, v11, :cond_f1

    aget v23, v12, v9

    invoke-virtual {v2, v1}, Ld7/w;->f(I)I

    move-result v24

    shr-int/lit8 v25, v24, 0x1

    and-int/lit8 v11, v24, 0x1

    neg-int v11, v11

    xor-int v11, v25, v11

    add-int v11, v11, v23

    if-ge v11, v4, :cond_eb

    if-gez v11, :cond_dd

    goto :goto_eb

    :cond_dd
    add-int/lit8 v23, v21, 0x1

    aget v24, v8, v11

    aput v24, v5, v21

    aput v11, v12, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v21, v23

    const/4 v11, 0x5

    goto :goto_c7

    :cond_eb
    :goto_eb
    move/from16 v25, v6

    :cond_ed
    :goto_ed
    move-object/from16 v1, v20

    goto/16 :goto_1aa

    :cond_f1
    add-int/lit8 v15, v15, 0x1

    const/16 v9, 0x8

    const/4 v11, 0x5

    goto :goto_c2

    :cond_f7
    const/16 v22, 0x8

    iget v1, v2, Ld7/w;->b:I

    mul-int/lit8 v1, v1, 0x8

    iget v4, v2, Ld7/w;->c:I

    add-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x7

    and-int/lit8 v1, v1, -0x8

    invoke-virtual {v2, v1}, Ld7/w;->j(I)V

    const/16 v1, 0x20

    invoke-virtual {v2, v1}, Ld7/w;->f(I)I

    move-result v4

    new-array v8, v4, [Lf7/d$b;

    const/4 v9, 0x0

    :goto_110
    if-ge v9, v4, :cond_1a3

    const/16 v11, 0x8

    invoke-virtual {v2, v11}, Ld7/w;->f(I)I

    move-result v12

    invoke-virtual {v2, v11}, Ld7/w;->f(I)I

    move-result v15

    invoke-virtual {v2, v1}, Ld7/w;->f(I)I

    move-result v11

    const v1, 0x1f400

    if-le v11, v1, :cond_126

    goto :goto_eb

    :cond_126
    move/from16 v23, v4

    move-object v1, v5

    int-to-double v4, v10

    mul-double v4, v4, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v4, v13

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    mul-int/lit8 v5, v11, 0x3

    new-array v5, v5, [F

    move-object/from16 v24, v1

    mul-int/lit8 v1, v11, 0x2

    new-array v1, v1, [F

    move/from16 v25, v6

    const/4 v6, 0x0

    const/16 v26, 0x0

    :goto_145
    if-ge v6, v11, :cond_18a

    invoke-virtual {v2, v4}, Ld7/w;->f(I)I

    move-result v27

    shr-int/lit8 v28, v27, 0x1

    move-object/from16 v29, v2

    and-int/lit8 v2, v27, 0x1

    neg-int v2, v2

    xor-int v2, v28, v2

    add-int v2, v2, v26

    if-ltz v2, :cond_ed

    if-lt v2, v10, :cond_15b

    goto :goto_ed

    :cond_15b
    mul-int/lit8 v26, v6, 0x3

    mul-int/lit8 v27, v2, 0x5

    aget v28, v24, v27

    aput v28, v5, v26

    add-int/lit8 v28, v26, 0x1

    add-int/lit8 v30, v27, 0x1

    aget v30, v24, v30

    aput v30, v5, v28

    add-int/lit8 v26, v26, 0x2

    add-int/lit8 v28, v27, 0x2

    aget v28, v24, v28

    aput v28, v5, v26

    mul-int/lit8 v26, v6, 0x2

    add-int/lit8 v28, v27, 0x3

    aget v28, v24, v28

    aput v28, v1, v26

    add-int/lit8 v26, v26, 0x1

    add-int/lit8 v27, v27, 0x4

    aget v27, v24, v27

    aput v27, v1, v26

    add-int/lit8 v6, v6, 0x1

    move/from16 v26, v2

    move-object/from16 v2, v29

    goto :goto_145

    :cond_18a
    move-object/from16 v29, v2

    new-instance v2, Lf7/d$b;

    invoke-direct {v2, v12, v5, v1, v15}, Lf7/d$b;-><init>(I[F[FI)V

    aput-object v2, v8, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v4, v23

    move-object/from16 v5, v24

    move/from16 v6, v25

    move-object/from16 v2, v29

    const/16 v1, 0x20

    const/16 v22, 0x8

    goto/16 :goto_110

    :cond_1a3
    move/from16 v25, v6

    new-instance v1, Lf7/d$a;

    invoke-direct {v1, v8}, Lf7/d$a;-><init>([Lf7/d$b;)V

    :goto_1aa
    if-nez v1, :cond_1ad

    goto :goto_1c5

    :cond_1ad
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b9

    :cond_1b1
    move-object/from16 v20, v2

    move/from16 v25, v6

    const/16 v16, 0x7

    const/16 v17, 0x1

    :goto_1b9
    invoke-virtual {v0, v7}, Ld7/x;->A(I)V

    move v4, v7

    move-object/from16 v2, v20

    move/from16 v6, v25

    const/4 v1, 0x7

    const/4 v5, 0x1

    goto/16 :goto_48

    :goto_1c5
    return-object v20

    :cond_1c6
    return-object v3
.end method
