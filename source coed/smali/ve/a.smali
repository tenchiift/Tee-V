###### Class ve.a (ve.a)
.class public final Lve/a;
.super Lve/e;


# instance fields
.field public final l:Lve/c;

.field public final m:[I

.field public final n:Lve/f;

.field public final o:I

.field public final p:I

.field public q:I

.field public r:I


# direct methods
.method public constructor <init>(IIIIILqe/a;)V
    .registers 13

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lve/e;-><init>(IIIILqe/a;)V

    const/4 p1, -0x1

    iput p1, v0, Lve/a;->q:I

    add-int/lit8 p1, v1, 0x1

    iput p1, v0, Lve/a;->p:I

    iput p1, v0, Lve/a;->r:I

    new-instance p2, Lve/c;

    invoke-direct {p2, v1, v5}, Lve/c;-><init>(ILqe/a;)V

    iput-object p2, v0, Lve/a;->l:Lve/c;

    mul-int/lit8 p1, p1, 0x2

    const/4 p2, 0x0

    invoke-virtual {v5, p1, p2}, Lqe/a;->b(IZ)[I

    move-result-object p1

    iput-object p1, v0, Lve/a;->m:[I

    new-instance p1, Lve/f;

    add-int/lit8 p4, v4, -0x1

    invoke-direct {p1, p4}, Lve/f;-><init>(I)V

    iput-object p1, v0, Lve/a;->n:Lve/f;

    if-lez p5, :cond_2e

    goto :goto_32

    :cond_2e
    div-int/lit8 p4, v4, 0x2

    add-int/lit8 p5, p4, 0x10

    :goto_32
    iput p5, v0, Lve/a;->o:I

    return-void
.end method


# virtual methods
.method public final d()Lve/f;
    .registers 26

    move-object/from16 v0, p0

    iget-object v1, v0, Lve/a;->n:Lve/f;

    const/4 v2, 0x0

    iput v2, v1, Lve/f;->c:I

    iget-object v3, v1, Lve/f;->b:[I

    iget-object v4, v1, Lve/f;->a:[I

    invoke-virtual {v0}, Lve/a;->j()I

    move-result v5

    iget v6, v0, Lve/e;->c:I

    iget v7, v0, Lve/e;->d:I

    if-ge v5, v6, :cond_1c

    if-nez v5, :cond_18

    return-object v1

    :cond_18
    if-le v7, v5, :cond_1d

    move v7, v5

    goto :goto_1d

    :cond_1c
    move v5, v6

    :cond_1d
    :goto_1d
    iget v6, v0, Lve/e;->g:I

    iget-object v8, v0, Lve/a;->l:Lve/c;

    iget-object v9, v0, Lve/e;->e:[B

    invoke-virtual {v8, v6, v9}, Lve/c;->a(I[B)V

    iget v6, v0, Lve/a;->r:I

    iget-object v10, v8, Lve/c;->b:[I

    iget v11, v8, Lve/c;->f:I

    aget v10, v10, v11

    sub-int v10, v6, v10

    iget-object v11, v8, Lve/c;->c:[I

    iget v12, v8, Lve/c;->g:I

    aget v11, v11, v12

    sub-int v11, v6, v11

    iget-object v12, v8, Lve/c;->d:[I

    iget v13, v8, Lve/c;->h:I

    aget v12, v12, v13

    invoke-virtual {v8, v6}, Lve/c;->b(I)V

    iget v6, v0, Lve/a;->p:I

    const/4 v8, 0x1

    if-ge v10, v6, :cond_5a

    iget v13, v0, Lve/e;->g:I

    sub-int v14, v13, v10

    aget-byte v14, v9, v14

    aget-byte v13, v9, v13

    if-ne v14, v13, :cond_5a

    const/4 v13, 0x2

    aput v13, v4, v2

    add-int/lit8 v14, v10, -0x1

    aput v14, v3, v2

    iput v8, v1, Lve/f;->c:I

    goto :goto_5b

    :cond_5a
    const/4 v13, 0x0

    :goto_5b
    const/4 v14, 0x3

    if-eq v10, v11, :cond_79

    if-ge v11, v6, :cond_79

    iget v15, v0, Lve/e;->g:I

    sub-int v16, v15, v11

    const/16 v17, 0x0

    aget-byte v2, v9, v16

    aget-byte v15, v9, v15

    if-ne v2, v15, :cond_7b

    iget v2, v1, Lve/f;->c:I

    add-int/lit8 v10, v2, 0x1

    iput v10, v1, Lve/f;->c:I

    add-int/lit8 v10, v11, -0x1

    aput v10, v3, v2

    move v10, v11

    const/4 v13, 0x3

    goto :goto_7b

    :cond_79
    const/16 v17, 0x0

    :cond_7b
    :goto_7b
    iget v2, v1, Lve/f;->c:I

    if-lez v2, :cond_90

    iget v2, v0, Lve/e;->g:I

    invoke-static {v9, v2, v10, v13, v5}, Lcd/q0;->e([BIIII)I

    move-result v13

    iget v2, v1, Lve/f;->c:I

    sub-int/2addr v2, v8

    aput v13, v4, v2

    if-lt v13, v7, :cond_90

    invoke-virtual {v0, v7, v12}, Lve/a;->k(II)V

    return-object v1

    :cond_90
    if-ge v13, v14, :cond_93

    goto :goto_94

    :cond_93
    move v14, v13

    :goto_94
    iget v2, v0, Lve/a;->q:I

    shl-int/2addr v2, v8

    add-int/lit8 v10, v2, 0x1

    iget v11, v0, Lve/a;->o:I

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    :goto_9f
    iget v8, v0, Lve/a;->r:I

    sub-int/2addr v8, v12

    add-int/lit8 v18, v11, -0x1

    move/from16 v19, v2

    iget-object v2, v0, Lve/a;->m:[I

    if-eqz v11, :cond_ac

    if-lt v8, v6, :cond_b0

    :cond_ac
    move-object/from16 v21, v2

    goto/16 :goto_127

    :cond_b0
    iget v11, v0, Lve/a;->q:I

    sub-int v20, v11, v8

    if-le v8, v11, :cond_b8

    move v11, v6

    goto :goto_b9

    :cond_b8
    const/4 v11, 0x0

    :goto_b9
    add-int v20, v20, v11

    shl-int/lit8 v11, v20, 0x1

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v20

    move-object/from16 v21, v2

    iget v2, v0, Lve/e;->g:I

    add-int v22, v2, v20

    sub-int v23, v22, v8

    move-object/from16 v24, v3

    aget-byte v3, v9, v23

    move-object/from16 v23, v4

    aget-byte v4, v9, v22

    if-ne v3, v4, :cond_fa

    add-int/lit8 v3, v20, 0x1

    invoke-static {v9, v2, v8, v3, v5}, Lcd/q0;->e([BIIII)I

    move-result v2

    if-le v2, v14, :cond_f8

    iget v3, v1, Lve/f;->c:I

    aput v2, v23, v3

    add-int/lit8 v4, v8, -0x1

    aput v4, v24, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lve/f;->c:I

    if-lt v2, v7, :cond_f4

    aget v2, v21, v11

    aput v2, v21, v19

    add-int/lit8 v11, v11, 0x1

    aget v2, v21, v11

    aput v2, v21, v10

    return-object v1

    :cond_f4
    move v14, v2

    move/from16 v20, v14

    goto :goto_fa

    :cond_f8
    move/from16 v20, v2

    :cond_fa
    :goto_fa
    iget v2, v0, Lve/e;->g:I

    add-int v2, v2, v20

    sub-int v3, v2, v8

    aget-byte v3, v9, v3

    and-int/lit16 v3, v3, 0xff

    aget-byte v2, v9, v2

    and-int/lit16 v2, v2, 0xff

    if-ge v3, v2, :cond_115

    aput v12, v21, v19

    add-int/lit8 v11, v11, 0x1

    aget v2, v21, v11

    move v12, v2

    move v2, v11

    move/from16 v15, v20

    goto :goto_11f

    :cond_115
    aput v12, v21, v10

    aget v2, v21, v11

    move v12, v2

    move v10, v11

    move/from16 v2, v19

    move/from16 v13, v20

    :goto_11f
    move/from16 v11, v18

    move-object/from16 v4, v23

    move-object/from16 v3, v24

    goto/16 :goto_9f

    :goto_127
    aput v17, v21, v10

    aput v17, v21, v19

    return-object v1
.end method

.method public final h(Lqe/a;)V
    .registers 4

    iget-object v0, p0, Lve/a;->m:[I

    invoke-virtual {p1, v0}, Lqe/a;->d([I)V

    iget-object v0, p0, Lve/a;->l:Lve/c;

    iget-object v1, v0, Lve/c;->d:[I

    invoke-virtual {p1, v1}, Lqe/a;->d([I)V

    iget-object v1, v0, Lve/c;->c:[I

    invoke-virtual {p1, v1}, Lqe/a;->d([I)V

    iget-object v0, v0, Lve/c;->b:[I

    invoke-virtual {p1, v0}, Lqe/a;->d([I)V

    iget-object v0, p0, Lve/e;->e:[B

    invoke-virtual {p1, v0}, Lqe/a;->c([B)V

    return-void
.end method

.method public final i(I)V
    .registers 6

    :goto_0
    add-int/lit8 v0, p1, -0x1

    if-lez p1, :cond_29

    invoke-virtual {p0}, Lve/a;->j()I

    move-result p1

    iget v1, p0, Lve/e;->d:I

    if-ge p1, v1, :cond_f

    if-nez p1, :cond_10

    goto :goto_27

    :cond_f
    move p1, v1

    :cond_10
    iget-object v1, p0, Lve/e;->e:[B

    iget v2, p0, Lve/e;->g:I

    iget-object v3, p0, Lve/a;->l:Lve/c;

    invoke-virtual {v3, v2, v1}, Lve/c;->a(I[B)V

    iget-object v1, v3, Lve/c;->d:[I

    iget v2, v3, Lve/c;->h:I

    aget v1, v1, v2

    iget v2, p0, Lve/a;->r:I

    invoke-virtual {v3, v2}, Lve/c;->b(I)V

    invoke-virtual {p0, p1, v1}, Lve/a;->k(II)V

    :goto_27
    move p1, v0

    goto :goto_0

    :cond_29
    return-void
.end method

.method public final j()I
    .registers 7

    iget v0, p0, Lve/e;->d:I

    invoke-virtual {p0, v0}, Lve/e;->e(I)I

    move-result v0

    if-eqz v0, :cond_44

    iget v1, p0, Lve/a;->r:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lve/a;->r:I

    const v2, 0x7fffffff

    iget v3, p0, Lve/a;->p:I

    if-ne v1, v2, :cond_39

    sub-int/2addr v2, v3

    iget-object v1, p0, Lve/a;->l:Lve/c;

    iget-object v4, v1, Lve/c;->b:[I

    const/16 v5, 0x400

    invoke-static {v4, v5, v2}, Lve/e;->f([III)V

    iget-object v4, v1, Lve/c;->c:[I

    const/high16 v5, 0x10000

    invoke-static {v4, v5, v2}, Lve/e;->f([III)V

    iget-object v4, v1, Lve/c;->d:[I

    iget v1, v1, Lve/c;->e:I

    invoke-static {v4, v1, v2}, Lve/e;->f([III)V

    mul-int/lit8 v1, v3, 0x2

    iget-object v4, p0, Lve/a;->m:[I

    invoke-static {v4, v1, v2}, Lve/e;->f([III)V

    iget v1, p0, Lve/a;->r:I

    sub-int/2addr v1, v2

    iput v1, p0, Lve/a;->r:I

    :cond_39
    iget v1, p0, Lve/a;->q:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lve/a;->q:I

    if-ne v1, v3, :cond_44

    const/4 v1, 0x0

    iput v1, p0, Lve/a;->q:I

    :cond_44
    return v0
.end method

.method public final k(II)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget v2, v0, Lve/a;->q:I

    shl-int/lit8 v3, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    shl-int/lit8 v2, v2, 0x1

    iget v4, v0, Lve/a;->o:I

    move v6, v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v4, v3

    move v3, v2

    move/from16 v2, p2

    :goto_15
    iget v9, v0, Lve/a;->r:I

    sub-int/2addr v9, v2

    add-int/lit8 v10, v6, -0x1

    iget-object v11, v0, Lve/a;->m:[I

    if-eqz v6, :cond_22

    iget v6, v0, Lve/a;->p:I

    if-lt v9, v6, :cond_25

    :cond_22
    const/16 v17, 0x0

    goto :goto_79

    :cond_25
    iget v12, v0, Lve/a;->q:I

    sub-int v13, v12, v9

    if-le v9, v12, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v6, 0x0

    :goto_2d
    add-int/2addr v13, v6

    shl-int/lit8 v6, v13, 0x1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v13, v0, Lve/e;->g:I

    add-int v14, v13, v12

    sub-int/2addr v14, v9

    iget-object v15, v0, Lve/e;->e:[B

    aget-byte v14, v15, v14

    add-int v16, v13, v12

    const/16 v17, 0x0

    aget-byte v5, v15, v16

    if-ne v14, v5, :cond_58

    add-int/lit8 v12, v12, 0x1

    invoke-static {v15, v13, v9, v12, v1}, Lcd/q0;->e([BIIII)I

    move-result v12

    if-ne v12, v1, :cond_58

    aget v1, v11, v6

    aput v1, v11, v3

    add-int/lit8 v6, v6, 0x1

    aget v1, v11, v6

    aput v1, v11, v4

    return-void

    :cond_58
    iget v5, v0, Lve/e;->g:I

    add-int v13, v5, v12

    sub-int/2addr v13, v9

    aget-byte v9, v15, v13

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v5, v12

    aget-byte v5, v15, v5

    and-int/lit16 v5, v5, 0xff

    if-ge v9, v5, :cond_71

    aput v2, v11, v3

    add-int/lit8 v6, v6, 0x1

    aget v2, v11, v6

    move v3, v6

    move v8, v12

    goto :goto_77

    :cond_71
    aput v2, v11, v4

    aget v2, v11, v6

    move v4, v6

    move v7, v12

    :goto_77
    move v6, v10

    goto :goto_15

    :goto_79
    aput v17, v11, v4

    aput v17, v11, v3

    return-void
.end method
