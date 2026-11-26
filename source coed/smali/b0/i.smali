###### Class b0.i (b0.i)
.class public final Lb0/i;
.super Ljava/lang/Object;


# direct methods
.method public static a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La0/h;",
            "I",
            "Ljava/util/ArrayList<",
            "Lb0/o;",
            ">;",
            "Lb0/o;",
            ")",
            "Lb0/o;"
        }
    .end annotation

    if-nez p1, :cond_5

    iget v0, p0, La0/h;->p0:I

    goto :goto_7

    :cond_5
    iget v0, p0, La0/h;->q0:I

    :goto_7
    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2f

    if-eqz p3, :cond_11

    iget v3, p3, Lb0/o;->b:I

    if-eq v0, v3, :cond_2f

    :cond_11
    const/4 v3, 0x0

    :goto_12
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_32

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/o;

    iget v5, v4, Lb0/o;->b:I

    if-ne v5, v0, :cond_2c

    if-eqz p3, :cond_2a

    invoke-virtual {p3, p1, v4}, Lb0/o;->c(ILb0/o;)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2a
    move-object p3, v4

    goto :goto_32

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_2f
    if-eq v0, v2, :cond_32

    return-object p3

    :cond_32
    :goto_32
    const/4 v0, 0x1

    if-nez p3, :cond_8f

    instance-of v3, p0, La0/l;

    if-eqz v3, :cond_6f

    move-object v3, p0

    check-cast v3, La0/l;

    const/4 v4, 0x0

    :goto_3d
    iget v5, v3, La0/l;->s0:I

    if-ge v4, v5, :cond_56

    iget-object v5, v3, La0/l;->r0:[La0/h;

    aget-object v5, v5, v4

    if-nez p1, :cond_4c

    iget v6, v5, La0/h;->p0:I

    if-eq v6, v2, :cond_4c

    goto :goto_57

    :cond_4c
    if-ne p1, v0, :cond_53

    iget v6, v5, La0/h;->q0:I

    if-eq v6, v2, :cond_53

    goto :goto_57

    :cond_53
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    :cond_56
    const/4 v6, -0x1

    :goto_57
    if-eq v6, v2, :cond_6f

    const/4 v3, 0x0

    :goto_5a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6f

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/o;

    iget v5, v4, Lb0/o;->b:I

    if-ne v5, v6, :cond_6c

    move-object p3, v4

    goto :goto_6f

    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5a

    :cond_6f
    :goto_6f
    if-nez p3, :cond_8c

    new-instance p3, Lb0/o;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p3, Lb0/o;->a:Ljava/util/ArrayList;

    const/4 v3, 0x0

    iput-object v3, p3, Lb0/o;->d:Ljava/util/ArrayList;

    iput v2, p3, Lb0/o;->e:I

    sget v2, Lb0/o;->f:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lb0/o;->f:I

    iput v2, p3, Lb0/o;->b:I

    iput p1, p3, Lb0/o;->c:I

    :cond_8c
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8f
    iget v2, p3, Lb0/o;->b:I

    iget-object v3, p3, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9a

    return-object p3

    :cond_9a
    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    instance-of v3, p0, La0/k;

    if-eqz v3, :cond_ae

    move-object v3, p0

    check-cast v3, La0/k;

    iget-object v4, v3, La0/k;->u0:La0/e;

    iget v3, v3, La0/k;->v0:I

    if-nez v3, :cond_ab

    const/4 v1, 0x1

    :cond_ab
    invoke-virtual {v4, v1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    :cond_ae
    if-nez p1, :cond_bd

    iput v2, p0, La0/h;->p0:I

    iget-object v0, p0, La0/h;->J:La0/e;

    invoke-virtual {v0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    iget-object v0, p0, La0/h;->L:La0/e;

    invoke-virtual {v0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    goto :goto_ce

    :cond_bd
    iput v2, p0, La0/h;->q0:I

    iget-object v0, p0, La0/h;->K:La0/e;

    invoke-virtual {v0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    iget-object v0, p0, La0/h;->N:La0/e;

    invoke-virtual {v0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    iget-object v0, p0, La0/h;->M:La0/e;

    invoke-virtual {v0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    :goto_ce
    iget-object p0, p0, La0/h;->Q:La0/e;

    invoke-virtual {p0, p1, p3, p2}, La0/e;->c(ILb0/o;Ljava/util/ArrayList;)V

    return-object p3
.end method

.method public static b(La0/h$a;La0/h$a;La0/h$a;La0/h$a;)Z
    .registers 9

    sget-object v0, La0/h$a;->d:La0/h$a;

    sget-object v1, La0/h$a;->b:La0/h$a;

    const/4 v2, 0x1

    const/4 v3, 0x0

    sget-object v4, La0/h$a;->a:La0/h$a;

    if-eq p2, v4, :cond_13

    if-eq p2, v1, :cond_13

    if-ne p2, v0, :cond_11

    if-eq p0, v1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    if-eq p3, v4, :cond_1f

    if-eq p3, v1, :cond_1f

    if-ne p3, v0, :cond_1d

    if-eq p1, v1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    :goto_20
    if-nez p0, :cond_26

    if-eqz p1, :cond_25

    goto :goto_26

    :cond_25
    return v3

    :cond_26
    :goto_26
    return v2
.end method
