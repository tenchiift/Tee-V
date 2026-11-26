###### Class a0.c (a0.c)
.class public final La0/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(La0/i;Ly/d;Ljava/util/ArrayList;I)V
    .registers 44
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La0/i;",
            "Ly/d;",
            "Ljava/util/ArrayList<",
            "La0/h;",
            ">;I)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    if-nez p3, :cond_10

    iget v2, v0, La0/i;->A0:I

    iget-object v3, v0, La0/i;->D0:[La0/d;

    const/4 v15, 0x0

    :goto_d
    move v13, v2

    move-object v14, v3

    goto :goto_16

    :cond_10
    iget v2, v0, La0/i;->B0:I

    iget-object v3, v0, La0/i;->C0:[La0/d;

    const/4 v15, 0x2

    goto :goto_d

    :goto_16
    const/4 v2, 0x0

    :goto_17
    if-ge v2, v13, :cond_6f0

    aget-object v3, v14, v2

    iget-boolean v4, v3, La0/d;->q:Z

    iget-object v5, v3, La0/d;->a:La0/h;

    iget-object v6, v5, La0/h;->R:[La0/e;

    sget-object v7, La0/h$a;->c:La0/h$a;

    const/16 v16, 0x0

    const/16 v8, 0x8

    const/16 v17, 0x0

    if-nez v4, :cond_160

    iget v4, v3, La0/d;->l:I

    mul-int/lit8 v18, v4, 0x2

    move-object v12, v5

    move-object/from16 v21, v12

    const/16 v19, 0x0

    :goto_34
    if-nez v19, :cond_128

    const/16 v22, 0x1

    iget v9, v3, La0/d;->i:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v3, La0/d;->i:I

    iget-object v9, v12, La0/h;->o0:[La0/h;

    iget-object v11, v12, La0/h;->R:[La0/e;

    aput-object v16, v9, v4

    iget-object v9, v12, La0/h;->n0:[La0/h;

    aput-object v16, v9, v4

    iget v9, v12, La0/h;->i0:I

    if-eq v9, v8, :cond_f4

    invoke-virtual {v12, v4}, La0/h;->j(I)La0/h$a;

    aget-object v9, v11, v18

    invoke-virtual {v9}, La0/e;->e()I

    add-int/lit8 v9, v18, 0x1

    aget-object v24, v11, v9

    invoke-virtual/range {v24 .. v24}, La0/e;->e()I

    aget-object v24, v11, v18

    invoke-virtual/range {v24 .. v24}, La0/e;->e()I

    aget-object v9, v11, v9

    invoke-virtual {v9}, La0/e;->e()I

    iget-object v9, v3, La0/d;->b:La0/h;

    if-nez v9, :cond_6b

    iput-object v12, v3, La0/d;->b:La0/h;

    :cond_6b
    iput-object v12, v3, La0/d;->d:La0/h;

    iget-object v9, v12, La0/h;->U:[La0/h$a;

    aget-object v9, v9, v4

    if-ne v9, v7, :cond_f4

    iget-object v8, v12, La0/h;->t:[I

    aget v8, v8, v4

    move/from16 v25, v2

    const/4 v2, 0x3

    if-eqz v8, :cond_85

    if-eq v8, v2, :cond_85

    const/4 v2, 0x2

    if-ne v8, v2, :cond_82

    goto :goto_85

    :cond_82
    move/from16 v28, v4

    goto :goto_d8

    :cond_85
    :goto_85
    iget v2, v3, La0/d;->j:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v3, La0/d;->j:I

    iget-object v2, v12, La0/h;->m0:[F

    aget v2, v2, v4

    cmpl-float v27, v2, v17

    if-lez v27, :cond_9c

    move/from16 v27, v2

    iget v2, v3, La0/d;->k:F

    add-float v2, v2, v27

    iput v2, v3, La0/d;->k:F

    goto :goto_9e

    :cond_9c
    move/from16 v27, v2

    :goto_9e
    iget v2, v12, La0/h;->i0:I

    move/from16 v28, v4

    const/16 v4, 0x8

    if-eq v2, v4, :cond_c8

    if-ne v9, v7, :cond_c8

    if-eqz v8, :cond_ad

    const/4 v2, 0x3

    if-ne v8, v2, :cond_c8

    :cond_ad
    cmpg-float v2, v27, v17

    if-gez v2, :cond_b5

    const/4 v2, 0x1

    iput-boolean v2, v3, La0/d;->n:Z

    goto :goto_b8

    :cond_b5
    const/4 v2, 0x1

    iput-boolean v2, v3, La0/d;->o:Z

    :goto_b8
    iget-object v2, v3, La0/d;->h:Ljava/util/ArrayList;

    if-nez v2, :cond_c3

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v3, La0/d;->h:Ljava/util/ArrayList;

    :cond_c3
    iget-object v2, v3, La0/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c8
    iget-object v2, v3, La0/d;->f:La0/h;

    if-nez v2, :cond_ce

    iput-object v12, v3, La0/d;->f:La0/h;

    :cond_ce
    iget-object v2, v3, La0/d;->g:La0/h;

    if-eqz v2, :cond_d6

    iget-object v2, v2, La0/h;->n0:[La0/h;

    aput-object v12, v2, v28

    :cond_d6
    iput-object v12, v3, La0/d;->g:La0/h;

    :goto_d8
    if-nez v28, :cond_e6

    iget v2, v12, La0/h;->r:I

    if-eqz v2, :cond_df

    goto :goto_f1

    :cond_df
    iget v2, v12, La0/h;->u:I

    if-nez v2, :cond_f1

    iget v2, v12, La0/h;->v:I

    goto :goto_f1

    :cond_e6
    iget v2, v12, La0/h;->s:I

    if-eqz v2, :cond_eb

    goto :goto_f1

    :cond_eb
    iget v2, v12, La0/h;->x:I

    if-nez v2, :cond_f1

    iget v2, v12, La0/h;->y:I

    :cond_f1
    :goto_f1
    move-object/from16 v2, v21

    goto :goto_f9

    :cond_f4
    move/from16 v25, v2

    move/from16 v28, v4

    goto :goto_f1

    :goto_f9
    if-eq v2, v12, :cond_ff

    iget-object v2, v2, La0/h;->o0:[La0/h;

    aput-object v12, v2, v28

    :cond_ff
    add-int/lit8 v2, v18, 0x1

    aget-object v2, v11, v2

    iget-object v2, v2, La0/e;->f:La0/e;

    if-eqz v2, :cond_115

    iget-object v2, v2, La0/e;->d:La0/h;

    iget-object v4, v2, La0/h;->R:[La0/e;

    aget-object v4, v4, v18

    iget-object v4, v4, La0/e;->f:La0/e;

    if-eqz v4, :cond_115

    iget-object v4, v4, La0/e;->d:La0/h;

    if-eq v4, v12, :cond_117

    :cond_115
    move-object/from16 v2, v16

    :cond_117
    if-eqz v2, :cond_11a

    goto :goto_11d

    :cond_11a
    move-object v2, v12

    const/16 v19, 0x1

    :goto_11d
    move-object/from16 v21, v12

    move/from16 v4, v28

    const/16 v8, 0x8

    move-object v12, v2

    move/from16 v2, v25

    goto/16 :goto_34

    :cond_128
    move/from16 v25, v2

    move/from16 v28, v4

    iget-object v2, v3, La0/d;->b:La0/h;

    if-eqz v2, :cond_137

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v18

    invoke-virtual {v2}, La0/e;->e()I

    :cond_137
    iget-object v2, v3, La0/d;->d:La0/h;

    if-eqz v2, :cond_144

    iget-object v2, v2, La0/h;->R:[La0/e;

    add-int/lit8 v18, v18, 0x1

    aget-object v2, v2, v18

    invoke-virtual {v2}, La0/e;->e()I

    :cond_144
    iput-object v12, v3, La0/d;->c:La0/h;

    if-nez v28, :cond_14f

    iget-boolean v2, v3, La0/d;->m:Z

    if-eqz v2, :cond_14f

    iput-object v12, v3, La0/d;->e:La0/h;

    goto :goto_151

    :cond_14f
    iput-object v5, v3, La0/d;->e:La0/h;

    :goto_151
    iget-boolean v2, v3, La0/d;->o:Z

    if-eqz v2, :cond_15b

    iget-boolean v2, v3, La0/d;->n:Z

    if-eqz v2, :cond_15b

    const/4 v2, 0x1

    goto :goto_15c

    :cond_15b
    const/4 v2, 0x0

    :goto_15c
    iput-boolean v2, v3, La0/d;->p:Z

    :goto_15e
    const/4 v2, 0x1

    goto :goto_163

    :cond_160
    move/from16 v25, v2

    goto :goto_15e

    :goto_163
    iput-boolean v2, v3, La0/d;->q:Z

    if-eqz v10, :cond_176

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16e

    goto :goto_176

    :cond_16e
    move/from16 v38, v13

    const/16 v20, 0x0

    const/16 v23, 0x2

    goto/16 :goto_6e4

    :cond_176
    :goto_176
    iget-object v11, v3, La0/d;->c:La0/h;

    iget-object v12, v3, La0/d;->b:La0/h;

    iget-object v2, v3, La0/d;->d:La0/h;

    iget-object v4, v3, La0/d;->e:La0/h;

    iget v8, v3, La0/d;->k:F

    iget-object v9, v0, La0/h;->U:[La0/h$a;

    move-object/from16 v18, v6

    iget-object v6, v0, La0/h;->R:[La0/e;

    aget-object v9, v9, p3

    move-object/from16 v19, v6

    sget-object v6, La0/h$a;->b:La0/h$a;

    if-ne v9, v6, :cond_190

    const/4 v6, 0x1

    goto :goto_191

    :cond_190
    const/4 v6, 0x0

    :goto_191
    if-nez p3, :cond_1b8

    iget v9, v4, La0/h;->k0:I

    if-nez v9, :cond_19d

    const/16 v22, 0x1

    :goto_199
    move/from16 v21, v6

    const/4 v6, 0x1

    goto :goto_1a0

    :cond_19d
    const/16 v22, 0x0

    goto :goto_199

    :goto_1a0
    if-ne v9, v6, :cond_1a6

    const/16 v23, 0x1

    :goto_1a4
    const/4 v6, 0x2

    goto :goto_1a9

    :cond_1a6
    const/16 v23, 0x0

    goto :goto_1a4

    :goto_1a9
    if-ne v9, v6, :cond_1ad

    const/4 v9, 0x1

    goto :goto_1ae

    :cond_1ad
    const/4 v9, 0x0

    :goto_1ae
    move-object v6, v5

    move/from16 v29, v8

    move/from16 v26, v22

    :goto_1b3
    move/from16 v27, v23

    const/16 v23, 0x0

    goto :goto_1d8

    :cond_1b8
    move/from16 v21, v6

    const/4 v6, 0x2

    iget v9, v4, La0/h;->l0:I

    if-nez v9, :cond_1c3

    const/16 v26, 0x1

    :goto_1c1
    const/4 v6, 0x1

    goto :goto_1c6

    :cond_1c3
    const/16 v26, 0x0

    goto :goto_1c1

    :goto_1c6
    if-ne v9, v6, :cond_1cc

    const/16 v23, 0x1

    :goto_1ca
    const/4 v6, 0x2

    goto :goto_1cf

    :cond_1cc
    const/16 v23, 0x0

    goto :goto_1ca

    :goto_1cf
    if-ne v9, v6, :cond_1d3

    const/4 v9, 0x1

    goto :goto_1d4

    :cond_1d3
    const/4 v9, 0x0

    :goto_1d4
    move-object v6, v5

    move/from16 v29, v8

    goto :goto_1b3

    :goto_1d8
    if-nez v23, :cond_2a6

    iget-object v8, v6, La0/h;->R:[La0/e;

    move-object/from16 v33, v8

    iget-object v8, v6, La0/h;->U:[La0/h$a;

    move-object/from16 v34, v8

    aget-object v8, v33, v15

    if-eqz v9, :cond_1e9

    const/16 v31, 0x1

    goto :goto_1eb

    :cond_1e9
    const/16 v31, 0x4

    :goto_1eb
    invoke-virtual {v8}, La0/e;->e()I

    move-result v35

    move/from16 v36, v9

    aget-object v9, v34, p3

    if-ne v9, v7, :cond_1fe

    iget-object v9, v6, La0/h;->t:[I

    aget v9, v9, p3

    if-nez v9, :cond_1fe

    const/16 v37, 0x1

    goto :goto_200

    :cond_1fe
    const/16 v37, 0x0

    :goto_200
    iget-object v9, v8, La0/e;->f:La0/e;

    if-eqz v9, :cond_20c

    if-eq v6, v5, :cond_20c

    invoke-virtual {v9}, La0/e;->e()I

    move-result v9

    add-int v35, v9, v35

    :cond_20c
    move/from16 v9, v35

    if-eqz v36, :cond_216

    if-eq v6, v5, :cond_216

    if-eq v6, v12, :cond_216

    const/16 v31, 0x8

    :cond_216
    move-object/from16 v35, v5

    iget-object v5, v8, La0/e;->f:La0/e;

    if-eqz v5, :cond_252

    if-ne v6, v12, :cond_229

    iget-object v10, v8, La0/e;->i:Ly/f;

    iget-object v5, v5, La0/e;->i:Ly/f;

    move/from16 v38, v13

    const/4 v13, 0x6

    invoke-virtual {v1, v10, v5, v9, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_234

    :cond_229
    move/from16 v38, v13

    iget-object v10, v8, La0/e;->i:Ly/f;

    iget-object v5, v5, La0/e;->i:Ly/f;

    const/16 v13, 0x8

    invoke-virtual {v1, v10, v5, v9, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    :goto_234
    if-eqz v37, :cond_23a

    if-nez v36, :cond_23a

    const/16 v31, 0x5

    :cond_23a
    if-ne v6, v12, :cond_246

    if-eqz v36, :cond_246

    iget-object v5, v6, La0/h;->T:[Z

    aget-boolean v5, v5, p3

    if-eqz v5, :cond_246

    const/4 v5, 0x5

    goto :goto_248

    :cond_246
    move/from16 v5, v31

    :goto_248
    iget-object v10, v8, La0/e;->i:Ly/f;

    iget-object v8, v8, La0/e;->f:La0/e;

    iget-object v8, v8, La0/e;->i:Ly/f;

    invoke-virtual {v1, v10, v8, v9, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    goto :goto_254

    :cond_252
    move/from16 v38, v13

    :goto_254
    if-eqz v21, :cond_27e

    iget v5, v6, La0/h;->i0:I

    const/16 v13, 0x8

    if-eq v5, v13, :cond_270

    aget-object v5, v34, p3

    if-ne v5, v7, :cond_270

    add-int/lit8 v5, v15, 0x1

    aget-object v5, v33, v5

    iget-object v5, v5, La0/e;->i:Ly/f;

    aget-object v8, v33, v15

    iget-object v8, v8, La0/e;->i:Ly/f;

    const/4 v9, 0x0

    const/4 v10, 0x5

    invoke-virtual {v1, v5, v8, v9, v10}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_271

    :cond_270
    const/4 v9, 0x0

    :goto_271
    aget-object v5, v33, v15

    iget-object v5, v5, La0/e;->i:Ly/f;

    aget-object v8, v19, v15

    iget-object v8, v8, La0/e;->i:Ly/f;

    const/16 v13, 0x8

    invoke-virtual {v1, v5, v8, v9, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_27e
    add-int/lit8 v5, v15, 0x1

    aget-object v5, v33, v5

    iget-object v5, v5, La0/e;->f:La0/e;

    if-eqz v5, :cond_294

    iget-object v5, v5, La0/e;->d:La0/h;

    iget-object v8, v5, La0/h;->R:[La0/e;

    aget-object v8, v8, v15

    iget-object v8, v8, La0/e;->f:La0/e;

    if-eqz v8, :cond_294

    iget-object v8, v8, La0/e;->d:La0/h;

    if-eq v8, v6, :cond_296

    :cond_294
    move-object/from16 v5, v16

    :cond_296
    if-eqz v5, :cond_29a

    move-object v6, v5

    goto :goto_29c

    :cond_29a
    const/16 v23, 0x1

    :goto_29c
    move-object/from16 v10, p2

    move-object/from16 v5, v35

    move/from16 v9, v36

    move/from16 v13, v38

    goto/16 :goto_1d8

    :cond_2a6
    move/from16 v36, v9

    move/from16 v38, v13

    if-eqz v2, :cond_306

    iget-object v5, v11, La0/h;->R:[La0/e;

    add-int/lit8 v6, v15, 0x1

    aget-object v5, v5, v6

    iget-object v5, v5, La0/e;->f:La0/e;

    if-eqz v5, :cond_306

    iget-object v5, v2, La0/h;->R:[La0/e;

    aget-object v5, v5, v6

    iget-object v8, v2, La0/h;->U:[La0/h$a;

    aget-object v8, v8, p3

    if-ne v8, v7, :cond_2dc

    iget-object v7, v2, La0/h;->t:[I

    aget v7, v7, p3

    if-nez v7, :cond_2dc

    if-nez v36, :cond_2dc

    iget-object v7, v5, La0/e;->f:La0/e;

    iget-object v8, v7, La0/e;->d:La0/h;

    if-ne v8, v0, :cond_2dc

    iget-object v8, v5, La0/e;->i:Ly/f;

    iget-object v7, v7, La0/e;->i:Ly/f;

    invoke-virtual {v5}, La0/e;->e()I

    move-result v9

    neg-int v9, v9

    const/4 v10, 0x5

    invoke-virtual {v1, v8, v7, v9, v10}, Ly/d;->e(Ly/f;Ly/f;II)V

    goto :goto_2f2

    :cond_2dc
    const/4 v10, 0x5

    if-eqz v36, :cond_2f2

    iget-object v7, v5, La0/e;->f:La0/e;

    iget-object v8, v7, La0/e;->d:La0/h;

    if-ne v8, v0, :cond_2f2

    iget-object v8, v5, La0/e;->i:Ly/f;

    iget-object v7, v7, La0/e;->i:Ly/f;

    invoke-virtual {v5}, La0/e;->e()I

    move-result v9

    neg-int v9, v9

    const/4 v13, 0x4

    invoke-virtual {v1, v8, v7, v9, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_2f2
    :goto_2f2
    iget-object v7, v5, La0/e;->i:Ly/f;

    iget-object v8, v11, La0/h;->R:[La0/e;

    aget-object v6, v8, v6

    iget-object v6, v6, La0/e;->f:La0/e;

    iget-object v6, v6, La0/e;->i:Ly/f;

    invoke-virtual {v5}, La0/e;->e()I

    move-result v5

    neg-int v5, v5

    const/4 v13, 0x6

    invoke-virtual {v1, v7, v6, v5, v13}, Ly/d;->g(Ly/f;Ly/f;II)V

    goto :goto_307

    :cond_306
    const/4 v10, 0x5

    :goto_307
    if-eqz v21, :cond_31e

    add-int/lit8 v5, v15, 0x1

    aget-object v6, v19, v5

    iget-object v6, v6, La0/e;->i:Ly/f;

    iget-object v7, v11, La0/h;->R:[La0/e;

    aget-object v5, v7, v5

    iget-object v7, v5, La0/e;->i:Ly/f;

    invoke-virtual {v5}, La0/e;->e()I

    move-result v5

    const/16 v13, 0x8

    invoke-virtual {v1, v6, v7, v5, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_31e
    iget-object v5, v3, La0/d;->h:Ljava/util/ArrayList;

    if-eqz v5, :cond_43d

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_43d

    iget-boolean v8, v3, La0/d;->n:Z

    if-eqz v8, :cond_335

    iget-boolean v8, v3, La0/d;->p:Z

    if-nez v8, :cond_335

    iget v8, v3, La0/d;->j:I

    int-to-float v8, v8

    goto :goto_337

    :cond_335
    move/from16 v8, v29

    :goto_337
    move-object/from16 v13, v16

    const/4 v9, 0x0

    const/16 v19, 0x0

    :goto_33c
    if-ge v9, v6, :cond_43d

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v7, v21

    check-cast v7, La0/h;

    iget-object v10, v7, La0/h;->m0:[F

    iget-object v0, v7, La0/h;->R:[La0/e;

    aget v10, v10, p3

    move-object/from16 v21, v0

    cmpg-float v23, v10, v17

    if-gez v23, :cond_36d

    iget-boolean v10, v3, La0/d;->p:Z

    if-eqz v10, :cond_36b

    add-int/lit8 v0, v15, 0x1

    aget-object v0, v21, v0

    iget-object v0, v0, La0/e;->i:Ly/f;

    aget-object v7, v21, v15

    iget-object v7, v7, La0/e;->i:Ly/f;

    move-object/from16 v23, v5

    const/4 v5, 0x4

    const/4 v10, 0x0

    invoke-virtual {v1, v0, v7, v10, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    move/from16 v20, v9

    const/4 v9, 0x0

    goto :goto_386

    :cond_36b
    const/high16 v10, 0x3f800000    # 1.0f

    :cond_36d
    move-object/from16 v23, v5

    const/4 v5, 0x4

    cmpl-float v29, v10, v17

    if-nez v29, :cond_38c

    add-int/lit8 v0, v15, 0x1

    aget-object v0, v21, v0

    iget-object v0, v0, La0/e;->i:Ly/f;

    aget-object v7, v21, v15

    iget-object v7, v7, La0/e;->i:Ly/f;

    move/from16 v20, v9

    const/4 v9, 0x0

    const/16 v10, 0x8

    invoke-virtual {v1, v0, v7, v9, v10}, Ly/d;->e(Ly/f;Ly/f;II)V

    :goto_386
    move/from16 v21, v6

    move/from16 v34, v8

    goto/16 :goto_42f

    :cond_38c
    move/from16 v20, v9

    const/4 v9, 0x0

    if-eqz v13, :cond_425

    iget-object v13, v13, La0/h;->R:[La0/e;

    aget-object v5, v13, v15

    iget-object v5, v5, La0/e;->i:Ly/f;

    add-int/lit8 v30, v15, 0x1

    aget-object v13, v13, v30

    iget-object v13, v13, La0/e;->i:Ly/f;

    aget-object v9, v21, v15

    iget-object v9, v9, La0/e;->i:Ly/f;

    aget-object v0, v21, v30

    iget-object v0, v0, La0/e;->i:Ly/f;

    move/from16 v21, v6

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v6

    move-object/from16 v30, v7

    const/4 v7, 0x0

    iput v7, v6, Ly/b;->b:F

    const/16 v17, 0x0

    const/high16 v7, -0x40800000    # -1.0f

    cmpl-float v35, v8, v17

    if-eqz v35, :cond_3bc

    cmpl-float v35, v19, v10

    if-nez v35, :cond_3c5

    :cond_3bc
    move/from16 v34, v8

    move/from16 v19, v10

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    goto :goto_40d

    :cond_3c5
    cmpl-float v35, v19, v17

    if-nez v35, :cond_3da

    iget-object v0, v6, Ly/b;->d:Ly/b$a;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-interface {v0, v5, v9}, Ly/b$a;->j(Ly/f;F)V

    iget-object v0, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, v13, v7}, Ly/b$a;->j(Ly/f;F)V

    :goto_3d5
    move/from16 v34, v8

    move/from16 v19, v10

    goto :goto_421

    :cond_3da
    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v29, :cond_3eb

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v9, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    const/high16 v7, -0x40800000    # -1.0f

    invoke-interface {v5, v0, v7}, Ly/b$a;->j(Ly/f;F)V

    goto :goto_3d5

    :cond_3eb
    div-float v19, v19, v8

    div-float v29, v10, v8

    move/from16 v34, v8

    div-float v8, v19, v29

    move/from16 v19, v10

    iget-object v10, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v10, v5, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    const/high16 v10, -0x40800000    # -1.0f

    invoke-interface {v5, v13, v10}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v0, v8}, Ly/b$a;->j(Ly/f;F)V

    iget-object v0, v6, Ly/b;->d:Ly/b$a;

    neg-float v5, v8

    invoke-interface {v0, v9, v5}, Ly/b$a;->j(Ly/f;F)V

    goto :goto_421

    :goto_40d
    iget-object v8, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v8, v5, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v13, v10}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v0, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v0, v6, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, v9, v10}, Ly/b$a;->j(Ly/f;F)V

    :goto_421
    invoke-virtual {v1, v6}, Ly/d;->c(Ly/b;)V

    goto :goto_42d

    :cond_425
    move/from16 v21, v6

    move-object/from16 v30, v7

    move/from16 v34, v8

    move/from16 v19, v10

    :goto_42d
    move-object/from16 v13, v30

    :goto_42f
    add-int/lit8 v9, v20, 0x1

    move/from16 v6, v21

    move-object/from16 v5, v23

    move/from16 v8, v34

    const/4 v7, 0x1

    const/4 v10, 0x5

    move-object/from16 v0, p0

    goto/16 :goto_33c

    :cond_43d
    if-eqz v12, :cond_444

    if-eq v12, v2, :cond_44a

    if-eqz v36, :cond_444

    goto :goto_44a

    :cond_444
    move-object v0, v2

    const/16 v20, 0x0

    const/16 v23, 0x2

    goto :goto_4a0

    :cond_44a
    :goto_44a
    aget-object v0, v18, v15

    iget-object v3, v11, La0/h;->R:[La0/e;

    add-int/lit8 v5, v15, 0x1

    aget-object v3, v3, v5

    iget-object v0, v0, La0/e;->f:La0/e;

    if-eqz v0, :cond_459

    iget-object v0, v0, La0/e;->i:Ly/f;

    goto :goto_45b

    :cond_459
    move-object/from16 v0, v16

    :goto_45b
    iget-object v6, v3, La0/e;->f:La0/e;

    if-eqz v6, :cond_462

    iget-object v6, v6, La0/e;->i:Ly/f;

    goto :goto_464

    :cond_462
    move-object/from16 v6, v16

    :goto_464
    iget-object v7, v12, La0/h;->R:[La0/e;

    aget-object v7, v7, v15

    if-eqz v2, :cond_46e

    iget-object v3, v2, La0/h;->R:[La0/e;

    aget-object v3, v3, v5

    :cond_46e
    if-eqz v0, :cond_497

    if-eqz v6, :cond_497

    if-nez p3, :cond_478

    iget v4, v4, La0/h;->f0:F

    :goto_476
    move v5, v4

    goto :goto_47b

    :cond_478
    iget v4, v4, La0/h;->g0:F

    goto :goto_476

    :goto_47b
    invoke-virtual {v7}, La0/e;->e()I

    move-result v4

    invoke-virtual {v3}, La0/e;->e()I

    move-result v8

    iget-object v7, v7, La0/e;->i:Ly/f;

    iget-object v3, v3, La0/e;->i:Ly/f;

    const/4 v9, 0x7

    move-object/from16 v20, v3

    move-object v3, v0

    move-object v0, v2

    move-object v2, v7

    move-object/from16 v7, v20

    const/16 v20, 0x0

    const/16 v23, 0x2

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    goto :goto_49c

    :cond_497
    move-object v0, v2

    const/16 v20, 0x0

    const/16 v23, 0x2

    :cond_49c
    :goto_49c
    move-object/from16 v1, p1

    goto/16 :goto_68b

    :goto_4a0
    if-eqz v26, :cond_57e

    if-eqz v12, :cond_57e

    iget v1, v3, La0/d;->j:I

    if-lez v1, :cond_4af

    iget v2, v3, La0/d;->i:I

    if-ne v2, v1, :cond_4af

    const/16 v22, 0x1

    goto :goto_4b1

    :cond_4af
    const/16 v22, 0x0

    :goto_4b1
    move-object v10, v12

    move-object v13, v10

    :goto_4b3
    if-eqz v10, :cond_49c

    iget-object v1, v10, La0/h;->R:[La0/e;

    iget-object v2, v10, La0/h;->o0:[La0/h;

    aget-object v2, v2, p3

    :goto_4bb
    if-eqz v2, :cond_4c8

    iget v3, v2, La0/h;->i0:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_4ca

    iget-object v2, v2, La0/h;->o0:[La0/h;

    aget-object v2, v2, p3

    goto :goto_4bb

    :cond_4c8
    const/16 v4, 0x8

    :cond_4ca
    if-nez v2, :cond_4db

    if-ne v10, v0, :cond_4cf

    goto :goto_4db

    :cond_4cf
    move-object/from16 v17, v2

    move-object/from16 v19, v18

    const/16 v32, 0x5

    move-object/from16 v18, v13

    const/16 v13, 0x8

    goto/16 :goto_570

    :cond_4db
    :goto_4db
    aget-object v3, v1, v15

    iget-object v5, v3, La0/e;->i:Ly/f;

    iget-object v6, v3, La0/e;->f:La0/e;

    if-eqz v6, :cond_4e6

    iget-object v6, v6, La0/e;->i:Ly/f;

    goto :goto_4e8

    :cond_4e6
    move-object/from16 v6, v16

    :goto_4e8
    if-eq v13, v10, :cond_4f3

    iget-object v6, v13, La0/h;->R:[La0/e;

    add-int/lit8 v7, v15, 0x1

    aget-object v6, v6, v7

    iget-object v6, v6, La0/e;->i:Ly/f;

    goto :goto_500

    :cond_4f3
    if-ne v10, v12, :cond_500

    aget-object v6, v18, v15

    iget-object v6, v6, La0/e;->f:La0/e;

    if-eqz v6, :cond_4fe

    iget-object v6, v6, La0/e;->i:Ly/f;

    goto :goto_500

    :cond_4fe
    move-object/from16 v6, v16

    :cond_500
    :goto_500
    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    add-int/lit8 v7, v15, 0x1

    aget-object v8, v1, v7

    invoke-virtual {v8}, La0/e;->e()I

    move-result v8

    if-eqz v2, :cond_515

    iget-object v9, v2, La0/h;->R:[La0/e;

    aget-object v9, v9, v15

    iget-object v4, v9, La0/e;->i:Ly/f;

    goto :goto_522

    :cond_515
    iget-object v4, v11, La0/h;->R:[La0/e;

    aget-object v4, v4, v7

    iget-object v9, v4, La0/e;->f:La0/e;

    if-eqz v9, :cond_520

    iget-object v4, v9, La0/e;->i:Ly/f;

    goto :goto_522

    :cond_520
    move-object/from16 v4, v16

    :goto_522
    aget-object v1, v1, v7

    iget-object v1, v1, La0/e;->i:Ly/f;

    if-eqz v9, :cond_52d

    invoke-virtual {v9}, La0/e;->e()I

    move-result v9

    add-int/2addr v8, v9

    :cond_52d
    iget-object v9, v13, La0/h;->R:[La0/e;

    aget-object v9, v9, v7

    invoke-virtual {v9}, La0/e;->e()I

    move-result v9

    add-int/2addr v9, v3

    if-eqz v5, :cond_4cf

    if-eqz v6, :cond_4cf

    if-eqz v4, :cond_4cf

    if-eqz v1, :cond_4cf

    if-ne v10, v12, :cond_548

    iget-object v3, v12, La0/h;->R:[La0/e;

    aget-object v3, v3, v15

    invoke-virtual {v3}, La0/e;->e()I

    move-result v9

    :cond_548
    if-ne v10, v0, :cond_552

    iget-object v3, v0, La0/h;->R:[La0/e;

    aget-object v3, v3, v7

    invoke-virtual {v3}, La0/e;->e()I

    move-result v8

    :cond_552
    move-object v3, v6

    move-object v6, v4

    move v4, v9

    if-eqz v22, :cond_55c

    const/16 v9, 0x8

    :goto_559
    move-object v7, v2

    move-object v2, v5

    goto :goto_55e

    :cond_55c
    const/4 v9, 0x5

    goto :goto_559

    :goto_55e
    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v17, v7

    move-object/from16 v19, v18

    const/16 v32, 0x5

    move-object v7, v1

    move-object/from16 v18, v13

    const/16 v13, 0x8

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    :goto_570
    iget v1, v10, La0/h;->i0:I

    if-eq v1, v13, :cond_576

    move-object/from16 v18, v10

    :cond_576
    move-object/from16 v10, v17

    move-object/from16 v13, v18

    move-object/from16 v18, v19

    goto/16 :goto_4b3

    :cond_57e
    move-object/from16 v19, v18

    const/16 v13, 0x8

    if-eqz v27, :cond_49c

    if-eqz v12, :cond_49c

    iget v1, v3, La0/d;->j:I

    if-lez v1, :cond_591

    iget v2, v3, La0/d;->i:I

    if-ne v2, v1, :cond_591

    const/16 v22, 0x1

    goto :goto_593

    :cond_591
    const/16 v22, 0x0

    :goto_593
    move-object v1, v12

    move-object v10, v1

    :goto_595
    if-eqz v10, :cond_63c

    iget-object v2, v10, La0/h;->R:[La0/e;

    iget-object v3, v10, La0/h;->o0:[La0/h;

    aget-object v3, v3, p3

    :goto_59d
    if-eqz v3, :cond_5a8

    iget v4, v3, La0/h;->i0:I

    if-ne v4, v13, :cond_5a8

    iget-object v3, v3, La0/h;->o0:[La0/h;

    aget-object v3, v3, p3

    goto :goto_59d

    :cond_5a8
    if-eq v10, v12, :cond_62a

    if-eq v10, v0, :cond_62a

    if-eqz v3, :cond_62a

    if-ne v3, v0, :cond_5b2

    move-object/from16 v3, v16

    :cond_5b2
    aget-object v4, v2, v15

    move-object v5, v2

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v6, v1, La0/h;->R:[La0/e;

    add-int/lit8 v7, v15, 0x1

    aget-object v6, v6, v7

    iget-object v6, v6, La0/e;->i:Ly/f;

    invoke-virtual {v4}, La0/e;->e()I

    move-result v4

    aget-object v8, v5, v7

    invoke-virtual {v8}, La0/e;->e()I

    move-result v8

    if-eqz v3, :cond_5db

    iget-object v5, v3, La0/h;->R:[La0/e;

    aget-object v5, v5, v15

    iget-object v9, v5, La0/e;->i:Ly/f;

    iget-object v13, v5, La0/e;->f:La0/e;

    if-eqz v13, :cond_5d8

    iget-object v13, v13, La0/e;->i:Ly/f;

    goto :goto_5f0

    :cond_5d8
    move-object/from16 v13, v16

    goto :goto_5f0

    :cond_5db
    iget-object v9, v0, La0/h;->R:[La0/e;

    aget-object v9, v9, v15

    if-eqz v9, :cond_5e4

    iget-object v13, v9, La0/e;->i:Ly/f;

    goto :goto_5e6

    :cond_5e4
    move-object/from16 v13, v16

    :goto_5e6
    aget-object v5, v5, v7

    iget-object v5, v5, La0/e;->i:Ly/f;

    move-object/from16 v39, v13

    move-object v13, v5

    move-object v5, v9

    move-object/from16 v9, v39

    :goto_5f0
    if-eqz v5, :cond_5f7

    invoke-virtual {v5}, La0/e;->e()I

    move-result v5

    add-int/2addr v8, v5

    :cond_5f7
    iget-object v5, v1, La0/h;->R:[La0/e;

    aget-object v5, v5, v7

    invoke-virtual {v5}, La0/e;->e()I

    move-result v5

    add-int/2addr v4, v5

    move-object v5, v3

    move-object v3, v6

    move-object v6, v9

    if-eqz v22, :cond_608

    const/16 v9, 0x8

    goto :goto_609

    :cond_608
    const/4 v9, 0x4

    :goto_609
    if-eqz v2, :cond_620

    if-eqz v3, :cond_620

    if-eqz v6, :cond_620

    if-eqz v13, :cond_620

    move-object v7, v5

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v17, v7

    move-object v7, v13

    const/16 v31, 0x4

    move-object v13, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    goto :goto_627

    :cond_620
    move-object v13, v1

    move-object/from16 v17, v5

    const/16 v31, 0x4

    move-object/from16 v1, p1

    :goto_627
    move-object/from16 v3, v17

    goto :goto_62f

    :cond_62a
    move-object v13, v1

    const/16 v31, 0x4

    move-object/from16 v1, p1

    :goto_62f
    iget v2, v10, La0/h;->i0:I

    const/16 v4, 0x8

    if-eq v2, v4, :cond_636

    move-object v13, v10

    :cond_636
    move-object v10, v3

    move-object v1, v13

    const/16 v13, 0x8

    goto/16 :goto_595

    :cond_63c
    move-object/from16 v1, p1

    iget-object v2, v12, La0/h;->R:[La0/e;

    aget-object v2, v2, v15

    aget-object v3, v19, v15

    iget-object v3, v3, La0/e;->f:La0/e;

    iget-object v4, v0, La0/h;->R:[La0/e;

    add-int/lit8 v5, v15, 0x1

    aget-object v10, v4, v5

    iget-object v4, v11, La0/h;->R:[La0/e;

    aget-object v4, v4, v5

    iget-object v13, v4, La0/e;->f:La0/e;

    const/4 v9, 0x5

    if-eqz v3, :cond_67b

    if-eq v12, v0, :cond_663

    iget-object v4, v2, La0/e;->i:Ly/f;

    iget-object v3, v3, La0/e;->i:Ly/f;

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    invoke-virtual {v1, v4, v3, v2, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    goto :goto_67b

    :cond_663
    if-eqz v13, :cond_67b

    move-object v4, v2

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v3, v3, La0/e;->i:Ly/f;

    invoke-virtual {v4}, La0/e;->e()I

    move-result v4

    iget-object v6, v10, La0/e;->i:Ly/f;

    iget-object v7, v13, La0/e;->i:Ly/f;

    invoke-virtual {v10}, La0/e;->e()I

    move-result v8

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    :cond_67b
    :goto_67b
    if-eqz v13, :cond_68b

    if-eq v12, v0, :cond_68b

    iget-object v2, v10, La0/e;->i:Ly/f;

    iget-object v3, v13, La0/e;->i:Ly/f;

    invoke-virtual {v10}, La0/e;->e()I

    move-result v4

    neg-int v4, v4

    invoke-virtual {v1, v2, v3, v4, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_68b
    :goto_68b
    if-nez v26, :cond_68f

    if-eqz v27, :cond_6e4

    :cond_68f
    if-eqz v12, :cond_6e4

    if-eq v12, v0, :cond_6e4

    iget-object v2, v12, La0/h;->R:[La0/e;

    aget-object v3, v2, v15

    if-nez v0, :cond_69a

    move-object v0, v12

    :cond_69a
    iget-object v4, v0, La0/h;->R:[La0/e;

    add-int/lit8 v5, v15, 0x1

    aget-object v6, v4, v5

    iget-object v7, v3, La0/e;->f:La0/e;

    if-eqz v7, :cond_6a7

    iget-object v7, v7, La0/e;->i:Ly/f;

    goto :goto_6a9

    :cond_6a7
    move-object/from16 v7, v16

    :goto_6a9
    iget-object v8, v6, La0/e;->f:La0/e;

    if-eqz v8, :cond_6b0

    iget-object v8, v8, La0/e;->i:Ly/f;

    goto :goto_6b2

    :cond_6b0
    move-object/from16 v8, v16

    :goto_6b2
    if-eq v11, v0, :cond_6c2

    iget-object v8, v11, La0/h;->R:[La0/e;

    aget-object v8, v8, v5

    iget-object v8, v8, La0/e;->f:La0/e;

    if-eqz v8, :cond_6c0

    iget-object v8, v8, La0/e;->i:Ly/f;

    move-object/from16 v16, v8

    :cond_6c0
    move-object/from16 v8, v16

    :cond_6c2
    if-ne v12, v0, :cond_6c6

    aget-object v6, v2, v5

    :cond_6c6
    if-eqz v7, :cond_6e4

    if-eqz v8, :cond_6e4

    move-object v0, v4

    invoke-virtual {v3}, La0/e;->e()I

    move-result v4

    aget-object v0, v0, v5

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    iget-object v2, v3, La0/e;->i:Ly/f;

    iget-object v3, v6, La0/e;->i:Ly/f;

    const/4 v9, 0x5

    const/high16 v5, 0x3f000000    # 0.5f

    move-object v6, v7

    move-object v7, v3

    move-object v3, v6

    move-object v6, v8

    move v8, v0

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    :cond_6e4
    :goto_6e4
    add-int/lit8 v2, v25, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    move/from16 v13, v38

    goto/16 :goto_17

    :cond_6f0
    return-void
.end method
