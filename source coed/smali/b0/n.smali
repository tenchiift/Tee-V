###### Class b0.n (b0.n)
.class public final Lb0/n;
.super Lb0/p;


# instance fields
.field public k:Lb0/f;

.field public l:Lb0/a;


# virtual methods
.method public final a(Lb0/d;)V
    .registers 12

    iget-object p1, p0, Lb0/p;->j:Lb0/p$a;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_146

    iget-object p1, p0, Lb0/p;->e:Lb0/g;

    iget-boolean v2, p1, Lb0/f;->c:Z

    sget-object v3, La0/h$a;->c:La0/h$a;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    if-eqz v2, :cond_6d

    iget-boolean v2, p1, Lb0/f;->j:Z

    if-nez v2, :cond_6d

    iget-object v2, p0, Lb0/p;->d:La0/h$a;

    if-ne v2, v3, :cond_6d

    iget-object v2, p0, Lb0/p;->b:La0/h;

    iget v6, v2, La0/h;->s:I

    const/4 v7, 0x2

    if-eq v6, v7, :cond_55

    if-eq v6, v1, :cond_27

    goto :goto_6d

    :cond_27
    iget-object v1, v2, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    iget-boolean v6, v1, Lb0/f;->j:Z

    if-eqz v6, :cond_6d

    iget v6, v2, La0/h;->Z:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_4b

    if-eqz v6, :cond_43

    if-eq v6, v0, :cond_3a

    const/4 v1, 0x0

    goto :goto_51

    :cond_3a
    iget v1, v1, Lb0/f;->g:I

    int-to-float v1, v1

    iget v2, v2, La0/h;->Y:F

    :goto_3f
    div-float/2addr v1, v2

    :goto_40
    add-float/2addr v1, v4

    float-to-int v1, v1

    goto :goto_51

    :cond_43
    iget v1, v1, Lb0/f;->g:I

    int-to-float v1, v1

    iget v2, v2, La0/h;->Y:F

    mul-float v1, v1, v2

    goto :goto_40

    :cond_4b
    iget v1, v1, Lb0/f;->g:I

    int-to-float v1, v1

    iget v2, v2, La0/h;->Y:F

    goto :goto_3f

    :goto_51
    invoke-virtual {p1, v1}, Lb0/g;->d(I)V

    goto :goto_6d

    :cond_55
    iget-object v1, v2, La0/h;->V:La0/h;

    if-eqz v1, :cond_6d

    iget-object v1, v1, La0/h;->e:Lb0/n;

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    iget-boolean v6, v1, Lb0/f;->j:Z

    if-eqz v6, :cond_6d

    iget v2, v2, La0/h;->z:F

    iget v1, v1, Lb0/f;->g:I

    int-to-float v1, v1

    mul-float v1, v1, v2

    add-float/2addr v1, v4

    float-to-int v1, v1

    invoke-virtual {p1, v1}, Lb0/g;->d(I)V

    :cond_6d
    :goto_6d
    iget-object v1, p0, Lb0/p;->h:Lb0/f;

    iget-boolean v2, v1, Lb0/f;->c:Z

    iget-object v6, v1, Lb0/f;->l:Ljava/util/ArrayList;

    if-eqz v2, :cond_145

    iget-object v2, p0, Lb0/p;->i:Lb0/f;

    iget-boolean v7, v2, Lb0/f;->c:Z

    iget-object v8, v2, Lb0/f;->l:Ljava/util/ArrayList;

    if-nez v7, :cond_7f

    goto/16 :goto_145

    :cond_7f
    iget-boolean v7, v1, Lb0/f;->j:Z

    if-eqz v7, :cond_8d

    iget-boolean v7, v2, Lb0/f;->j:Z

    if-eqz v7, :cond_8d

    iget-boolean v7, p1, Lb0/f;->j:Z

    if-eqz v7, :cond_8d

    goto/16 :goto_145

    :cond_8d
    iget-boolean v7, p1, Lb0/f;->j:Z

    if-nez v7, :cond_c3

    iget-object v7, p0, Lb0/p;->d:La0/h$a;

    if-ne v7, v3, :cond_c3

    iget-object v7, p0, Lb0/p;->b:La0/h;

    iget v9, v7, La0/h;->r:I

    if-nez v9, :cond_c3

    invoke-virtual {v7}, La0/h;->y()Z

    move-result v7

    if-nez v7, :cond_c3

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/f;

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    iget v0, v0, Lb0/f;->g:I

    iget v4, v1, Lb0/f;->f:I

    add-int/2addr v0, v4

    iget v3, v3, Lb0/f;->g:I

    iget v4, v2, Lb0/f;->f:I

    add-int/2addr v3, v4

    sub-int v4, v3, v0

    invoke-virtual {v1, v0}, Lb0/f;->d(I)V

    invoke-virtual {v2, v3}, Lb0/f;->d(I)V

    invoke-virtual {p1, v4}, Lb0/g;->d(I)V

    return-void

    :cond_c3
    iget-boolean v7, p1, Lb0/f;->j:Z

    if-nez v7, :cond_fd

    iget-object v7, p0, Lb0/p;->d:La0/h$a;

    if-ne v7, v3, :cond_fd

    iget v3, p0, Lb0/p;->a:I

    if-ne v3, v0, :cond_fd

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_fd

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_fd

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/f;

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    iget v0, v0, Lb0/f;->g:I

    iget v7, v1, Lb0/f;->f:I

    add-int/2addr v0, v7

    iget v3, v3, Lb0/f;->g:I

    iget v7, v2, Lb0/f;->f:I

    add-int/2addr v3, v7

    sub-int/2addr v3, v0

    iget v0, p1, Lb0/g;->m:I

    if-ge v3, v0, :cond_fa

    invoke-virtual {p1, v3}, Lb0/g;->d(I)V

    goto :goto_fd

    :cond_fa
    invoke-virtual {p1, v0}, Lb0/g;->d(I)V

    :cond_fd
    :goto_fd
    iget-boolean v0, p1, Lb0/f;->j:Z

    if-nez v0, :cond_102

    goto :goto_145

    :cond_102
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_145

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_145

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/f;

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    iget v5, v0, Lb0/f;->g:I

    iget v6, v1, Lb0/f;->f:I

    add-int/2addr v6, v5

    iget v7, v3, Lb0/f;->g:I

    iget v8, v2, Lb0/f;->f:I

    add-int/2addr v8, v7

    iget-object v9, p0, Lb0/p;->b:La0/h;

    iget v9, v9, La0/h;->g0:F

    if-ne v0, v3, :cond_12d

    const/high16 v9, 0x3f000000    # 0.5f

    goto :goto_12f

    :cond_12d
    move v5, v6

    move v7, v8

    :goto_12f
    sub-int/2addr v7, v5

    iget v0, p1, Lb0/f;->g:I

    sub-int/2addr v7, v0

    int-to-float v0, v5

    add-float/2addr v0, v4

    int-to-float v3, v7

    mul-float v3, v3, v9

    add-float/2addr v3, v0

    float-to-int v0, v3

    invoke-virtual {v1, v0}, Lb0/f;->d(I)V

    iget v0, v1, Lb0/f;->g:I

    iget p1, p1, Lb0/f;->g:I

    add-int/2addr v0, p1

    invoke-virtual {v2, v0}, Lb0/f;->d(I)V

    :cond_145
    :goto_145
    return-void

    :cond_146
    iget-object p1, p0, Lb0/p;->b:La0/h;

    iget-object v1, p1, La0/h;->K:La0/e;

    iget-object p1, p1, La0/h;->M:La0/e;

    invoke-virtual {p0, v1, p1, v0}, Lb0/p;->l(La0/e;La0/e;I)V

    return-void
