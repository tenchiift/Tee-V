###### Class ve.b (ve.b)
.class public final Lve/b;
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

    iput p1, v0, Lve/b;->q:I

    new-instance p1, Lve/c;

    invoke-direct {p1, v1, v5}, Lve/c;-><init>(ILqe/a;)V

    iput-object p1, v0, Lve/b;->l:Lve/c;

    add-int/lit8 p1, v1, 0x1

    iput p1, v0, Lve/b;->p:I

    const/4 p2, 0x0

    invoke-virtual {v5, p1, p2}, Lqe/a;->b(IZ)[I

    move-result-object p2

    iput-object p2, v0, Lve/b;->m:[I

    iput p1, v0, Lve/b;->r:I

    new-instance p1, Lve/f;

    add-int/lit8 p4, v4, -0x1

    invoke-direct {p1, p4}, Lve/f;-><init>(I)V

    iput-object p1, v0, Lve/b;->n:Lve/f;

    if-lez p5, :cond_2c

    goto :goto_30

    :cond_2c
    div-int/lit8 p4, v4, 0x4

    add-int/lit8 p5, p4, 0x4

    :goto_30
    iput p5, v0, Lve/b;->o:I

    return-void
.end method


# virtual methods
.method public final d()Lve/f;
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lve/b;->n:Lve/f;

    const/4 v2, 0x0

    iput v2, v1, Lve/f;->c:I

    iget-object v3, v1, Lve/f;->b:[I

    iget-object v4, v1, Lve/f;->a:[I

    invoke-virtual {v0}, Lve/b;->j()I

    move-result v5

    iget v6, v0, Lve/e;->c:I

    iget v7, v0, Lve/e;->d:I

    if-ge v5, v6, :cond_1d

    if-nez v5, :cond_19

    goto/16 :goto_e1

    :cond_19
    if-le v7, v5, :cond_1e

    move v7, v5

    goto :goto_1e

    :cond_1d
    move v5, v6

    :cond_1e
    :goto_1e
    iget v6, v0, Lve/e;->g:I

    iget-object v8, v0, Lve/b;->l:Lve/c;

    iget-object v9, v0, Lve/e;->e:[B

    invoke-virtual {v8, v6, v9}, Lve/c;->a(I[B)V

    iget v6, v0, Lve/b;->r:I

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

    iget v6, v0, Lve/b;->q:I

    iget-object v8, v0, Lve/b;->m:[I

    aput v12, v8, v6

    iget v6, v0, Lve/b;->p:I

    const/4 v13, 0x1

    if-ge v10, v6, :cond_61

    iget v14, v0, Lve/e;->g:I

    sub-int v15, v14, v10

    aget-byte v15, v9, v15

    aget-byte v14, v9, v14

    if-ne v15, v14, :cond_61

    const/4 v14, 0x2

    aput v14, v4, v2

    add-int/lit8 v15, v10, -0x1

    aput v15, v3, v2

    iput v13, v1, Lve/f;->c:I

    goto :goto_62

    :cond_61
    const/4 v14, 0x0

    :goto_62
    const/4 v15, 0x3

    if-eq v10, v11, :cond_80

    if-ge v11, v6, :cond_80

    iget v2, v0, Lve/e;->g:I

    sub-int v16, v2, v11

    const/16 v17, 0x1

    aget-byte v13, v9, v16

    aget-byte v2, v9, v2

    if-ne v13, v2, :cond_82

    iget v2, v1, Lve/f;->c:I

    add-int/lit8 v10, v2, 0x1

    iput v10, v1, Lve/f;->c:I

    add-int/lit8 v10, v11, -0x1

    aput v10, v3, v2

    move v10, v11

    const/4 v14, 0x3

    goto :goto_82

    :cond_80
    const/16 v17, 0x1

    :cond_82
    :goto_82
    iget v2, v1, Lve/f;->c:I

    if-lez v2, :cond_95

    iget v2, v0, Lve/e;->g:I

    invoke-static {v9, v2, v10, v14, v5}, Lcd/q0;->e([BIIII)I

    move-result v14

    iget v2, v1, Lve/f;->c:I

    add-int/lit8 v2, v2, -0x1

    aput v14, v4, v2

    if-lt v14, v7, :cond_95

    goto :goto_e1

    :cond_95
    if-ge v14, v15, :cond_98

    goto :goto_99

    :cond_98
    move v15, v14

    :goto_99
    iget v2, v0, Lve/b;->o:I

    :goto_9b
    iget v10, v0, Lve/b;->r:I

    sub-int/2addr v10, v12

    add-int/lit8 v11, v2, -0x1

    if-eqz v2, :cond_e1

    if-lt v10, v6, :cond_a5

    goto :goto_e1

    :cond_a5
    iget v2, v0, Lve/b;->q:I

    sub-int v12, v2, v10

    if-le v10, v2, :cond_ad

    move v2, v6

    goto :goto_ae

    :cond_ad
    const/4 v2, 0x0

    :goto_ae
    add-int/2addr v12, v2

    aget v12, v8, v12

    iget v2, v0, Lve/e;->g:I

    add-int v13, v2, v15

    sub-int v14, v13, v10

    aget-byte v14, v9, v14

    aget-byte v13, v9, v13

    if-ne v14, v13, :cond_dc

    sub-int v13, v2, v10

    aget-byte v13, v9, v13

    aget-byte v14, v9, v2

    if-ne v13, v14, :cond_dc

    const/4 v13, 0x1

    invoke-static {v9, v2, v10, v13, v5}, Lcd/q0;->e([BIIII)I

    move-result v2

    if-le v2, v15, :cond_dd

    iget v14, v1, Lve/f;->c:I

    aput v2, v4, v14

    add-int/lit8 v10, v10, -0x1

    aput v10, v3, v14

    add-int/2addr v14, v13

    iput v14, v1, Lve/f;->c:I

    if-lt v2, v7, :cond_da

    goto :goto_e1

    :cond_da
    move v15, v2

    goto :goto_dd

    :cond_dc
    const/4 v13, 0x1

    :cond_dd
    :goto_dd
    move v2, v11

    const/16 v17, 0x1

    goto :goto_9b

    :cond_e1
    :goto_e1
    return-object v1
.end method

.method public final h(Lqe/a;)V
    .registers 4

    iget-object v0, p0, Lve/b;->m:[I

    invoke-virtual {p1, v0}, Lqe/a;->d([I)V

    iget-object v0, p0, Lve/b;->l:Lve/c;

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

    if-lez p1, :cond_26

    invoke-virtual {p0}, Lve/b;->j()I

    move-result p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lve/e;->e:[B

    iget v1, p0, Lve/e;->g:I

    iget-object v2, p0, Lve/b;->l:Lve/c;

    invoke-virtual {v2, v1, p1}, Lve/c;->a(I[B)V

    iget p1, p0, Lve/b;->q:I

    iget-object v1, v2, Lve/c;->d:[I

    iget v3, v2, Lve/c;->h:I

    aget v1, v1, v3

    iget-object v3, p0, Lve/b;->m:[I

    aput v1, v3, p1

    iget p1, p0, Lve/b;->r:I

    invoke-virtual {v2, p1}, Lve/c;->b(I)V

    :cond_24
    move p1, v0

    goto :goto_0

    :cond_26
    return-void
.end method

.method public final j()I
    .registers 7

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lve/e;->e(I)I

    move-result v0

    if-eqz v0, :cond_41

    iget v1, p0, Lve/b;->r:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lve/b;->r:I

    const v2, 0x7fffffff

    iget v3, p0, Lve/b;->p:I

    if-ne v1, v2, :cond_36

    sub-int/2addr v2, v3

    iget-object v1, p0, Lve/b;->l:Lve/c;

    iget-object v4, v1, Lve/c;->b:[I

    const/16 v5, 0x400

    invoke-static {v4, v5, v2}, Lve/e;->f([III)V

    iget-object v4, v1, Lve/c;->c:[I

    const/high16 v5, 0x10000

    invoke-static {v4, v5, v2}, Lve/e;->f([III)V

    iget-object v4, v1, Lve/c;->d:[I

    iget v1, v1, Lve/c;->e:I

    invoke-static {v4, v1, v2}, Lve/e;->f([III)V

    iget-object v1, p0, Lve/b;->m:[I

    invoke-static {v1, v3, v2}, Lve/e;->f([III)V

    iget v1, p0, Lve/b;->r:I

    sub-int/2addr v1, v2

    iput v1, p0, Lve/b;->r:I

    :cond_36
    iget v1, p0, Lve/b;->q:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lve/b;->q:I

    if-ne v1, v3, :cond_41

    const/4 v1, 0x0

    iput v1, p0, Lve/b;->q:I

    :cond_41
    return v0
.end method
