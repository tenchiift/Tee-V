###### Class we.e (we.e)
.class public final Lwe/e;
.super Lwe/c;


# instance fields
.field public final B:[Lwe/f;

.field public C:I

.field public D:I

.field public E:Lve/f;

.field public final F:[I

.field public final G:Lwe/g;


# direct methods
.method public constructor <init>(Lxe/b;IIIIIIILqe/a;)V
    .registers 19

    move/from16 v0, p7

    const/16 v7, 0x1000

    invoke-static {p5, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v3, 0x1000

    const/4 v8, 0x4

    if-eq v0, v8, :cond_2a

    const/16 v1, 0x14

    if-ne v0, v1, :cond_24

    new-instance v0, Lve/a;

    move v1, p4

    move v4, p6

    move/from16 v5, p8

    move-object/from16 v6, p9

    invoke-direct/range {v0 .. v6}, Lve/a;-><init>(IIIIILqe/a;)V

    :goto_1c
    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p6

    move-object v2, v0

    move-object v0, p0

    goto :goto_36

    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_2a
    new-instance v0, Lve/b;

    move v1, p4

    move v4, p6

    move/from16 v5, p8

    move-object/from16 v6, p9

    invoke-direct/range {v0 .. v6}, Lve/b;-><init>(IIIIILqe/a;)V

    goto :goto_1c

    :goto_36
    invoke-direct/range {v0 .. v6}, Lwe/c;-><init>(Lxe/b;Lve/e;IIII)V

    new-array v1, v7, [Lwe/f;

    iput-object v1, p0, Lwe/e;->B:[Lwe/f;

    const/4 v1, 0x0

    iput v1, p0, Lwe/e;->C:I

    iput v1, p0, Lwe/e;->D:I

    new-array v2, v8, [I

    iput-object v2, p0, Lwe/e;->F:[I

    new-instance v2, Lwe/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lwe/e;->G:Lwe/g;

    :goto_4d
    if-ge v1, v7, :cond_5b

    iget-object v2, p0, Lwe/e;->B:[Lwe/f;

    new-instance v3, Lwe/f;

    invoke-direct {v3}, Lwe/f;-><init>()V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4d

    :cond_5b
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lwe/e;->C:I

    iput v0, p0, Lwe/e;->D:I

    invoke-super {p0}, Lwe/c;->a()V

    return-void
.end method

.method public final j()I
    .registers 40

    move-object/from16 v0, p0

    iget v1, v0, Lwe/e;->C:I

    iget v2, v0, Lwe/e;->D:I

    iget-object v3, v0, Lwe/e;->B:[Lwe/f;

    if-ge v1, v2, :cond_19

    aget-object v2, v3, v1

    iget v2, v2, Lwe/f;->d:I

    sub-int v1, v2, v1

    iput v2, v0, Lwe/e;->C:I

    aget-object v2, v3, v2

    iget v2, v2, Lwe/f;->e:I

    iput v2, v0, Lwe/c;->y:I

    return v1

    :cond_19
    const/4 v1, 0x0

    iput v1, v0, Lwe/e;->C:I

    iput v1, v0, Lwe/e;->D:I

    const/4 v2, -0x1

    iput v2, v0, Lwe/c;->y:I

    iget v4, v0, Lwe/c;->z:I

    if-ne v4, v2, :cond_2b

    invoke-virtual {v0}, Lwe/c;->i()Lve/f;

    move-result-object v4

    iput-object v4, v0, Lwe/e;->E:Lve/f;

    :cond_2b
    iget-object v4, v0, Lwe/c;->n:Lve/e;

    iget v5, v4, Lve/e;->j:I

    iget-object v6, v4, Lve/e;->e:[B

    iget v7, v4, Lve/e;->g:I

    sub-int/2addr v5, v7

    const/16 v7, 0x111

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v5, v7, :cond_3f

    goto :goto_9d

    :cond_3f
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_41
    iget-object v11, v0, Lwe/a;->b:[I

    iget-object v12, v0, Lwe/e;->F:[I

    const/4 v13, 0x4

    if-ge v9, v13, :cond_60

    aget v11, v11, v9

    iget v13, v4, Lve/e;->g:I

    add-int/2addr v11, v8

    invoke-static {v6, v13, v11, v1, v5}, Lcd/q0;->e([BIIII)I

    move-result v11

    aput v11, v12, v9

    if-ge v11, v7, :cond_58

    aput v1, v12, v9

    goto :goto_5d

    :cond_58
    aget v12, v12, v10

    if-le v11, v12, :cond_5d

    move v10, v9

    :cond_5d
    :goto_5d
    add-int/lit8 v9, v9, 0x1

    goto :goto_41

    :cond_60
    aget v5, v12, v10

    iget v9, v0, Lwe/c;->r:I

    if-lt v5, v9, :cond_6f

    iput v10, v0, Lwe/c;->y:I

    sub-int/2addr v5, v8

    invoke-virtual {v0, v5}, Lwe/c;->k(I)V

    aget v1, v12, v10

    return v1

    :cond_6f
    iget-object v5, v0, Lwe/e;->E:Lve/f;

    iget v14, v5, Lve/f;->c:I

    if-lez v14, :cond_89

    iget-object v15, v5, Lve/f;->a:[I

    sub-int/2addr v14, v8

    aget v15, v15, v14

    iget-object v5, v5, Lve/f;->b:[I

    aget v5, v5, v14

    if-lt v15, v9, :cond_8a

    add-int/2addr v5, v13

    iput v5, v0, Lwe/c;->y:I

    add-int/lit8 v1, v15, -0x1

    invoke-virtual {v0, v1}, Lwe/c;->k(I)V

    return v15

    :cond_89
    const/4 v15, 0x0

    :cond_8a
    invoke-virtual {v4, v1}, Lve/e;->b(I)I

    move-result v5

    aget v14, v11, v1

    add-int/2addr v14, v8

    invoke-virtual {v4, v14}, Lve/e;->b(I)I

    move-result v14

    if-ge v15, v7, :cond_9e

    if-eq v5, v14, :cond_9e

    aget v13, v12, v10

    if-ge v13, v7, :cond_9e

    :goto_9d
    return v8

    :cond_9e
    iget v13, v4, Lve/e;->g:I

    iget v7, v0, Lwe/a;->a:I

    and-int v1, v13, v7

    invoke-virtual {v4, v8}, Lve/e;->b(I)I

    move-result v19

    const/16 v24, 0x1

    iget-object v8, v0, Lwe/c;->o:Lwe/c$b;

    iget-object v2, v0, Lwe/a;->c:Lwe/g;

    move-object/from16 v21, v2

    move/from16 v17, v5

    move-object/from16 v16, v8

    move/from16 v20, v13

    move/from16 v18, v14

    invoke-virtual/range {v16 .. v21}, Lwe/c$b;->b(IIIILwe/g;)I

    move-result v2

    move/from16 v8, v18

    move-object/from16 v13, v21

    aget-object v14, v3, v24

    move-object/from16 v16, v3

    move/from16 v17, v7

    const/4 v3, -0x1

    const/4 v7, 0x0

    invoke-virtual {v14, v2, v7, v3}, Lwe/f;->a(III)V

    iget v2, v13, Lwe/g;->a:I

    iget-object v3, v0, Lwe/a;->d:[[S

    aget-object v2, v3, v2

    aget-short v2, v2, v1

    const/4 v7, 0x1

    invoke-static {v2, v7}, Lxe/b;->u(II)I

    move-result v2

    iget v14, v13, Lwe/g;->a:I

    move/from16 v18, v2

    iget-object v2, v0, Lwe/a;->e:[S

    aget-short v14, v2, v14

    invoke-static {v14, v7}, Lxe/b;->u(II)I

    move-result v14

    add-int v14, v14, v18

    iget-object v7, v0, Lwe/a;->i:[[S

    move-object/from16 v19, v2

    iget-object v2, v0, Lwe/a;->f:[S

    if-ne v8, v5, :cond_114

    iget v5, v13, Lwe/g;->a:I

    aget-short v5, v2, v5

    const/4 v8, 0x0

    invoke-static {v5, v8}, Lxe/b;->u(II)I

    move-result v5

    add-int/2addr v5, v14

    iget v8, v13, Lwe/g;->a:I

    aget-object v8, v7, v8

    aget-short v8, v8, v1

    move-object/from16 v21, v2

    const/4 v2, 0x0

    invoke-static {v8, v2}, Lxe/b;->u(II)I

    move-result v8

    add-int/2addr v8, v5

    const/16 v24, 0x1

    aget-object v5, v16, v24

    move-object/from16 v25, v3

    iget v3, v5, Lwe/f;->c:I

    if-ge v8, v3, :cond_11a

    invoke-virtual {v5, v8, v2, v2}, Lwe/f;->a(III)V

    goto :goto_11a

    :cond_114
    move-object/from16 v21, v2

    move-object/from16 v25, v3

    const/16 v24, 0x1

    :cond_11a
    :goto_11a
    aget v2, v12, v10

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lwe/e;->D:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_12c

    aget-object v1, v16, v24

    iget v1, v1, Lwe/f;->e:I

    iput v1, v0, Lwe/c;->y:I

    return v24

    :cond_12c
    iget v2, v0, Lwe/c;->s:I

    if-gtz v2, :cond_1f2

    const/16 v2, 0x80

    iput v2, v0, Lwe/c;->s:I

    const/4 v2, 0x0

    :goto_135
    iget-object v3, v0, Lwe/c;->w:[[I

    iget-object v8, v0, Lwe/c;->v:[[I

    const/4 v10, 0x4

    if-ge v2, v10, :cond_182

    const/4 v10, 0x0

    :goto_13d
    iget v5, v0, Lwe/c;->u:I

    if-ge v10, v5, :cond_154

    aget-object v5, v8, v2

    move/from16 v27, v2

    iget-object v2, v0, Lwe/a;->j:[[S

    aget-object v2, v2, v27

    invoke-static {v2, v10}, Lxe/b;->v([SI)I

    move-result v2

    aput v2, v5, v10

    add-int/lit8 v10, v10, 0x1

    move/from16 v2, v27

    goto :goto_13d

    :cond_154
    move/from16 v27, v2

    const/16 v2, 0xe

    :goto_158
    if-ge v2, v5, :cond_170

    ushr-int/lit8 v10, v2, 0x1

    add-int/lit8 v10, v10, -0x5

    aget-object v26, v8, v27

    aget v28, v26, v2

    sget-object v29, Lxe/b;->g:[I

    move/from16 v30, v2

    const/4 v2, 0x4

    shl-int/2addr v10, v2

    add-int v28, v28, v10

    aput v28, v26, v30

    add-int/lit8 v10, v30, 0x1

    move v2, v10

    goto :goto_158

    :cond_170
    const/4 v5, 0x0

    :goto_171
    const/4 v2, 0x4

    if-ge v5, v2, :cond_17f

    aget-object v2, v3, v27

    aget-object v10, v8, v27

    aget v10, v10, v5

    aput v10, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_171

    :cond_17f
    add-int/lit8 v2, v27, 0x1

    goto :goto_135

    :cond_182
    const/4 v2, 0x4

    const/4 v5, 0x4

    :goto_184
    const/16 v10, 0xe

    if-ge v2, v10, :cond_1f2

    ushr-int/lit8 v26, v2, 0x1

    const/16 v24, 0x1

    add-int/lit8 v26, v26, -0x1

    and-int/lit8 v27, v2, 0x1

    const/16 v22, 0x2

    or-int/lit8 v27, v27, 0x2

    shl-int v26, v27, v26

    add-int/lit8 v27, v2, -0x4

    iget-object v10, v0, Lwe/a;->k:[[S

    move/from16 v29, v2

    aget-object v2, v10, v27

    array-length v2, v2

    move-object/from16 v30, v3

    const/4 v3, 0x0

    :goto_1a2
    if-ge v3, v2, :cond_1eb

    sub-int v31, v5, v26

    move/from16 v32, v2

    aget-object v2, v10, v27

    move/from16 v33, v3

    array-length v3, v2

    or-int v3, v31, v3

    const/16 v31, 0x0

    const/16 v34, 0x1

    :goto_1b3
    move-object/from16 v35, v2

    and-int/lit8 v2, v3, 0x1

    move/from16 v36, v3

    const/16 v24, 0x1

    ushr-int/lit8 v3, v36, 0x1

    move/from16 v36, v5

    aget-short v5, v35, v34

    invoke-static {v5, v2}, Lxe/b;->u(II)I

    move-result v5

    add-int v31, v5, v31

    shl-int/lit8 v5, v34, 0x1

    or-int v34, v5, v2

    const/4 v2, 0x1

    if-ne v3, v2, :cond_1e6

    const/4 v2, 0x0

    :goto_1cf
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1df

    aget-object v3, v30, v2

    aget-object v5, v8, v2

    aget v5, v5, v29

    add-int v5, v5, v31

    aput v5, v3, v36

    add-int/lit8 v2, v2, 0x1

    goto :goto_1cf

    :cond_1df
    add-int/lit8 v5, v36, 0x1

    add-int/lit8 v3, v33, 0x1

    move/from16 v2, v32

    goto :goto_1a2

    :cond_1e6
    move-object/from16 v2, v35

    move/from16 v5, v36

    goto :goto_1b3

    :cond_1eb
    move/from16 v36, v5

    add-int/lit8 v2, v29, 0x1

    move-object/from16 v3, v30

    goto :goto_184

    :cond_1f2
    iget v2, v0, Lwe/c;->t:I

    if-gtz v2, :cond_228

    const/16 v2, 0x10

    iput v2, v0, Lwe/c;->t:I

    const/4 v3, 0x0

    :goto_1fb
    if-ge v3, v2, :cond_228

    iget-object v5, v0, Lwe/a;->l:[S

    array-length v8, v5

    or-int/2addr v8, v3

    const/4 v10, 0x0

    const/16 v26, 0x1

    :goto_204
    and-int/lit8 v2, v8, 0x1

    move/from16 v28, v3

    const/4 v3, 0x1

    ushr-int/2addr v8, v3

    const/16 v24, 0x1

    aget-short v3, v5, v26

    invoke-static {v3, v2}, Lxe/b;->u(II)I

    move-result v3

    add-int/2addr v10, v3

    shl-int/lit8 v3, v26, 0x1

    or-int v26, v3, v2

    const/4 v2, 0x1

    if-ne v8, v2, :cond_223

    iget-object v2, v0, Lwe/c;->x:[I

    aput v10, v2, v28

    add-int/lit8 v3, v28, 0x1

    const/16 v2, 0x10

    goto :goto_1fb

    :cond_223
    move/from16 v3, v28

    const/16 v2, 0x10

    goto :goto_204

    :cond_228
    iget-object v2, v0, Lwe/c;->p:Lwe/c$a;

    invoke-virtual {v2}, Lwe/c$a;->c()V

    iget-object v2, v0, Lwe/c;->q:Lwe/c$a;

    invoke-virtual {v2}, Lwe/c$a;->c()V

    iget-object v2, v2, Lwe/c$a;->f:[[I

    const/4 v8, 0x0

    aget-object v3, v16, v8

    iget-object v5, v3, Lwe/f;->a:Lwe/g;

    iget v10, v13, Lwe/g;->a:I

    iput v10, v5, Lwe/g;->a:I

    iget-object v3, v3, Lwe/f;->b:[I

    const/4 v10, 0x4

    invoke-static {v11, v8, v3, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, v0, Lwe/e;->D:I

    :goto_245
    const/high16 v5, 0x40000000    # 2.0f

    const/4 v8, 0x2

    if-lt v3, v8, :cond_251

    aget-object v11, v16, v3

    iput v5, v11, Lwe/f;->c:I

    add-int/lit8 v3, v3, -0x1

    goto :goto_245

    :cond_251
    const/4 v3, 0x0

    :goto_252
    if-ge v3, v10, :cond_289

    aget v10, v12, v3

    if-ge v10, v8, :cond_25d

    move-object/from16 v27, v2

    const/4 v2, 0x0

    const/4 v5, 0x2

    goto :goto_27b

    :cond_25d
    invoke-virtual {v0, v14, v3, v13, v1}, Lwe/c;->g(IILwe/g;I)I

    move-result v8

    :goto_261
    aget-object v11, v2, v1

    add-int/lit8 v26, v10, -0x2

    aget v11, v11, v26

    add-int/2addr v11, v8

    aget-object v5, v16, v10

    move-object/from16 v27, v2

    iget v2, v5, Lwe/f;->c:I

    if-ge v11, v2, :cond_275

    const/4 v2, 0x0

    invoke-virtual {v5, v11, v2, v3}, Lwe/f;->a(III)V

    goto :goto_276

    :cond_275
    const/4 v2, 0x0

    :goto_276
    add-int/lit8 v10, v10, -0x1

    const/4 v5, 0x2

    if-ge v10, v5, :cond_284

    :goto_27b
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v27

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v8, 0x2

    const/4 v10, 0x4

    goto :goto_252

    :cond_284
    move-object/from16 v2, v27

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_261

    :cond_289
    move-object/from16 v27, v2

    const/4 v2, 0x0

    const/4 v5, 0x2

    aget v3, v12, v2

    const/16 v24, 0x1

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-gt v3, v15, :cond_2d7

    iget v5, v13, Lwe/g;->a:I

    aget-short v5, v19, v5

    invoke-static {v5, v2}, Lxe/b;->u(II)I

    move-result v5

    add-int v5, v5, v18

    const/4 v2, 0x0

    :goto_2a4
    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v8, v8, Lve/f;->a:[I

    aget v8, v8, v2

    if-le v3, v8, :cond_2af

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a4

    :cond_2af
    :goto_2af
    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v8, v8, Lve/f;->b:[I

    aget v8, v8, v2

    invoke-virtual {v0, v5, v8, v3, v1}, Lwe/c;->h(IIII)I

    move-result v10

    aget-object v11, v16, v3

    iget v12, v11, Lwe/f;->c:I

    if-ge v10, v12, :cond_2c5

    add-int/lit8 v8, v8, 0x4

    const/4 v12, 0x0

    invoke-virtual {v11, v10, v12, v8}, Lwe/f;->a(III)V

    :cond_2c5
    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v10, v8, Lve/f;->a:[I

    aget v10, v10, v2

    if-ne v3, v10, :cond_2d4

    add-int/lit8 v2, v2, 0x1

    iget v8, v8, Lve/f;->c:I

    if-ne v2, v8, :cond_2d4

    goto :goto_2d7

    :cond_2d4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2af

    :cond_2d7
    :goto_2d7
    iget v1, v4, Lve/e;->j:I

    iget v2, v4, Lve/e;->g:I

    sub-int/2addr v1, v2

    const/16 v2, 0xfff

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    move/from16 v13, v20

    :goto_2e4
    iget v2, v0, Lwe/e;->C:I

    const/16 v24, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lwe/e;->C:I

    iget v3, v0, Lwe/e;->D:I

    if-ge v2, v3, :cond_761

    invoke-virtual {v0}, Lwe/c;->i()Lve/f;

    move-result-object v2

    iput-object v2, v0, Lwe/e;->E:Lve/f;

    iget v3, v2, Lve/f;->c:I

    if-lez v3, :cond_304

    iget-object v2, v2, Lve/f;->a:[I

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    if-lt v2, v9, :cond_304

    goto/16 :goto_761

    :cond_304
    add-int/lit8 v2, v1, -0x1

    add-int/lit8 v32, v13, 0x1

    and-int v3, v32, v17

    iget v5, v0, Lwe/e;->C:I

    aget-object v5, v16, v5

    iget v8, v5, Lwe/f;->d:I

    iget-object v10, v5, Lwe/f;->a:Lwe/g;

    iget-boolean v11, v5, Lwe/f;->f:Z

    if-eqz v11, :cond_345

    add-int/lit8 v8, v8, -0x1

    iget-boolean v11, v5, Lwe/f;->g:Z

    if-eqz v11, :cond_333

    iget v11, v5, Lwe/f;->h:I

    aget-object v11, v16, v11

    iget-object v11, v11, Lwe/f;->a:Lwe/g;

    iget v11, v11, Lwe/g;->a:I

    iput v11, v10, Lwe/g;->a:I

    iget v5, v5, Lwe/f;->i:I

    const/4 v11, 0x4

    if-ge v5, v11, :cond_32f

    invoke-virtual {v10}, Lwe/g;->c()V

    goto :goto_33b

    :cond_32f
    invoke-virtual {v10}, Lwe/g;->d()V

    goto :goto_33b

    :cond_333
    aget-object v5, v16, v8

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    iget v5, v5, Lwe/g;->a:I

    iput v5, v10, Lwe/g;->a:I

    :goto_33b
    iget v5, v0, Lwe/e;->C:I

    aget-object v5, v16, v5

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    invoke-virtual {v5}, Lwe/g;->b()V

    goto :goto_34d

    :cond_345
    aget-object v5, v16, v8

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    iget v5, v5, Lwe/g;->a:I

    iput v5, v10, Lwe/g;->a:I

    :goto_34d
    iget v5, v0, Lwe/e;->C:I

    add-int/lit8 v10, v5, -0x1

    if-ne v8, v10, :cond_37d

    aget-object v5, v16, v5

    iget v10, v5, Lwe/f;->e:I

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    if-nez v10, :cond_368

    iget v10, v5, Lwe/g;->a:I

    const/4 v11, 0x7

    if-ge v10, v11, :cond_363

    const/16 v10, 0x9

    goto :goto_365

    :cond_363
    const/16 v10, 0xb

    :goto_365
    iput v10, v5, Lwe/g;->a:I

    goto :goto_36b

    :cond_368
    invoke-virtual {v5}, Lwe/g;->b()V

    :goto_36b
    aget-object v5, v16, v8

    iget-object v5, v5, Lwe/f;->b:[I

    iget v8, v0, Lwe/e;->C:I

    aget-object v8, v16, v8

    iget-object v8, v8, Lwe/f;->b:[I

    const/4 v10, 0x4

    const/4 v12, 0x0

    invoke-static {v5, v12, v8, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_37a
    const/4 v11, 0x1

    goto/16 :goto_3ee

    :cond_37d
    aget-object v5, v16, v5

    iget-boolean v10, v5, Lwe/f;->f:Z

    iget-object v11, v5, Lwe/f;->a:Lwe/g;

    if-eqz v10, :cond_392

    iget-boolean v10, v5, Lwe/f;->g:Z

    if-eqz v10, :cond_392

    iget v8, v5, Lwe/f;->h:I

    iget v5, v5, Lwe/f;->i:I

    invoke-virtual {v11}, Lwe/g;->c()V

    const/4 v10, 0x4

    goto :goto_39e

    :cond_392
    iget v5, v5, Lwe/f;->e:I

    const/4 v10, 0x4

    if-ge v5, v10, :cond_39b

    invoke-virtual {v11}, Lwe/g;->c()V

    goto :goto_39e

    :cond_39b
    invoke-virtual {v11}, Lwe/g;->d()V

    :goto_39e
    if-ge v5, v10, :cond_3da

    iget v10, v0, Lwe/e;->C:I

    aget-object v10, v16, v10

    iget-object v10, v10, Lwe/f;->b:[I

    aget-object v11, v16, v8

    iget-object v11, v11, Lwe/f;->b:[I

    aget v11, v11, v5

    const/16 v23, 0x0

    aput v11, v10, v23

    const/4 v10, 0x1

    :goto_3b1
    if-gt v10, v5, :cond_3c6

    iget v11, v0, Lwe/e;->C:I

    aget-object v11, v16, v11

    iget-object v11, v11, Lwe/f;->b:[I

    aget-object v12, v16, v8

    iget-object v12, v12, Lwe/f;->b:[I

    add-int/lit8 v14, v10, -0x1

    aget v12, v12, v14

    aput v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_3b1

    :cond_3c6
    :goto_3c6
    const/4 v11, 0x4

    if-ge v10, v11, :cond_37a

    iget v5, v0, Lwe/e;->C:I

    aget-object v5, v16, v5

    iget-object v5, v5, Lwe/f;->b:[I

    aget-object v11, v16, v8

    iget-object v11, v11, Lwe/f;->b:[I

    aget v11, v11, v10

    aput v11, v5, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_3c6

    :cond_3da
    iget v10, v0, Lwe/e;->C:I

    aget-object v10, v16, v10

    iget-object v10, v10, Lwe/f;->b:[I

    add-int/lit8 v5, v5, -0x4

    const/4 v12, 0x0

    aput v5, v10, v12

    aget-object v5, v16, v8

    iget-object v5, v5, Lwe/f;->b:[I

    const/4 v8, 0x3

    const/4 v11, 0x1

    invoke-static {v5, v12, v10, v11, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_3ee
    iget v5, v0, Lwe/e;->C:I

    aget-object v5, v16, v5

    iget v8, v5, Lwe/f;->c:I

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    iget v5, v5, Lwe/g;->a:I

    aget-object v5, v25, v5

    aget-short v5, v5, v3

    invoke-static {v5, v11}, Lxe/b;->u(II)I

    move-result v5

    add-int/2addr v5, v8

    iget v8, v0, Lwe/e;->C:I

    aget-object v8, v16, v8

    iget-object v8, v8, Lwe/f;->a:Lwe/g;

    iget v8, v8, Lwe/g;->a:I

    aget-short v8, v19, v8

    invoke-static {v8, v11}, Lxe/b;->u(II)I

    move-result v8

    add-int/2addr v8, v5

    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Lve/e;->b(I)I

    move-result v29

    iget v10, v0, Lwe/e;->C:I

    aget-object v10, v16, v10

    iget-object v10, v10, Lwe/f;->b:[I

    aget v10, v10, v12

    add-int/2addr v10, v11

    invoke-virtual {v4, v10}, Lve/e;->b(I)I

    move-result v30

    iget v10, v0, Lwe/e;->C:I

    aget-object v10, v16, v10

    iget v10, v10, Lwe/f;->c:I

    invoke-virtual {v4, v11}, Lve/e;->b(I)I

    move-result v31

    iget v11, v0, Lwe/e;->C:I

    aget-object v11, v16, v11

    iget-object v11, v11, Lwe/f;->a:Lwe/g;

    iget-object v12, v0, Lwe/c;->o:Lwe/c$b;

    move-object/from16 v33, v11

    move-object/from16 v28, v12

    invoke-virtual/range {v28 .. v33}, Lwe/c$b;->b(IIIILwe/g;)I

    move-result v11

    move/from16 v12, v29

    move/from16 v14, v30

    add-int/2addr v10, v11

    iget v11, v0, Lwe/e;->C:I

    add-int/lit8 v15, v11, 0x1

    aget-object v15, v16, v15

    move/from16 v18, v1

    iget v1, v15, Lwe/f;->c:I

    if-ge v10, v1, :cond_453

    const/4 v1, -0x1

    invoke-virtual {v15, v10, v11, v1}, Lwe/f;->a(III)V

    const/4 v1, 0x1

    goto :goto_454

    :cond_453
    const/4 v1, 0x0

    :goto_454
    if-ne v14, v12, :cond_496

    iget v11, v0, Lwe/e;->C:I

    add-int/lit8 v15, v11, 0x1

    aget-object v15, v16, v15

    move/from16 v20, v1

    iget v1, v15, Lwe/f;->d:I

    if-eq v1, v11, :cond_46a

    iget v1, v15, Lwe/f;->e:I

    if-eqz v1, :cond_467

    goto :goto_46a

    :cond_467
    :goto_467
    move/from16 v29, v5

    goto :goto_499

    :cond_46a
    :goto_46a
    aget-object v1, v16, v11

    iget-object v1, v1, Lwe/f;->a:Lwe/g;

    iget v11, v1, Lwe/g;->a:I

    aget-short v11, v21, v11

    const/4 v15, 0x0

    invoke-static {v11, v15}, Lxe/b;->u(II)I

    move-result v11

    add-int/2addr v11, v8

    iget v1, v1, Lwe/g;->a:I

    aget-object v1, v7, v1

    aget-short v1, v1, v3

    invoke-static {v1, v15}, Lxe/b;->u(II)I

    move-result v1

    add-int/2addr v1, v11

    iget v11, v0, Lwe/e;->C:I

    add-int/lit8 v23, v11, 0x1

    aget-object v15, v16, v23

    move/from16 v29, v5

    iget v5, v15, Lwe/f;->c:I

    if-gt v1, v5, :cond_499

    const/4 v5, 0x0

    invoke-virtual {v15, v1, v11, v5}, Lwe/f;->a(III)V

    const/16 v20, 0x1

    goto :goto_499

    :cond_496
    move/from16 v20, v1

    goto :goto_467

    :cond_499
    :goto_499
    iget-object v1, v0, Lwe/e;->G:Lwe/g;

    if-nez v20, :cond_504

    if-eq v14, v12, :cond_504

    const/4 v5, 0x2

    if-le v2, v5, :cond_504

    add-int/lit8 v5, v18, -0x2

    invoke-static {v9, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v11, v0, Lwe/e;->C:I

    aget-object v11, v16, v11

    iget-object v11, v11, Lwe/f;->b:[I

    const/4 v12, 0x0

    aget v11, v11, v12

    iget v14, v4, Lve/e;->g:I

    const/16 v24, 0x1

    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v11, v11, 0x1

    invoke-static {v6, v14, v11, v12, v5}, Lcd/q0;->e([BIIII)I

    move-result v5

    const/4 v11, 0x2

    if-lt v5, v11, :cond_504

    iget v11, v0, Lwe/e;->C:I

    aget-object v11, v16, v11

    iget-object v11, v11, Lwe/f;->a:Lwe/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v11, v11, Lwe/g;->a:I

    iput v11, v1, Lwe/g;->a:I

    invoke-virtual {v1}, Lwe/g;->b()V

    add-int/lit8 v13, v13, 0x2

    and-int v11, v13, v17

    invoke-virtual {v0, v5, v1, v11}, Lwe/c;->f(ILwe/g;I)I

    move-result v11

    add-int/2addr v11, v10

    iget v10, v0, Lwe/e;->C:I

    const/16 v24, 0x1

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v10, v5

    :goto_4e0
    iget v5, v0, Lwe/e;->D:I

    if-ge v5, v10, :cond_4ef

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lwe/e;->D:I

    aget-object v5, v16, v5

    const/high16 v12, 0x40000000    # 2.0f

    iput v12, v5, Lwe/f;->c:I

    goto :goto_4e0

    :cond_4ef
    aget-object v5, v16, v10

    iget v10, v5, Lwe/f;->c:I

    if-ge v11, v10, :cond_504

    iget v10, v0, Lwe/e;->C:I

    iput v11, v5, Lwe/f;->c:I

    const/4 v11, 0x1

    add-int/2addr v10, v11

    iput v10, v5, Lwe/f;->d:I

    const/4 v12, 0x0

    iput v12, v5, Lwe/f;->e:I

    iput-boolean v11, v5, Lwe/f;->f:Z

    iput-boolean v12, v5, Lwe/f;->g:Z

    :cond_504
    const/4 v5, 0x2

    if-lt v2, v5, :cond_751

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/4 v11, 0x2

    const/4 v12, 0x0

    :goto_50d
    const/4 v13, 0x4

    if-ge v12, v13, :cond_616

    iget v14, v0, Lwe/e;->C:I

    aget-object v14, v16, v14

    iget-object v14, v14, Lwe/f;->b:[I

    aget v14, v14, v12

    iget v15, v4, Lve/e;->g:I

    const/16 v24, 0x1

    add-int/lit8 v14, v14, 0x1

    const/4 v13, 0x0

    invoke-static {v6, v15, v14, v13, v10}, Lcd/q0;->e([BIIII)I

    move-result v14

    if-ge v14, v5, :cond_52b

    move-object/from16 v28, v7

    move/from16 v20, v8

    goto/16 :goto_60d

    :cond_52b
    :goto_52b
    iget v5, v0, Lwe/e;->D:I

    iget v13, v0, Lwe/e;->C:I

    add-int v15, v13, v14

    if-ge v5, v15, :cond_53e

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lwe/e;->D:I

    aget-object v5, v16, v5

    const/high16 v13, 0x40000000    # 2.0f

    iput v13, v5, Lwe/f;->c:I

    goto :goto_52b

    :cond_53e
    aget-object v5, v16, v13

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    invoke-virtual {v0, v8, v12, v5, v3}, Lwe/c;->g(IILwe/g;I)I

    move-result v5

    move v13, v14

    :goto_547
    const/4 v15, 0x2

    if-lt v13, v15, :cond_56d

    aget-object v15, v27, v3

    add-int/lit8 v18, v13, -0x2

    aget v15, v15, v18

    add-int/2addr v15, v5

    move/from16 v18, v5

    iget v5, v0, Lwe/e;->C:I

    add-int v20, v5, v13

    move-object/from16 v28, v7

    aget-object v7, v16, v20

    move/from16 v20, v8

    iget v8, v7, Lwe/f;->c:I

    if-ge v15, v8, :cond_564

    invoke-virtual {v7, v15, v5, v12}, Lwe/f;->a(III)V

    :cond_564
    add-int/lit8 v13, v13, -0x1

    move/from16 v5, v18

    move/from16 v8, v20

    move-object/from16 v7, v28

    goto :goto_547

    :cond_56d
    move/from16 v18, v5

    move-object/from16 v28, v7

    move/from16 v20, v8

    if-nez v12, :cond_577

    add-int/lit8 v11, v14, 0x1

    :cond_577
    sub-int v5, v2, v14

    const/16 v24, 0x1

    add-int/lit8 v5, v5, -0x1

    const/4 v15, 0x2

    if-ge v5, v15, :cond_582

    goto/16 :goto_60d

    :cond_582
    if-le v5, v9, :cond_585

    move v5, v9

    :cond_585
    add-int/lit8 v7, v14, 0x1

    iget v8, v0, Lwe/e;->C:I

    aget-object v8, v16, v8

    iget-object v8, v8, Lwe/f;->b:[I

    aget v8, v8, v12

    iget v13, v4, Lve/e;->g:I

    add-int/2addr v13, v7

    const/16 v24, 0x1

    add-int/lit8 v8, v8, 0x1

    const/4 v15, 0x0

    invoke-static {v6, v13, v8, v15, v5}, Lcd/q0;->e([BIIII)I

    move-result v5

    const/4 v15, 0x2

    if-lt v5, v15, :cond_60d

    aget-object v7, v27, v3

    add-int/lit8 v8, v14, -0x2

    aget v7, v7, v8

    add-int v7, v7, v18

    iget v8, v0, Lwe/e;->C:I

    aget-object v8, v16, v8

    iget-object v8, v8, Lwe/f;->a:Lwe/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v8, v8, Lwe/g;->a:I

    iput v8, v1, Lwe/g;->a:I

    invoke-virtual {v1}, Lwe/g;->c()V

    const/4 v15, 0x0

    invoke-virtual {v4, v14, v15}, Lve/e;->c(II)I

    move-result v34

    invoke-virtual {v4, v15}, Lve/e;->b(I)I

    move-result v35

    const/4 v8, 0x1

    invoke-virtual {v4, v14, v8}, Lve/e;->c(II)I

    move-result v36

    add-int v37, v32, v14

    iget-object v13, v0, Lwe/e;->G:Lwe/g;

    iget-object v15, v0, Lwe/c;->o:Lwe/c$b;

    move-object/from16 v38, v13

    move-object/from16 v33, v15

    invoke-virtual/range {v33 .. v38}, Lwe/c$b;->b(IIIILwe/g;)I

    move-result v13

    add-int/2addr v7, v13

    invoke-virtual {v1}, Lwe/g;->b()V

    add-int/lit8 v37, v37, 0x1

    and-int v13, v37, v17

    invoke-virtual {v0, v5, v1, v13}, Lwe/c;->f(ILwe/g;I)I

    move-result v13

    add-int/2addr v13, v7

    iget v7, v0, Lwe/e;->C:I

    add-int/2addr v7, v14

    add-int/2addr v7, v8

    add-int/2addr v7, v5

    :goto_5e4
    iget v5, v0, Lwe/e;->D:I

    if-ge v5, v7, :cond_5f3

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lwe/e;->D:I

    aget-object v5, v16, v5

    const/high16 v8, 0x40000000    # 2.0f

    iput v8, v5, Lwe/f;->c:I

    goto :goto_5e4

    :cond_5f3
    aget-object v5, v16, v7

    iget v7, v5, Lwe/f;->c:I

    if-ge v13, v7, :cond_60d

    iget v7, v0, Lwe/e;->C:I

    iput v13, v5, Lwe/f;->c:I

    add-int/2addr v14, v7

    const/4 v8, 0x1

    add-int/2addr v14, v8

    iput v14, v5, Lwe/f;->d:I

    const/4 v15, 0x0

    iput v15, v5, Lwe/f;->e:I

    iput-boolean v8, v5, Lwe/f;->f:Z

    iput-boolean v8, v5, Lwe/f;->g:Z

    iput v7, v5, Lwe/f;->h:I

    iput v12, v5, Lwe/f;->i:I

    :cond_60d
    :goto_60d
    add-int/lit8 v12, v12, 0x1

    move/from16 v8, v20

    move-object/from16 v7, v28

    const/4 v5, 0x2

    goto/16 :goto_50d

    :cond_616
    move-object/from16 v28, v7

    iget-object v5, v0, Lwe/e;->E:Lve/f;

    iget v7, v5, Lve/f;->c:I

    if-lez v7, :cond_64c

    iget-object v8, v5, Lve/f;->a:[I

    add-int/lit8 v7, v7, -0x1

    aget v7, v8, v7

    if-le v7, v2, :cond_63e

    const/4 v12, 0x0

    iput v12, v5, Lve/f;->c:I

    :goto_629
    iget-object v5, v0, Lwe/e;->E:Lve/f;

    iget-object v7, v5, Lve/f;->a:[I

    iget v8, v5, Lve/f;->c:I

    aget v10, v7, v8

    if-ge v10, v2, :cond_638

    add-int/lit8 v8, v8, 0x1

    iput v8, v5, Lve/f;->c:I

    goto :goto_629

    :cond_638
    add-int/lit8 v10, v8, 0x1

    iput v10, v5, Lve/f;->c:I

    aput v2, v7, v8

    :cond_63e
    iget-object v5, v0, Lwe/e;->E:Lve/f;

    iget-object v7, v5, Lve/f;->a:[I

    iget v5, v5, Lve/f;->c:I

    const/16 v24, 0x1

    add-int/lit8 v5, v5, -0x1

    aget v5, v7, v5

    if-ge v5, v11, :cond_650

    :cond_64c
    move/from16 v18, v2

    goto/16 :goto_755

    :cond_650
    :goto_650
    iget v5, v0, Lwe/e;->D:I

    iget v7, v0, Lwe/e;->C:I

    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v10, v8, Lve/f;->a:[I

    iget v8, v8, Lve/f;->c:I

    add-int/lit8 v8, v8, -0x1

    aget v8, v10, v8

    add-int/2addr v8, v7

    if-ge v5, v8, :cond_66e

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lwe/e;->D:I

    aget-object v5, v16, v5

    const/high16 v8, 0x40000000    # 2.0f

    iput v8, v5, Lwe/f;->c:I

    const/16 v24, 0x1

    goto :goto_650

    :cond_66e
    aget-object v5, v16, v7

    iget-object v5, v5, Lwe/f;->a:Lwe/g;

    iget v5, v5, Lwe/g;->a:I

    aget-short v5, v19, v5

    const/4 v12, 0x0

    invoke-static {v5, v12}, Lxe/b;->u(II)I

    move-result v5

    add-int v5, v5, v29

    const/4 v7, 0x0

    :goto_67e
    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v8, v8, Lve/f;->a:[I

    aget v8, v8, v7

    if-le v11, v8, :cond_689

    add-int/lit8 v7, v7, 0x1

    goto :goto_67e

    :cond_689
    :goto_689
    iget-object v8, v0, Lwe/e;->E:Lve/f;

    iget-object v8, v8, Lve/f;->b:[I

    aget v8, v8, v7

    invoke-virtual {v0, v5, v8, v11, v3}, Lwe/c;->h(IIII)I

    move-result v10

    iget v12, v0, Lwe/e;->C:I

    add-int v13, v12, v11

    aget-object v13, v16, v13

    iget v14, v13, Lwe/f;->c:I

    if-ge v10, v14, :cond_6a2

    add-int/lit8 v14, v8, 0x4

    invoke-virtual {v13, v10, v12, v14}, Lwe/f;->a(III)V

    :cond_6a2
    iget-object v12, v0, Lwe/e;->E:Lve/f;

    iget-object v12, v12, Lve/f;->a:[I

    aget v12, v12, v7

    if-eq v11, v12, :cond_6b2

    move/from16 v18, v2

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v14, 0x1

    const/4 v15, 0x2

    goto/16 :goto_74b

    :cond_6b2
    sub-int v12, v2, v11

    const/16 v24, 0x1

    add-int/lit8 v12, v12, -0x1

    const/4 v15, 0x2

    if-lt v12, v15, :cond_73f

    if-le v12, v9, :cond_6be

    move v12, v9

    :cond_6be
    add-int/lit8 v13, v11, 0x1

    iget v14, v4, Lve/e;->g:I

    add-int/2addr v14, v13

    add-int/lit8 v13, v8, 0x1

    move/from16 v18, v2

    const/4 v2, 0x0

    invoke-static {v6, v14, v13, v2, v12}, Lcd/q0;->e([BIIII)I

    move-result v12

    if-lt v12, v15, :cond_73c

    iget v13, v0, Lwe/e;->C:I

    aget-object v13, v16, v13

    iget-object v13, v13, Lwe/f;->a:Lwe/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v13, v13, Lwe/g;->a:I

    iput v13, v1, Lwe/g;->a:I

    invoke-virtual {v1}, Lwe/g;->d()V

    invoke-virtual {v4, v11, v2}, Lve/e;->c(II)I

    move-result v34

    invoke-virtual {v4, v2}, Lve/e;->b(I)I

    move-result v35

    const/4 v2, 0x1

    invoke-virtual {v4, v11, v2}, Lve/e;->c(II)I

    move-result v36

    add-int v37, v32, v11

    iget-object v13, v0, Lwe/e;->G:Lwe/g;

    iget-object v14, v0, Lwe/c;->o:Lwe/c$b;

    move-object/from16 v38, v13

    move-object/from16 v33, v14

    invoke-virtual/range {v33 .. v38}, Lwe/c$b;->b(IIIILwe/g;)I

    move-result v13

    add-int/2addr v10, v13

    invoke-virtual {v1}, Lwe/g;->b()V

    add-int/lit8 v37, v37, 0x1

    and-int v13, v37, v17

    invoke-virtual {v0, v12, v1, v13}, Lwe/c;->f(ILwe/g;I)I

    move-result v13

    add-int/2addr v13, v10

    iget v10, v0, Lwe/e;->C:I

    add-int/2addr v10, v11

    add-int/2addr v10, v2

    add-int/2addr v10, v12

    :goto_70b
    iget v2, v0, Lwe/e;->D:I

    if-ge v2, v10, :cond_71a

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lwe/e;->D:I

    aget-object v2, v16, v2

    const/high16 v12, 0x40000000    # 2.0f

    iput v12, v2, Lwe/f;->c:I

    goto :goto_70b

    :cond_71a
    const/high16 v12, 0x40000000    # 2.0f

    aget-object v2, v16, v10

    iget v10, v2, Lwe/f;->c:I

    if-ge v13, v10, :cond_73a

    iget v10, v0, Lwe/e;->C:I

    add-int/lit8 v8, v8, 0x4

    iput v13, v2, Lwe/f;->c:I

    add-int v13, v10, v11

    const/4 v14, 0x1

    add-int/2addr v13, v14

    iput v13, v2, Lwe/f;->d:I

    const/4 v13, 0x0

    iput v13, v2, Lwe/f;->e:I

    iput-boolean v14, v2, Lwe/f;->f:Z

    iput-boolean v14, v2, Lwe/f;->g:Z

    iput v10, v2, Lwe/f;->h:I

    iput v8, v2, Lwe/f;->i:I

    goto :goto_742

    :cond_73a
    :goto_73a
    const/4 v14, 0x1

    goto :goto_742

    :cond_73c
    :goto_73c
    const/high16 v12, 0x40000000    # 2.0f

    goto :goto_73a

    :cond_73f
    move/from16 v18, v2

    goto :goto_73c

    :goto_742
    add-int/lit8 v7, v7, 0x1

    iget-object v2, v0, Lwe/e;->E:Lve/f;

    iget v2, v2, Lve/f;->c:I

    if-ne v7, v2, :cond_74b

    goto :goto_759

    :cond_74b
    :goto_74b
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, v18

    goto/16 :goto_689

    :cond_751
    move/from16 v18, v2

    move-object/from16 v28, v7

    :goto_755
    const/high16 v12, 0x40000000    # 2.0f

    const/4 v14, 0x1

    const/4 v15, 0x2

    :goto_759
    move/from16 v1, v18

    move-object/from16 v7, v28

    move/from16 v13, v32

    goto/16 :goto_2e4

    :cond_761
    :goto_761
    iget v1, v0, Lwe/e;->C:I

    iput v1, v0, Lwe/e;->D:I

    aget-object v1, v16, v1

    iget v1, v1, Lwe/f;->d:I

    :goto_769
    iget v2, v0, Lwe/e;->C:I

    aget-object v3, v16, v2

    iget-boolean v4, v3, Lwe/f;->f:Z

    if-eqz v4, :cond_78f

    aget-object v4, v16, v1

    iput v2, v4, Lwe/f;->d:I

    const/4 v2, -0x1

    iput v2, v4, Lwe/f;->e:I

    add-int/lit8 v4, v1, -0x1

    iput v1, v0, Lwe/e;->C:I

    iget-boolean v5, v3, Lwe/f;->g:Z

    if-eqz v5, :cond_78d

    aget-object v5, v16, v4

    iput v1, v5, Lwe/f;->d:I

    iget v1, v3, Lwe/f;->i:I

    iput v1, v5, Lwe/f;->e:I

    iput v4, v0, Lwe/e;->C:I

    iget v1, v3, Lwe/f;->h:I

    goto :goto_790

    :cond_78d
    move v1, v4

    goto :goto_790

    :cond_78f
    const/4 v2, -0x1

    :goto_790
    aget-object v3, v16, v1

    iget v4, v3, Lwe/f;->d:I

    iget v5, v0, Lwe/e;->C:I

    iput v5, v3, Lwe/f;->d:I

    iput v1, v0, Lwe/e;->C:I

    const/16 v23, 0x0

    if-gtz v1, :cond_7ab

    aget-object v1, v16, v23

    iget v1, v1, Lwe/f;->d:I

    iput v1, v0, Lwe/e;->C:I

    aget-object v2, v16, v1

    iget v2, v2, Lwe/f;->e:I

    iput v2, v0, Lwe/c;->y:I

    return v1

    :cond_7ab
    move v1, v4

    goto :goto_769
.end method