.end method

.method public final d()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lb0/n;->k:Lb0/f;

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v3, v2, La0/h;->a:Z

    iget-object v4, v0, Lb0/p;->e:Lb0/g;

    if-eqz v3, :cond_13

    invoke-virtual {v2}, La0/h;->k()I

    move-result v2

    invoke-virtual {v4, v2}, Lb0/g;->d(I)V

    :cond_13
    iget-boolean v2, v4, Lb0/f;->j:Z

    iget-object v3, v4, Lb0/f;->k:Ljava/util/ArrayList;

    iget-object v5, v4, Lb0/f;->l:Ljava/util/ArrayList;

    sget-object v6, La0/h$a;->d:La0/h$a;

    sget-object v7, La0/h$a;->a:La0/h$a;

    sget-object v8, La0/h$a;->c:La0/h$a;

    const/4 v9, 0x1

    iget-object v10, v0, Lb0/p;->i:Lb0/f;

    iget-object v11, v0, Lb0/p;->h:Lb0/f;

    if-nez v2, :cond_90

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v12, v2, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v9

    iput-object v12, v0, Lb0/p;->d:La0/h$a;

    iget-boolean v2, v2, La0/h;->E:Z

    if-eqz v2, :cond_39

    new-instance v2, Lb0/a;

    invoke-direct {v2, v0}, Lb0/g;-><init>(Lb0/p;)V

    iput-object v2, v0, Lb0/n;->l:Lb0/a;

    :cond_39
    iget-object v2, v0, Lb0/p;->d:La0/h$a;

    if-eq v2, v8, :cond_be

    if-ne v2, v6, :cond_84

    iget-object v6, v0, Lb0/p;->b:La0/h;

    iget-object v6, v6, La0/h;->V:La0/h;

    if-eqz v6, :cond_84

    iget-object v12, v6, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v9

    if-ne v12, v7, :cond_84

    invoke-virtual {v6}, La0/h;->k()I

    move-result v1

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->K:La0/e;

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->M:La0/e;

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, v6, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->h:Lb0/f;

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->K:La0/e;

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    invoke-static {v11, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v2, v6, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->M:La0/e;

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-static {v10, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {v4, v1}, Lb0/g;->d(I)V

    return-void

    :cond_84
    if-ne v2, v7, :cond_be

    iget-object v2, v0, Lb0/p;->b:La0/h;

    invoke-virtual {v2}, La0/h;->k()I

    move-result v2

    invoke-virtual {v4, v2}, Lb0/g;->d(I)V

    goto :goto_be

    :cond_90
    iget-object v2, v0, Lb0/p;->d:La0/h$a;

    if-ne v2, v6, :cond_be

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v6, v2, La0/h;->V:La0/h;

    if-eqz v6, :cond_be

    iget-object v12, v6, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v9

    if-ne v12, v7, :cond_be

    iget-object v1, v6, La0/h;->e:Lb0/n;

    iget-object v1, v1, Lb0/p;->h:Lb0/f;

    iget-object v2, v2, La0/h;->K:La0/e;

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    invoke-static {v11, v1, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v1, v6, La0/h;->e:Lb0/n;

    iget-object v1, v1, Lb0/p;->i:Lb0/f;

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->M:La0/e;

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    neg-int v2, v2

    invoke-static {v10, v1, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_be
    :goto_be
    iget-boolean v2, v4, Lb0/f;->j:Z

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v12, 0x2

    const/4 v13, 0x3

    if-eqz v2, :cond_1de

    iget-object v14, v0, Lb0/p;->b:La0/h;

    iget-boolean v15, v14, La0/h;->a:Z

    if-eqz v15, :cond_1de

    iget-object v2, v14, La0/h;->R:[La0/e;

    aget-object v3, v2, v12

    iget-object v5, v3, La0/e;->f:La0/e;

    if-eqz v5, :cond_13d

    aget-object v8, v2, v13

    iget-object v8, v8, La0/e;->f:La0/e;

    if-eqz v8, :cond_13d

    invoke-virtual {v14}, La0/h;->y()Z

    move-result v2

    if-eqz v2, :cond_fa

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v12

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    iput v2, v11, Lb0/f;->f:I

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v13

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    neg-int v2, v2

    iput v2, v10, Lb0/f;->f:I

    goto :goto_131

    :cond_fa
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v12

    invoke-static {v2}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_113

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v12

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    invoke-static {v11, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_113
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v13

    invoke-static {v2}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_12d

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v13

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-static {v10, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_12d
    iput-boolean v9, v11, Lb0/f;->b:Z

    iput-boolean v9, v10, Lb0/f;->b:Z

    :goto_131
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v3, v2, La0/h;->E:Z

    if-eqz v3, :cond_366

    iget v2, v2, La0/h;->c0:I

    invoke-static {v1, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_13d
    if-eqz v5, :cond_163

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_366

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v12

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    invoke-static {v11, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v2, v4, Lb0/f;->g:I

    invoke-static {v10, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v3, v2, La0/h;->E:Z

    if-eqz v3, :cond_366

    iget v2, v2, La0/h;->c0:I

    invoke-static {v1, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_163
    aget-object v3, v2, v13

    iget-object v5, v3, La0/e;->f:La0/e;

    if-eqz v5, :cond_18f

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_183

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v13

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-static {v10, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v2, v4, Lb0/f;->g:I

    neg-int v2, v2

    invoke-static {v11, v10, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_183
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v3, v2, La0/h;->E:Z

    if-eqz v3, :cond_366

    iget v2, v2, La0/h;->c0:I

    invoke-static {v1, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_18f
    aget-object v2, v2, v7

    iget-object v3, v2, La0/e;->f:La0/e;

    if-eqz v3, :cond_1ac

    invoke-static {v2}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_366

    invoke-static {v1, v2, v6}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget v2, v2, La0/h;->c0:I

    neg-int v2, v2

    invoke-static {v11, v1, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v1, v4, Lb0/f;->g:I

    invoke-static {v10, v11, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_1ac
    instance-of v2, v14, La0/l;

    if-nez v2, :cond_366

    iget-object v2, v14, La0/h;->V:La0/h;

    if-eqz v2, :cond_366

    sget-object v2, La0/e$a;->f:La0/e$a;

    invoke-virtual {v14, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    iget-object v2, v2, La0/e;->f:La0/e;

    if-nez v2, :cond_366

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v3, v2, La0/h;->V:La0/h;

    iget-object v3, v3, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->h:Lb0/f;

    invoke-virtual {v2}, La0/h;->s()I

    move-result v2

    invoke-static {v11, v3, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v2, v4, Lb0/f;->g:I

    invoke-static {v10, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v3, v2, La0/h;->E:Z

    if-eqz v3, :cond_366

    iget v2, v2, La0/h;->c0:I

    invoke-static {v1, v11, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_1de
    if-nez v2, :cond_229

    iget-object v2, v0, Lb0/p;->d:La0/h$a;

    if-ne v2, v8, :cond_229

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget v14, v2, La0/h;->s:I

    if-eq v14, v12, :cond_20f

    if-eq v14, v13, :cond_1ed

    goto :goto_22c

    :cond_1ed
    invoke-virtual {v2}, La0/h;->y()Z

    move-result v2

    if-nez v2, :cond_22c

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget v14, v2, La0/h;->r:I

    if-ne v14, v13, :cond_1fa

    goto :goto_22c

    :cond_1fa
    iget-object v2, v2, La0/h;->d:Lb0/l;

    iget-object v2, v2, Lb0/p;->e:Lb0/g;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v9, v4, Lb0/f;->b:Z

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22c

    :cond_20f
    iget-object v2, v2, La0/h;->V:La0/h;

    if-nez v2, :cond_214

    goto :goto_22c

    :cond_214
    iget-object v2, v2, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->e:Lb0/g;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v9, v4, Lb0/f;->b:Z

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22c

    :cond_229
    invoke-virtual {v4, v0}, Lb0/f;->b(Lb0/p;)V

    :cond_22c
    :goto_22c
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v3, v2, La0/h;->R:[La0/e;

    aget-object v14, v3, v12

    iget-object v15, v14, La0/e;->f:La0/e;

    const/16 v16, 0x4

    if-eqz v15, :cond_28d

    aget-object v7, v3, v13

    iget-object v7, v7, La0/e;->f:La0/e;

    if-eqz v7, :cond_28d

    invoke-virtual {v2}, La0/h;->y()Z

    move-result v2

    if-eqz v2, :cond_25e

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v12

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    iput v2, v11, Lb0/f;->f:I

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v13

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    neg-int v2, v2

    iput v2, v10, Lb0/f;->f:I

    goto :goto_280

    :cond_25e
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-object v2, v2, La0/h;->R:[La0/e;

    aget-object v2, v2, v12

    invoke-static {v2}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v13

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v3

    if-eqz v2, :cond_277

    invoke-virtual {v2, v0}, Lb0/f;->b(Lb0/p;)V

    :cond_277
    if-eqz v3, :cond_27c

    invoke-virtual {v3, v0}, Lb0/f;->b(Lb0/p;)V

    :cond_27c
    sget-object v2, Lb0/p$a;->b:Lb0/p$a;

    iput-object v2, v0, Lb0/p;->j:Lb0/p$a;

    :goto_280
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v2, v2, La0/h;->E:Z

    if-eqz v2, :cond_35e

    iget-object v2, v0, Lb0/n;->l:Lb0/a;

    invoke-virtual {v0, v1, v11, v9, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    goto/16 :goto_35e

    :cond_28d
    const/4 v7, 0x0

    if-eqz v15, :cond_2d7

    invoke-static {v14}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_35e

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v12

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    invoke-static {v11, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {v0, v10, v11, v9, v4}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v2, v2, La0/h;->E:Z

    if-eqz v2, :cond_2b1

    iget-object v2, v0, Lb0/n;->l:Lb0/a;

    invoke-virtual {v0, v1, v11, v9, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    :cond_2b1
    iget-object v1, v0, Lb0/p;->d:La0/h$a;

    if-ne v1, v8, :cond_35e

    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget v2, v1, La0/h;->Y:F

    cmpl-float v2, v2, v7

    if-lez v2, :cond_35e

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v2, v1, Lb0/p;->d:La0/h$a;

    if-ne v2, v8, :cond_35e

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    iget-object v1, v1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, v4, Lb0/f;->a:Lb0/p;

    goto/16 :goto_35e

    :cond_2d7
    aget-object v12, v3, v13

    iget-object v14, v12, La0/e;->f:La0/e;

    const/4 v15, -0x1

    if-eqz v14, :cond_301

    invoke-static {v12}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_35e

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->R:[La0/e;

    aget-object v3, v3, v13

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-static {v10, v2, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {v0, v11, v10, v15, v4}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v2, v2, La0/h;->E:Z

    if-eqz v2, :cond_35e

    iget-object v2, v0, Lb0/n;->l:Lb0/a;

    invoke-virtual {v0, v1, v11, v9, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    goto :goto_35e

    :cond_301
    aget-object v3, v3, v16

    iget-object v12, v3, La0/e;->f:La0/e;

    if-eqz v12, :cond_319

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v2

    if-eqz v2, :cond_35e

    invoke-static {v1, v2, v6}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v2, v0, Lb0/n;->l:Lb0/a;

    invoke-virtual {v0, v11, v1, v15, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    invoke-virtual {v0, v10, v11, v9, v4}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    goto :goto_35e

    :cond_319
    instance-of v3, v2, La0/l;

    if-nez v3, :cond_35e

    iget-object v3, v2, La0/h;->V:La0/h;

    if-eqz v3, :cond_35e

    iget-object v3, v3, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->h:Lb0/f;

    invoke-virtual {v2}, La0/h;->s()I

    move-result v2

    invoke-static {v11, v3, v2}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {v0, v10, v11, v9, v4}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget-boolean v2, v2, La0/h;->E:Z

    if-eqz v2, :cond_33a

    iget-object v2, v0, Lb0/n;->l:Lb0/a;

    invoke-virtual {v0, v1, v11, v9, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    :cond_33a
    iget-object v1, v0, Lb0/p;->d:La0/h$a;

    if-ne v1, v8, :cond_35e

    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget v2, v1, La0/h;->Y:F

    cmpl-float v2, v2, v7

    if-lez v2, :cond_35e

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v2, v1, Lb0/p;->d:La0/h$a;

    if-ne v2, v8, :cond_35e

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    iget-object v1, v1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, v4, Lb0/f;->a:Lb0/p;

    :cond_35e
    :goto_35e
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_366

    iput-boolean v9, v4, Lb0/f;->c:Z

    :cond_366
    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lb0/p;->h:Lb0/f;

    iget-boolean v1, v0, Lb0/f;->j:Z

    if-eqz v1, :cond_c

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget v0, v0, Lb0/f;->g:I

    iput v0, v1, La0/h;->b0:I

    :cond_c
    return-void
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lb0/p;->c:Lb0/m;

    iget-object v0, p0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v0}, Lb0/f;->c()V

    iget-object v0, p0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v0}, Lb0/f;->c()V

    iget-object v0, p0, Lb0/n;->k:Lb0/f;

    invoke-virtual {v0}, Lb0/f;->c()V

    iget-object v0, p0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v0}, Lb0/f;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lb0/p;->g:Z

    return-void
.end method

.method public final k()Z
    .registers 4

    iget-object v0, p0, Lb0/p;->d:La0/h$a;

    sget-object v1, La0/h$a;->c:La0/h$a;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget v0, v0, La0/h;->s:I

    if-nez v0, :cond_e

    return v2

    :cond_e
    const/4 v0, 0x0

    return v0

    :cond_10
    return v2
.end method

.method public final m()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lb0/p;->g:Z

    iget-object v1, p0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v1}, Lb0/f;->c()V

    iput-boolean v0, v1, Lb0/f;->j:Z

    iget-object v1, p0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1}, Lb0/f;->c()V

    iput-boolean v0, v1, Lb0/f;->j:Z

    iget-object v1, p0, Lb0/n;->k:Lb0/f;

    invoke-virtual {v1}, Lb0/f;->c()V

    iput-boolean v0, v1, Lb0/f;->j:Z

    iget-object v1, p0, Lb0/p;->e:Lb0/g;

    iput-boolean v0, v1, Lb0/f;->j:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VerticalRun "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
