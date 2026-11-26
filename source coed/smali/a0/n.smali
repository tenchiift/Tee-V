###### Class a0.n (a0.n)
.class public final La0/n;
.super La0/o;


# virtual methods
.method public final T(IIII)V
    .registers 10

    iget v0, p0, La0/o;->x0:I

    iget v1, p0, La0/o;->y0:I

    iget v2, p0, La0/o;->t0:I

    iget v3, p0, La0/o;->u0:I

    add-int/2addr v0, v1

    add-int/2addr v2, v3

    iget v1, p0, La0/l;->s0:I

    const/4 v3, 0x0

    if-lez v1, :cond_21

    iget-object v1, p0, La0/l;->r0:[La0/h;

    aget-object v1, v1, v3

    invoke-virtual {v1}, La0/h;->q()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, La0/l;->r0:[La0/h;

    aget-object v1, v1, v3

    invoke-virtual {v1}, La0/h;->k()I

    move-result v1

    add-int/2addr v2, v1

    :cond_21
    iget v1, p0, La0/h;->d0:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, La0/h;->e0:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v4, 0x40000000    # 2.0f

    if-ne p1, v4, :cond_34

    goto :goto_40

    :cond_34
    if-ne p1, v2, :cond_3b

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_40

    :cond_3b
    if-nez p1, :cond_3f

    move p2, v0

    goto :goto_40

    :cond_3f
    const/4 p2, 0x0

    :goto_40
    if-ne p3, v4, :cond_43

    goto :goto_4f

    :cond_43
    if-ne p3, v2, :cond_4a

    invoke-static {v1, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    goto :goto_4f

    :cond_4a
    if-nez p3, :cond_4e

    move p4, v1

    goto :goto_4f

    :cond_4e
    const/4 p4, 0x0

    :goto_4f
    iput p2, p0, La0/o;->A0:I

    iput p4, p0, La0/o;->B0:I

    invoke-virtual {p0, p2}, La0/h;->O(I)V

    invoke-virtual {p0, p4}, La0/h;->L(I)V

    iget p1, p0, La0/l;->s0:I

    if-lez p1, :cond_5e

    const/4 v3, 0x1

    :cond_5e
    iput-boolean v3, p0, La0/o;->z0:Z

    return-void
.end method

.method public final b(Ly/d;Z)V
    .registers 4

    invoke-super {p0, p1, p2}, La0/h;->b(Ly/d;Z)V

    iget p1, p0, La0/l;->s0:I

    if-lez p1, :cond_29

    iget-object p1, p0, La0/l;->r0:[La0/h;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-virtual {p1}, La0/h;->D()V

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p1, La0/h;->g0:F

    iput v0, p1, La0/h;->f0:F

    sget-object v0, La0/e$a;->a:La0/e$a;

    invoke-virtual {p1, v0, p0, v0, p2}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    sget-object v0, La0/e$a;->c:La0/e$a;

    invoke-virtual {p1, v0, p0, v0, p2}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    sget-object v0, La0/e$a;->b:La0/e$a;

    invoke-virtual {p1, v0, p0, v0, p2}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    sget-object v0, La0/e$a;->d:La0/e$a;

    invoke-virtual {p1, v0, p0, v0, p2}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    :cond_29
    return-void
.end method
