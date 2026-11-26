###### Class b0.e (b0.e)
.class public final Lb0/e;
.super Ljava/lang/Object;


# instance fields
.field public a:La0/i;

.field public b:Z

.field public c:Z

.field public d:La0/i;

.field public e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb0/p;",
            ">;"
        }
    .end annotation
.end field

.field public f:Lb0/b$b;

.field public g:Lb0/b$a;

.field public h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb0/m;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V
    .registers 14

    iget-object p1, p1, Lb0/f;->d:Lb0/p;

    iget-object v0, p1, Lb0/p;->c:Lb0/m;

    iget-object v1, p1, Lb0/p;->i:Lb0/f;

    iget-object v2, p1, Lb0/p;->h:Lb0/f;

    if-nez v0, :cond_db

    iget-object v0, p0, Lb0/e;->a:La0/i;

    iget-object v3, v0, La0/h;->d:Lb0/l;

    if-eq p1, v3, :cond_db

    iget-object v0, v0, La0/h;->e:Lb0/n;

    if-ne p1, v0, :cond_16

    goto/16 :goto_db

    :cond_16
    if-nez p4, :cond_2c

    new-instance p4, Lb0/m;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p4, Lb0/m;->a:Lb0/p;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p4, Lb0/m;->b:Ljava/util/ArrayList;

    iput-object p1, p4, Lb0/m;->a:Lb0/p;

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2c
    iput-object p4, p1, Lb0/p;->c:Lb0/m;

    iget-object v0, p4, Lb0/m;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_3b
    :goto_3b
    if-ge v5, v3, :cond_4f

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lb0/d;

    instance-of v7, v6, Lb0/f;

    if-eqz v7, :cond_3b

    check-cast v6, Lb0/f;

    invoke-virtual {p0, v6, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_3b

    :cond_4f
    iget-object v0, v1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_56
    :goto_56
    if-ge v5, v3, :cond_6a

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lb0/d;

    instance-of v7, v6, Lb0/f;

    if-eqz v7, :cond_56

    check-cast v6, Lb0/f;

    invoke-virtual {p0, v6, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_56

    :cond_6a
    const/4 v0, 0x1

    if-ne p2, v0, :cond_91

    instance-of v3, p1, Lb0/n;

    if-eqz v3, :cond_91

    move-object v3, p1

    check-cast v3, Lb0/n;

    iget-object v3, v3, Lb0/n;->k:Lb0/f;

    iget-object v3, v3, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :cond_7d
    :goto_7d
    if-ge v6, v5, :cond_91

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lb0/d;

    instance-of v8, v7, Lb0/f;

    if-eqz v8, :cond_7d

    check-cast v7, Lb0/f;

    invoke-virtual {p0, v7, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_7d

    :cond_91
    iget-object v2, v2, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_98
    if-ge v5, v3, :cond_a6

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lb0/f;

    invoke-virtual {p0, v6, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_98

    :cond_a6
    iget-object v1, v1, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_ad
    if-ge v3, v2, :cond_bb

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lb0/f;

    invoke-virtual {p0, v5, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_ad

    :cond_bb
    if-ne p2, v0, :cond_db

    instance-of v0, p1, Lb0/n;

    if-eqz v0, :cond_db

    check-cast p1, Lb0/n;

    iget-object p1, p1, Lb0/n;->k:Lb0/f;

    iget-object p1, p1, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_cb
    if-ge v4, v0, :cond_db

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    check-cast v1, Lb0/f;

    :try_start_d5
    invoke-virtual {p0, v1, p2, p3, p4}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_d9

    goto :goto_cb

    :catchall_d9
    move-exception p1

    throw p1

    :cond_db
    :goto_db
    return-void
.end method

.method public final b(La0/i;)V
    .registers 27

    move-object/from16 v0, p1

    iget-object v1, v0, La0/p;->r0:Ljava/util/ArrayList;

    iget-object v2, v0, La0/h;->U:[La0/h$a;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    if-ge v5, v3, :cond_340

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v8, v6

    check-cast v8, La0/h;

    iget-object v6, v8, La0/h;->U:[La0/h$a;

    iget-object v7, v8, La0/h;->R:[La0/e;

    iget-object v9, v8, La0/h;->M:La0/e;

    iget-object v10, v8, La0/h;->K:La0/e;

    iget-object v11, v8, La0/h;->L:La0/e;

    iget-object v12, v8, La0/h;->J:La0/e;

    aget-object v13, v6, v4

    const/4 v14, 0x1

    aget-object v6, v6, v14

    iget v15, v8, La0/h;->i0:I

    const/16 v16, 0x0

    const/16 v4, 0x8

    if-ne v15, v4, :cond_34

    iput-boolean v14, v8, La0/h;->a:Z

    :goto_32
    const/4 v4, 0x0

    goto :goto_c

    :cond_34
    iget v4, v8, La0/h;->w:F

    const/high16 v17, 0x3f800000    # 1.0f

    sget-object v15, La0/h$a;->c:La0/h$a;

    const/4 v14, 0x2

    cmpg-float v18, v4, v17

    if-gez v18, :cond_43

    if-ne v13, v15, :cond_43

    iput v14, v8, La0/h;->r:I

    :cond_43
    iget v14, v8, La0/h;->z:F

    cmpg-float v19, v14, v17

    if-gez v19, :cond_4e

    if-ne v6, v15, :cond_4e

    const/4 v0, 0x2

    iput v0, v8, La0/h;->s:I

    :cond_4e
    iget v0, v8, La0/h;->Y:F

    const/16 v19, 0x0

    move/from16 v20, v0

    sget-object v0, La0/h$a;->b:La0/h$a;

    move-object/from16 v22, v1

    sget-object v1, La0/h$a;->a:La0/h$a;

    cmpl-float v19, v20, v19

    if-lez v19, :cond_8d

    if-ne v13, v15, :cond_68

    if-eq v6, v0, :cond_64

    if-ne v6, v1, :cond_68

    :cond_64
    move-object/from16 v19, v2

    const/4 v2, 0x3

    goto :goto_6c

    :cond_68
    move-object/from16 v19, v2

    const/4 v2, 0x3

    goto :goto_71

    :goto_6c
    iput v2, v8, La0/h;->r:I

    :cond_6e
    :goto_6e
    move/from16 v20, v3

    goto :goto_90

    :goto_71
    if-ne v6, v15, :cond_7a

    if-eq v13, v0, :cond_77

    if-ne v13, v1, :cond_7a

    :cond_77
    iput v2, v8, La0/h;->s:I

    goto :goto_6e

    :cond_7a
    if-ne v13, v15, :cond_6e

    if-ne v6, v15, :cond_6e

    move/from16 v20, v3

    iget v3, v8, La0/h;->r:I

    if-nez v3, :cond_86

    iput v2, v8, La0/h;->r:I

    :cond_86
    iget v3, v8, La0/h;->s:I

    if-nez v3, :cond_90

    iput v2, v8, La0/h;->s:I

    goto :goto_90

    :cond_8d
    move-object/from16 v19, v2

    goto :goto_6e

    :cond_90
    :goto_90
    if-ne v13, v15, :cond_a0

    iget v2, v8, La0/h;->r:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_a0

    iget-object v2, v12, La0/e;->f:La0/e;

    if-eqz v2, :cond_9f

    iget-object v2, v11, La0/e;->f:La0/e;

    if-nez v2, :cond_a0

    :cond_9f
    move-object v13, v0

    :cond_a0
    if-ne v6, v15, :cond_b0

    iget v2, v8, La0/h;->s:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_b0

    iget-object v2, v10, La0/e;->f:La0/e;

    if-eqz v2, :cond_af

    iget-object v2, v9, La0/e;->f:La0/e;

    if-nez v2, :cond_b0

    :cond_af
    move-object v6, v0

    :cond_b0
    iget-object v2, v8, La0/h;->d:Lb0/l;

    iput-object v13, v2, Lb0/p;->d:La0/h$a;

    iget v3, v8, La0/h;->r:I

    iput v3, v2, Lb0/p;->a:I

    iget-object v2, v8, La0/h;->e:Lb0/n;

    iput-object v6, v2, Lb0/p;->d:La0/h$a;

    move/from16 v23, v4

    iget v4, v8, La0/h;->s:I

    iput v4, v2, Lb0/p;->a:I

    sget-object v2, La0/h$a;->d:La0/h$a;

    if-eq v13, v2, :cond_ca

    if-eq v13, v1, :cond_ca

    if-ne v13, v0, :cond_d4

    :cond_ca
    if-eq v6, v2, :cond_d0

    if-eq v6, v1, :cond_d0

    if-ne v6, v0, :cond_d4

    :cond_d0
    move-object v0, v1

    move-object v1, v13

    goto/16 :goto_2f6

    :cond_d4
    const/high16 v24, 0x3f000000    # 0.5f

    if-ne v13, v15, :cond_de

    if-eq v6, v0, :cond_dc

    if-ne v6, v1, :cond_de

    :cond_dc
    const/4 v9, 0x3

    goto :goto_e2

    :cond_de
    move-object v9, v0

    move-object v11, v6

    goto/16 :goto_1ab

    :goto_e2
    if-ne v3, v9, :cond_125

    if-ne v6, v0, :cond_ef

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v11, v0

    move-object/from16 v7, p0

    move-object v9, v0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    :cond_ef
    invoke-virtual {v8}, La0/h;->k()I

    move-result v12

    int-to-float v0, v12

    iget v2, v8, La0/h;->Y:F

    mul-float v0, v0, v2

    add-float v0, v0, v24

    float-to-int v10, v0

    move-object v11, v1

    move-object/from16 v7, p0

    move-object v9, v1

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    :cond_11b
    :goto_11b
    move-object/from16 v0, p1

    move-object/from16 v2, v19

    move/from16 v3, v20

    move-object/from16 v1, v22

    goto/16 :goto_32

    :cond_125
    move-object v9, v0

    move-object v11, v1

    const/4 v0, 0x1

    if-ne v3, v0, :cond_13d

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p0

    move-object v11, v6

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    iput v1, v0, Lb0/g;->m:I

    goto :goto_11b

    :cond_13d
    move-object v0, v6

    const/4 v1, 0x2

    if-ne v3, v1, :cond_17a

    aget-object v1, v19, v16

    if-eq v1, v11, :cond_14b

    if-ne v1, v2, :cond_148

    goto :goto_14b

    :cond_148
    move-object v1, v11

    move-object v11, v0

    goto :goto_1ab

    :cond_14b
    :goto_14b
    invoke-virtual/range {p1 .. p1}, La0/h;->q()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v23, v1

    add-float v4, v4, v24

    float-to-int v10, v4

    invoke-virtual {v8}, La0/h;->k()I

    move-result v12

    move-object/from16 v7, p0

    move-object v9, v11

    move-object v11, v0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto :goto_11b

    :cond_17a
    move-object v1, v11

    move-object v11, v0

    const/4 v0, 0x1

    aget-object v6, v7, v16

    iget-object v6, v6, La0/e;->f:La0/e;

    if-eqz v6, :cond_189

    aget-object v6, v7, v0

    iget-object v0, v6, La0/e;->f:La0/e;

    if-nez v0, :cond_1ab

    :cond_189
    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :cond_1ab
    :goto_1ab
    if-ne v11, v15, :cond_1b3

    if-eq v13, v9, :cond_1b1

    if-ne v13, v1, :cond_1b3

    :cond_1b1
    const/4 v0, 0x3

    goto :goto_1ba

    :cond_1b3
    move-object v10, v9

    move-object v6, v11

    const/4 v0, 0x1

    move-object v9, v1

    move-object v1, v13

    goto/16 :goto_28c

    :goto_1ba
    if-ne v4, v0, :cond_1fb

    if-ne v13, v9, :cond_1c6

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v11, v9

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    :cond_1c6
    invoke-virtual {v8}, La0/h;->q()I

    move-result v10

    iget v0, v8, La0/h;->Y:F

    iget v2, v8, La0/h;->Z:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1d3

    div-float v0, v17, v0

    :cond_1d3
    int-to-float v2, v10

    mul-float v2, v2, v0

    add-float v2, v2, v24

    float-to-int v12, v2

    move-object v11, v1

    move-object/from16 v7, p0

    move-object v9, v1

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :cond_1fb
    const/4 v0, 0x1

    if-ne v4, v0, :cond_213

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p0

    move-object v11, v9

    move-object v9, v13

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    iput v1, v0, Lb0/g;->m:I

    goto/16 :goto_11b

    :cond_213
    move-object v10, v9

    move-object v9, v13

    const/4 v6, 0x2

    if-ne v4, v6, :cond_254

    aget-object v6, v19, v0

    if-eq v6, v1, :cond_225

    if-ne v6, v2, :cond_21f

    goto :goto_225

    :cond_21f
    move-object v0, v9

    move-object v9, v1

    move-object v1, v0

    :cond_222
    move-object v6, v11

    const/4 v0, 0x1

    goto :goto_28c

    :cond_225
    :goto_225
    invoke-virtual {v8}, La0/h;->q()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, La0/h;->k()I

    move-result v0

    int-to-float v0, v0

    mul-float v14, v14, v0

    add-float v14, v14, v24

    float-to-int v12, v14

    move-object/from16 v7, p0

    move-object v11, v1

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :cond_254
    move-object/from16 v18, v9

    move-object v9, v1

    move-object/from16 v1, v18

    const/16 v18, 0x2

    aget-object v0, v7, v18

    iget-object v0, v0, La0/e;->f:La0/e;

    if-eqz v0, :cond_269

    const/16 v21, 0x3

    aget-object v0, v7, v21

    iget-object v0, v0, La0/e;->f:La0/e;

    if-nez v0, :cond_222

    :cond_269
    move-object v9, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :goto_28c
    if-ne v1, v15, :cond_11b

    if-ne v6, v15, :cond_11b

    if-eq v3, v0, :cond_294

    if-ne v4, v0, :cond_296

    :cond_294
    move-object v9, v10

    goto :goto_2d8

    :cond_296
    const/4 v1, 0x2

    if-ne v4, v1, :cond_11b

    if-ne v3, v1, :cond_11b

    aget-object v1, v19, v16

    if-ne v1, v9, :cond_11b

    aget-object v1, v19, v0

    if-ne v1, v9, :cond_11b

    invoke-virtual/range {p1 .. p1}, La0/h;->q()I

    move-result v0

    int-to-float v0, v0

    mul-float v4, v23, v0

    add-float v4, v4, v24

    float-to-int v10, v4

    invoke-virtual/range {p1 .. p1}, La0/h;->k()I

    move-result v0

    int-to-float v0, v0

    mul-float v14, v14, v0

    add-float v14, v14, v24

    float-to-int v12, v14

    move-object v11, v9

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :goto_2d8
    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v11, v9

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    iput v1, v0, Lb0/g;->m:I

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    iput v1, v0, Lb0/g;->m:I

    goto/16 :goto_11b

    :goto_2f6
    invoke-virtual {v8}, La0/h;->q()I

    move-result v3

    if-ne v1, v2, :cond_308

    invoke-virtual/range {p1 .. p1}, La0/h;->q()I

    move-result v1

    iget v3, v12, La0/e;->g:I

    sub-int/2addr v1, v3

    iget v3, v11, La0/e;->g:I

    sub-int v3, v1, v3

    move-object v1, v0

    :cond_308
    invoke-virtual {v8}, La0/h;->k()I

    move-result v4

    if-ne v6, v2, :cond_320

    invoke-virtual/range {p1 .. p1}, La0/h;->k()I

    move-result v2

    iget v4, v10, La0/e;->g:I

    sub-int/2addr v2, v4

    iget v4, v9, La0/e;->g:I

    sub-int v4, v2, v4

    move-object v11, v0

    :goto_31a
    move-object/from16 v7, p0

    move-object v9, v1

    move v10, v3

    move v12, v4

    goto :goto_322

    :cond_320
    move-object v11, v6

    goto :goto_31a

    :goto_322
    invoke-virtual/range {v7 .. v12}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iget-object v0, v8, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->q()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    iget-object v0, v8, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v8}, La0/h;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    const/4 v0, 0x1

    iput-boolean v0, v8, La0/h;->a:Z

    goto/16 :goto_11b

    :cond_340
    return-void
.end method

.method public final c()V
    .registers 13

    iget-object v0, p0, Lb0/e;->a:La0/i;

    iget-object v1, p0, Lb0/e;->h:Ljava/util/ArrayList;

    iget-object v2, p0, Lb0/e;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v3, p0, Lb0/e;->d:La0/i;

    iget-object v4, v3, La0/h;->d:Lb0/l;

    invoke-virtual {v4}, Lb0/l;->f()V

    iget-object v4, v3, La0/h;->e:Lb0/n;

    invoke-virtual {v4}, Lb0/n;->f()V

    iget-object v4, v3, La0/h;->d:Lb0/l;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, La0/h;->e:Lb0/n;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :cond_28
    :goto_28
    const/4 v9, 0x1

    if-ge v8, v5, :cond_a3

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, La0/h;

    instance-of v11, v10, La0/k;

    if-eqz v11, :cond_50

    new-instance v9, Lb0/j;

    invoke-direct {v9, v10}, Lb0/p;-><init>(La0/h;)V

    iget-object v11, v10, La0/h;->d:Lb0/l;

    invoke-virtual {v11}, Lb0/l;->f()V

    iget-object v11, v10, La0/h;->e:Lb0/n;

    invoke-virtual {v11}, Lb0/n;->f()V

    check-cast v10, La0/k;

    iget v10, v10, La0/k;->v0:I

    iput v10, v9, Lb0/p;->f:I

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_50
    invoke-virtual {v10}, La0/h;->x()Z

    move-result v11

    if-eqz v11, :cond_6e

    iget-object v11, v10, La0/h;->b:Lb0/c;

    if-nez v11, :cond_61

    new-instance v11, Lb0/c;

    invoke-direct {v11, v10, v7}, Lb0/c;-><init>(La0/h;I)V

    iput-object v11, v10, La0/h;->b:Lb0/c;

    :cond_61
    if-nez v6, :cond_68

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    :cond_68
    iget-object v11, v10, La0/h;->b:Lb0/c;

    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_73

    :cond_6e
    iget-object v11, v10, La0/h;->d:Lb0/l;

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_73
    invoke-virtual {v10}, La0/h;->y()Z

    move-result v11

    if-eqz v11, :cond_91

    iget-object v11, v10, La0/h;->c:Lb0/c;

    if-nez v11, :cond_84

    new-instance v11, Lb0/c;

    invoke-direct {v11, v10, v9}, Lb0/c;-><init>(La0/h;I)V

    iput-object v11, v10, La0/h;->c:Lb0/c;

    :cond_84
    if-nez v6, :cond_8b

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    :cond_8b
    iget-object v9, v10, La0/h;->c:Lb0/c;

    invoke-virtual {v6, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_96

    :cond_91
    iget-object v9, v10, La0/h;->e:Lb0/n;

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_96
    instance-of v9, v10, La0/l;

    if-eqz v9, :cond_28

    new-instance v9, Lb0/k;

    invoke-direct {v9, v10}, Lb0/p;-><init>(La0/h;)V

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_a3
    if-eqz v6, :cond_a8

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_a8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_ad
    if-ge v5, v4, :cond_bb

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lb0/p;

    invoke-virtual {v6}, Lb0/p;->f()V

    goto :goto_ad

    :cond_bb
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_c0
    if-ge v5, v4, :cond_d3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lb0/p;

    iget-object v8, v6, Lb0/p;->b:La0/h;

    if-ne v8, v3, :cond_cf

    goto :goto_c0

    :cond_cf
    invoke-virtual {v6}, Lb0/p;->d()V

    goto :goto_c0

    :cond_d3
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v0, La0/h;->d:Lb0/l;

    invoke-virtual {p0, v2, v7, v1}, Lb0/e;->e(Lb0/p;ILjava/util/ArrayList;)V

    iget-object v0, v0, La0/h;->e:Lb0/n;

    invoke-virtual {p0, v0, v9, v1}, Lb0/e;->e(Lb0/p;ILjava/util/ArrayList;)V

    iput-boolean v7, p0, Lb0/e;->b:Z

    return-void
.end method

.method public final d(La0/i;I)I
    .registers 22

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, p2

    iget-object v3, v1, Lb0/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-wide v8, v5

    :goto_10
    if-ge v7, v4, :cond_10a

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lb0/m;

    iget-object v10, v10, Lb0/m;->a:Lb0/p;

    instance-of v11, v10, Lb0/c;

    if-eqz v11, :cond_2c

    move-object v11, v10

    check-cast v11, Lb0/c;

    iget v11, v11, Lb0/p;->f:I

    if-eq v11, v2, :cond_38

    :goto_25
    move-object/from16 v17, v3

    move/from16 v18, v4

    move-wide v0, v5

    goto/16 :goto_f8

    :cond_2c
    if-nez v2, :cond_33

    instance-of v11, v10, Lb0/l;

    if-nez v11, :cond_38

    goto :goto_25

    :cond_33
    instance-of v11, v10, Lb0/n;

    if-nez v11, :cond_38

    goto :goto_25

    :cond_38
    if-nez v2, :cond_3f

    iget-object v11, v0, La0/h;->d:Lb0/l;

    :goto_3c
    iget-object v11, v11, Lb0/p;->h:Lb0/f;

    goto :goto_42

    :cond_3f
    iget-object v11, v0, La0/h;->e:Lb0/n;

    goto :goto_3c

    :goto_42
    if-nez v2, :cond_49

    iget-object v12, v0, La0/h;->d:Lb0/l;

    :goto_46
    iget-object v12, v12, Lb0/p;->i:Lb0/f;

    goto :goto_4c

    :cond_49
    iget-object v12, v0, La0/h;->e:Lb0/n;

    goto :goto_46

    :goto_4c
    iget-object v13, v10, Lb0/p;->h:Lb0/f;

    iget-object v14, v10, Lb0/p;->i:Lb0/f;

    iget-object v15, v13, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    iget-object v15, v14, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v10}, Lb0/p;->j()J

    move-result-wide v15

    if-eqz v11, :cond_c1

    if-eqz v12, :cond_c1

    invoke-static {v13, v5, v6}, Lb0/m;->b(Lb0/f;J)J

    move-result-wide v11

    invoke-static {v14, v5, v6}, Lb0/m;->a(Lb0/f;J)J

    move-result-wide v0

    sub-long/2addr v11, v15

    iget v5, v14, Lb0/f;->f:I

    neg-int v6, v5

    move-object/from16 v17, v3

    move/from16 v18, v4

    int-to-long v3, v6

    cmp-long v6, v11, v3

    if-ltz v6, :cond_7b

    int-to-long v3, v5

    add-long/2addr v11, v3

    :cond_7b
    neg-long v0, v0

    sub-long/2addr v0, v15

    iget v3, v13, Lb0/f;->f:I

    int-to-long v3, v3

    sub-long/2addr v0, v3

    cmp-long v5, v0, v3

    if-ltz v5, :cond_86

    sub-long/2addr v0, v3

    :cond_86
    iget-object v3, v10, Lb0/p;->b:La0/h;

    if-nez v2, :cond_8d

    iget v3, v3, La0/h;->f0:F

    goto :goto_98

    :cond_8d
    const/4 v4, 0x1

    if-ne v2, v4, :cond_93

    iget v3, v3, La0/h;->g0:F

    goto :goto_98

    :cond_93
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v3, -0x40800000    # -1.0f

    :goto_98
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_a8

    long-to-float v0, v0

    div-float/2addr v0, v3

    long-to-float v1, v11

    sub-float v4, v5, v3

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    float-to-long v0, v1

    goto :goto_aa

    :cond_a8
    const-wide/16 v0, 0x0

    :goto_aa
    long-to-float v0, v0

    mul-float v1, v0, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v1, v4

    float-to-long v10, v1

    invoke-static {v5, v3, v0, v4}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v0

    float-to-long v0, v0

    add-long/2addr v10, v15

    add-long/2addr v10, v0

    iget v0, v13, Lb0/f;->f:I

    int-to-long v0, v0

    add-long/2addr v0, v10

    iget v3, v14, Lb0/f;->f:I

    int-to-long v3, v3

    sub-long/2addr v0, v3

    goto :goto_f8

    :cond_c1
    move-object/from16 v17, v3

    move/from16 v18, v4

    if-eqz v11, :cond_d7

    iget v0, v13, Lb0/f;->f:I

    int-to-long v0, v0

    invoke-static {v13, v0, v1}, Lb0/m;->b(Lb0/f;J)J

    move-result-wide v0

    iget v3, v13, Lb0/f;->f:I

    int-to-long v3, v3

    add-long/2addr v3, v15

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_f8

    :cond_d7
    if-eqz v12, :cond_eb

    iget v0, v14, Lb0/f;->f:I

    int-to-long v0, v0

    invoke-static {v14, v0, v1}, Lb0/m;->a(Lb0/f;J)J

    move-result-wide v0

    iget v3, v14, Lb0/f;->f:I

    neg-int v3, v3

    int-to-long v3, v3

    add-long/2addr v3, v15

    neg-long v0, v0

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_f8

    :cond_eb
    iget v0, v13, Lb0/f;->f:I

    int-to-long v0, v0

    invoke-virtual {v10}, Lb0/p;->j()J

    move-result-wide v3

    add-long/2addr v3, v0

    iget v0, v14, Lb0/f;->f:I

    int-to-long v0, v0

    sub-long v0, v3, v0

    :goto_f8
    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v3, v17

    move/from16 v4, v18

    const-wide/16 v5, 0x0

    goto/16 :goto_10

    :cond_10a
    long-to-int v0, v8

    return v0
.end method

.method public final e(Lb0/p;ILjava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lb0/p;",
            "I",
            "Ljava/util/ArrayList<",
            "Lb0/m;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lb0/p;->h:Lb0/f;

    iget-object v1, p1, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_c
    :goto_c
    const/4 v5, 0x0

    if-ge v4, v2, :cond_2d

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lb0/d;

    instance-of v7, v6, Lb0/f;

    if-eqz v7, :cond_21

    check-cast v6, Lb0/f;

    invoke-virtual {p0, v6, p2, p3, v5}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_c

    :cond_21
    instance-of v7, v6, Lb0/p;

    if-eqz v7, :cond_c

    check-cast v6, Lb0/p;

    iget-object v6, v6, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v6, p2, p3, v5}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_c

    :cond_2d
    iget-object v0, v1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_34
    :goto_34
    if-ge v2, v1, :cond_54

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lb0/d;

    instance-of v6, v4, Lb0/f;

    if-eqz v6, :cond_48

    check-cast v4, Lb0/f;

    invoke-virtual {p0, v4, p2, p3, v5}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_34

    :cond_48
    instance-of v6, v4, Lb0/p;

    if-eqz v6, :cond_34

    check-cast v4, Lb0/p;

    iget-object v4, v4, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v4, p2, p3, v5}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_34

    :cond_54
    const/4 v0, 0x1

    if-ne p2, v0, :cond_75

    check-cast p1, Lb0/n;

    iget-object p1, p1, Lb0/n;->k:Lb0/f;

    iget-object p1, p1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_61
    :goto_61
    if-ge v3, v0, :cond_75

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    check-cast v1, Lb0/d;

    instance-of v2, v1, Lb0/f;

    if-eqz v2, :cond_61

    check-cast v1, Lb0/f;

    invoke-virtual {p0, v1, p2, p3, v5}, Lb0/e;->a(Lb0/f;ILjava/util/ArrayList;Lb0/m;)V

    goto :goto_61

    :cond_75
    return-void
.end method

.method public final f(La0/h;La0/h$a;ILa0/h$a;I)V
    .registers 7

    iget-object v0, p0, Lb0/e;->g:Lb0/b$a;

    iput-object p2, v0, Lb0/b$a;->a:La0/h$a;

    iput-object p4, v0, Lb0/b$a;->b:La0/h$a;

    iput p3, v0, Lb0/b$a;->c:I

    iput p5, v0, Lb0/b$a;->d:I

    iget-object p2, p0, Lb0/e;->f:Lb0/b$b;

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {p2, p1, v0}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget p2, v0, Lb0/b$a;->e:I

    invoke-virtual {p1, p2}, La0/h;->O(I)V

    iget p2, v0, Lb0/b$a;->f:I

    invoke-virtual {p1, p2}, La0/h;->L(I)V

    iget-boolean p2, v0, Lb0/b$a;->h:Z

    iput-boolean p2, p1, La0/h;->E:Z

    iget p2, v0, Lb0/b$a;->g:I

    invoke-virtual {p1, p2}, La0/h;->I(I)V

    return-void
.end method

.method public final g()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lb0/e;->a:La0/i;

    iget-object v6, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v7, :cond_c5

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v1, 0x1

    move-object v1, v2

    check-cast v1, La0/h;

    iget-boolean v2, v1, La0/h;->a:Z

    if-eqz v2, :cond_1d

    :goto_1b
    move v1, v9

    goto :goto_c

    :cond_1d
    iget-object v2, v1, La0/h;->U:[La0/h$a;

    aget-object v10, v2, v8

    const/4 v11, 0x1

    aget-object v12, v2, v11

    iget v2, v1, La0/h;->r:I

    iget v3, v1, La0/h;->s:I

    sget-object v13, La0/h$a;->c:La0/h$a;

    sget-object v4, La0/h$a;->b:La0/h$a;

    if-eq v10, v4, :cond_35

    if-ne v10, v13, :cond_33

    if-ne v2, v11, :cond_33

    goto :goto_35

    :cond_33
    const/4 v2, 0x0

    goto :goto_36

    :cond_35
    :goto_35
    const/4 v2, 0x1

    :goto_36
    if-eq v12, v4, :cond_3f

    if-ne v12, v13, :cond_3d

    if-ne v3, v11, :cond_3d

    goto :goto_3f

    :cond_3d
    const/4 v3, 0x0

    goto :goto_40

    :cond_3f
    :goto_3f
    const/4 v3, 0x1

    :goto_40
    iget-object v5, v1, La0/h;->d:Lb0/l;

    iget-object v5, v5, Lb0/p;->e:Lb0/g;

    iget-boolean v14, v5, Lb0/f;->j:Z

    iget-object v15, v1, La0/h;->e:Lb0/n;

    iget-object v15, v15, Lb0/p;->e:Lb0/g;

    iget-boolean v8, v15, Lb0/f;->j:Z

    move/from16 v16, v2

    sget-object v2, La0/h$a;->a:La0/h$a;

    if-eqz v14, :cond_5f

    if-eqz v8, :cond_5f

    iget v3, v5, Lb0/f;->g:I

    iget v5, v15, Lb0/f;->g:I

    move-object v4, v2

    invoke-virtual/range {v0 .. v5}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    iput-boolean v11, v1, La0/h;->a:Z

    goto :goto_b1

    :cond_5f
    if-eqz v14, :cond_87

    if-eqz v3, :cond_87

    iget v3, v5, Lb0/f;->g:I

    iget v5, v15, Lb0/f;->g:I

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    if-ne v12, v13, :cond_79

    iget-object v0, v1, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v1}, La0/h;->k()I

    move-result v2

    iput v2, v0, Lb0/g;->m:I

    goto :goto_b1

    :cond_79
    iget-object v0, v1, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v1}, La0/h;->k()I

    move-result v2

    invoke-virtual {v0, v2}, Lb0/g;->d(I)V

    iput-boolean v11, v1, La0/h;->a:Z

    goto :goto_b1

    :cond_87
    if-eqz v8, :cond_b1

    if-eqz v16, :cond_b1

    iget v3, v5, Lb0/f;->g:I

    iget v5, v15, Lb0/f;->g:I

    move-object v0, v4

    move-object v4, v2

    move-object v2, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lb0/e;->f(La0/h;La0/h$a;ILa0/h$a;I)V

    if-ne v10, v13, :cond_a4

    iget-object v0, v1, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v1}, La0/h;->q()I

    move-result v2

    iput v2, v0, Lb0/g;->m:I

    goto :goto_b1

    :cond_a4
    iget-object v0, v1, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v1}, La0/h;->q()I

    move-result v2

    invoke-virtual {v0, v2}, Lb0/g;->d(I)V

    iput-boolean v11, v1, La0/h;->a:Z

    :cond_b1
    :goto_b1
    iget-boolean v0, v1, La0/h;->a:Z

    if-eqz v0, :cond_c0

    iget-object v0, v1, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/n;->l:Lb0/a;

    if-eqz v0, :cond_c0

    iget v1, v1, La0/h;->c0:I

    invoke-virtual {v0, v1}, Lb0/g;->d(I)V

    :cond_c0
    const/4 v8, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_1b

    :cond_c5
    return-void
.end method
