###### Class b0.j (b0.j)
.class public final Lb0/j;
.super Lb0/p;


# virtual methods
.method public final a(Lb0/d;)V
    .registers 4

    iget-object p1, p0, Lb0/p;->h:Lb0/f;

    iget-boolean v0, p1, Lb0/f;->c:Z

    if-nez v0, :cond_7

    goto :goto_b

    :cond_7
    iget-boolean v0, p1, Lb0/f;->j:Z

    if-eqz v0, :cond_c

    :goto_b
    return-void

    :cond_c
    iget-object v0, p1, Lb0/f;->l:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/f;

    iget-object v1, p0, Lb0/p;->b:La0/h;

    check-cast v1, La0/k;

    iget v0, v0, Lb0/f;->g:I

    int-to-float v0, v0

    iget v1, v1, La0/k;->r0:F

    mul-float v0, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Lb0/f;->d(I)V

    return-void
.end method

.method public final d()V
    .registers 8

    iget-object v0, p0, Lb0/p;->b:La0/h;

    move-object v1, v0

    check-cast v1, La0/k;

    iget v2, v1, La0/k;->s0:I

    iget v3, v1, La0/k;->t0:I

    iget v1, v1, La0/k;->v0:I

    const/4 v4, -0x1

    iget-object v5, p0, Lb0/p;->h:Lb0/f;

    const/4 v6, 0x1

    if-ne v1, v6, :cond_79

    if-eq v2, v4, :cond_2e

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v2, v5, Lb0/f;->f:I

    goto :goto_66

    :cond_2e
    if-eq v3, v4, :cond_4c

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    neg-int v0, v3

    iput v0, v5, Lb0/f;->f:I

    goto :goto_66

    :cond_4c
    iput-boolean v6, v5, Lb0/f;->b:Z

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_66
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/j;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/j;->m(Lb0/f;)V

    return-void

    :cond_79
    if-eq v2, v4, :cond_96

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v2, v5, Lb0/f;->f:I

    goto :goto_ce

    :cond_96
    if-eq v3, v4, :cond_b4

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    neg-int v0, v3

    iput v0, v5, Lb0/f;->f:I

    goto :goto_ce

    :cond_b4
    iput-boolean v6, v5, Lb0/f;->b:Z

    iget-object v1, v5, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->V:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_ce
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/j;->m(Lb0/f;)V

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {p0, v0}, Lb0/j;->m(Lb0/f;)V

    return-void
.end method

.method public final e()V
    .registers 5

    iget-object v0, p0, Lb0/p;->b:La0/h;

    move-object v1, v0

    check-cast v1, La0/k;

    iget v1, v1, La0/k;->v0:I

    const/4 v2, 0x1

    iget-object v3, p0, Lb0/p;->h:Lb0/f;

    if-ne v1, v2, :cond_11

    iget v1, v3, Lb0/f;->g:I

    iput v1, v0, La0/h;->a0:I

    return-void

    :cond_11
    iget v1, v3, Lb0/f;->g:I

    iput v1, v0, La0/h;->b0:I

    return-void
.end method

.method public final f()V
    .registers 2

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
