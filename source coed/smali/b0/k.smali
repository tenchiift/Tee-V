###### Class b0.k (b0.k)
.class public final Lb0/k;
.super Lb0/p;


# virtual methods
.method public final a(Lb0/d;)V
    .registers 11

    iget-object p1, p0, Lb0/p;->b:La0/h;

    check-cast p1, La0/b;

    iget v0, p1, La0/b;->t0:I

    iget-object v1, p0, Lb0/p;->h:Lb0/f;

    iget-object v2, v1, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, -0x1

    :cond_12
    :goto_12
    if-ge v6, v3, :cond_27

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Lb0/f;

    iget v8, v8, Lb0/f;->g:I

    if-eq v7, v4, :cond_22

    if-ge v8, v7, :cond_23

    :cond_22
    move v7, v8

    :cond_23
    if-ge v5, v8, :cond_12

    move v5, v8

    goto :goto_12

    :cond_27
    if-eqz v0, :cond_34

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2d

    goto :goto_34

    :cond_2d
    iget p1, p1, La0/b;->v0:I

    add-int/2addr v5, p1

    invoke-virtual {v1, v5}, Lb0/f;->d(I)V

    return-void

    :cond_34
    :goto_34
    iget p1, p1, La0/b;->v0:I

    add-int/2addr v7, p1

    invoke-virtual {v1, v7}, Lb0/f;->d(I)V

    return-void
.end method

.method public final d()V
    .registers 9

    iget-object v0, p0, Lb0/p;->b:La0/h;

    instance-of v1, v0, La0/b;

    if-eqz v1, :cond_f5

    iget-object v1, p0, Lb0/p;->h:Lb0/f;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lb0/f;->b:Z

    iget-object v3, v1, Lb0/f;->l:Ljava/util/ArrayList;

    check-cast v0, La0/b;

    iget v4, v0, La0/b;->t0:I

    iget-boolean v5, v0, La0/b;->u0:Z

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v4, :cond_c1

    if-eq v4, v2, :cond_8c

    const/4 v2, 0x2

    if-eq v4, v2, :cond_57

    const/4 v2, 0x3

    if-eq v4, v2, :cond_22

    goto/16 :goto_f5

    :cond_22
    sget-object v2, Lb0/f$a;->g:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    :goto_26
    iget v2, v0, La0/l;->s0:I

    if-ge v7, v2, :cond_44

    iget-object v2, v0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v7

    if-nez v5, :cond_35

    iget v4, v2, La0/h;->i0:I

    if-ne v4, v6, :cond_35

    goto :goto_41

    :cond_35
    iget-object v2, v2, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget-object v4, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_41
    add-int/lit8 v7, v7, 0x1

    goto :goto_26

    :cond_44
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    return-void

    :cond_57
    sget-object v2, Lb0/f$a;->f:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    :goto_5b
    iget v2, v0, La0/l;->s0:I

    if-ge v7, v2, :cond_79

    iget-object v2, v0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v7

    if-nez v5, :cond_6a

    iget v4, v2, La0/h;->i0:I

    if-ne v4, v6, :cond_6a

    goto :goto_76

    :cond_6a
    iget-object v2, v2, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->h:Lb0/f;

    iget-object v4, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_76
    add-int/lit8 v7, v7, 0x1

    goto :goto_5b

    :cond_79
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    return-void

    :cond_8c
    sget-object v2, Lb0/f$a;->e:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    :goto_90
    iget v2, v0, La0/l;->s0:I

    if-ge v7, v2, :cond_ae

    iget-object v2, v0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v7

    if-nez v5, :cond_9f

    iget v4, v2, La0/h;->i0:I

    if-ne v4, v6, :cond_9f

    goto :goto_ab

    :cond_9f
    iget-object v2, v2, La0/h;->d:Lb0/l;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget-object v4, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_ab
    add-int/lit8 v7, v7, 0x1

    goto :goto_90

    :cond_ae
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    return-void

    :cond_c1
    sget-object v2, Lb0/f$a;->d:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    :goto_c5
    iget v2, v0, La0/l;->s0:I

    if-ge v7, v2, :cond_e3

    iget-object v2, v0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v7

    if-nez v5, :cond_d4

    iget v4, v2, La0/h;->i0:I

    if-ne v4, v6, :cond_d4

    goto :goto_e0

    :cond_d4
    iget-object v2, v2, La0/h;->d:Lb0/l;

    iget-object v2, v2, Lb0/p;->h:Lb0/f;

    iget-object v4, v2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_e0
    add-int/lit8 v7, v7, 0x1

    goto :goto_c5

    :cond_e3
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/k;->m(Lb0/f;)V

    :cond_f5
    :goto_f5
    return-void
.end method

.method public final e()V
    .registers 5

    iget-object v0, p0, Lb0/p;->b:La0/h;

    instance-of v1, v0, La0/b;

    if-eqz v1, :cond_1c

    move-object v1, v0

    check-cast v1, La0/b;

    iget v1, v1, La0/b;->t0:I

    iget-object v2, p0, Lb0/p;->h:Lb0/f;

    if-eqz v1, :cond_18

    const/4 v3, 0x1

    if-ne v1, v3, :cond_13

    goto :goto_18

    :cond_13
    iget v1, v2, Lb0/f;->g:I

    iput v1, v0, La0/h;->b0:I

    return-void

    :cond_18
    :goto_18
    iget v1, v2, Lb0/f;->g:I

    iput v1, v0, La0/h;->a0:I

    :cond_1c
    return-void
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lb0/p;->c:Lb0/m;

    iget-object v0, p0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v0}, Lb0/f;->c()V

    return-void
.end method

.method public final k()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final m(Lb0/f;)V
    .registers 4

    iget-object v0, p0, Lb0/p;->h:Lb0/f;

    iget-object v1, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
