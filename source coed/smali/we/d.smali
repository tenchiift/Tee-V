###### Class we.d (we.d)
.class public final Lwe/d;
.super Lwe/c;


# instance fields
.field public B:Lve/f;


# virtual methods
.method public final j()I
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lwe/c;->z:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_d

    invoke-virtual {v0}, Lwe/c;->i()Lve/f;

    move-result-object v1

    iput-object v1, v0, Lwe/d;->B:Lve/f;

    :cond_d
    iput v2, v0, Lwe/c;->y:I

    iget-object v1, v0, Lwe/c;->n:Lve/e;

    iget v2, v1, Lve/e;->j:I

    iget-object v3, v1, Lve/e;->e:[B

    iget v4, v1, Lve/e;->g:I

    sub-int/2addr v2, v4

    const/16 v4, 0x111

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ge v2, v4, :cond_26

    const/16 v18, 0x1

    goto/16 :goto_116

    :cond_26
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2a
    iget v10, v0, Lwe/c;->r:I

    iget-object v11, v0, Lwe/a;->b:[I

    const/4 v12, 0x4

    if-ge v7, v12, :cond_4e

    aget v11, v11, v7

    iget v12, v1, Lve/e;->g:I

    add-int/2addr v11, v5

    invoke-static {v3, v12, v11, v6, v2}, Lcd/q0;->e([BIIII)I

    move-result v11

    if-ge v11, v4, :cond_3d

    goto :goto_4b

    :cond_3d
    if-lt v11, v10, :cond_47

    iput v7, v0, Lwe/c;->y:I

    add-int/lit8 v1, v11, -0x1

    invoke-virtual {v0, v1}, Lwe/c;->k(I)V

    return v11

    :cond_47
    if-le v11, v8, :cond_4b

    move v9, v7

    move v8, v11

    :cond_4b
    :goto_4b
    add-int/lit8 v7, v7, 0x1

    goto :goto_2a

    :cond_4e
    iget-object v7, v0, Lwe/d;->B:Lve/f;

    iget v13, v7, Lve/f;->c:I

    if-lez v13, :cond_9a

    iget-object v14, v7, Lve/f;->a:[I

    sub-int/2addr v13, v5

    aget v14, v14, v13

    iget-object v7, v7, Lve/f;->b:[I

    aget v7, v7, v13

    if-lt v14, v10, :cond_68

    add-int/2addr v7, v12

    iput v7, v0, Lwe/c;->y:I

    add-int/lit8 v1, v14, -0x1

    invoke-virtual {v0, v1}, Lwe/c;->k(I)V

    return v14

    :cond_68
    :goto_68
    iget-object v10, v0, Lwe/d;->B:Lve/f;

    iget v13, v10, Lve/f;->c:I

    if-le v13, v5, :cond_90

    iget-object v15, v10, Lve/f;->a:[I

    add-int/lit8 v16, v13, -0x2

    aget v17, v15, v16

    const/16 v18, 0x1

    add-int/lit8 v5, v17, 0x1

    if-ne v14, v5, :cond_92

    iget-object v5, v10, Lve/f;->b:[I

    aget v6, v5, v16

    ushr-int/lit8 v12, v7, 0x7

    if-ge v6, v12, :cond_92

    add-int/lit8 v6, v13, -0x1

    iput v6, v10, Lve/f;->c:I

    add-int/lit8 v13, v13, -0x2

    aget v14, v15, v13

    aget v7, v5, v13

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v12, 0x4

    goto :goto_68

    :cond_90
    const/16 v18, 0x1

    :cond_92
    if-ne v14, v4, :cond_9e

    const/16 v5, 0x80

    if-lt v7, v5, :cond_9e

    const/4 v14, 0x1

    goto :goto_9e

    :cond_9a
    const/16 v18, 0x1

    const/4 v7, 0x0

    const/4 v14, 0x0

    :cond_9e
    :goto_9e
    if-lt v8, v4, :cond_bd

    add-int/lit8 v5, v8, 0x1

    if-ge v5, v14, :cond_b5

    add-int/lit8 v5, v8, 0x2

    if-lt v5, v14, :cond_ac

    const/16 v5, 0x200

    if-ge v7, v5, :cond_b5

    :cond_ac
    add-int/lit8 v5, v8, 0x3

    if-lt v5, v14, :cond_bd

    const v5, 0x8000

    if-lt v7, v5, :cond_bd

    :cond_b5
    iput v9, v0, Lwe/c;->y:I

    add-int/lit8 v1, v8, -0x1

    invoke-virtual {v0, v1}, Lwe/c;->k(I)V

    return v8

    :cond_bd
    if-lt v14, v4, :cond_116

    if-gt v2, v4, :cond_c2

    goto :goto_116

    :cond_c2
    invoke-virtual {v0}, Lwe/c;->i()Lve/f;

    move-result-object v2

    iput-object v2, v0, Lwe/d;->B:Lve/f;

    iget v5, v2, Lve/f;->c:I

    if-lez v5, :cond_f2

    iget-object v6, v2, Lve/f;->a:[I

    add-int/lit8 v5, v5, -0x1

    aget v6, v6, v5

    iget-object v2, v2, Lve/f;->b:[I

    aget v2, v2, v5

    if-lt v6, v14, :cond_da

    if-lt v2, v7, :cond_116

    :cond_da
    add-int/lit8 v5, v14, 0x1

    if-ne v6, v5, :cond_e4

    ushr-int/lit8 v8, v2, 0x7

    if-ge v7, v8, :cond_e3

    goto :goto_e4

    :cond_e3
    return v18

    :cond_e4
    :goto_e4
    if-gt v6, v5, :cond_116

    add-int/lit8 v6, v6, 0x1

    if-lt v6, v14, :cond_f2

    const/4 v5, 0x3

    if-lt v14, v5, :cond_f2

    ushr-int/lit8 v5, v7, 0x7

    if-ge v2, v5, :cond_f2

    return v18

    :cond_f2
    add-int/lit8 v2, v14, -0x1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x4

    :goto_fa
    if-ge v4, v5, :cond_10d

    aget v6, v11, v4

    iget v8, v1, Lve/e;->g:I

    add-int/lit8 v6, v6, 0x1

    const/4 v9, 0x0

    invoke-static {v3, v8, v6, v9, v2}, Lcd/q0;->e([BIIII)I

    move-result v6

    if-ne v6, v2, :cond_10a

    goto :goto_116

    :cond_10a
    add-int/lit8 v4, v4, 0x1

    goto :goto_fa

    :cond_10d
    add-int/2addr v7, v5

    iput v7, v0, Lwe/c;->y:I

    add-int/lit8 v1, v14, -0x2

    invoke-virtual {v0, v1}, Lwe/c;->k(I)V

    return v14

    :cond_116
    :goto_116
    return v18
.end method
