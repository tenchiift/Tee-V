###### Class a0.b (a0.b)
.class public final La0/b;
.super La0/l;


# instance fields
.field public t0:I

.field public u0:Z

.field public v0:I

.field public w0:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, La0/l;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, La0/b;->t0:I

    const/4 v1, 0x1

    iput-boolean v1, p0, La0/b;->u0:Z

    iput v0, p0, La0/b;->v0:I

    iput-boolean v0, p0, La0/b;->w0:Z

    return-void
.end method


# virtual methods
.method public final A()Z
    .registers 2

    iget-boolean v0, p0, La0/b;->w0:Z

    return v0
.end method

.method public final B()Z
    .registers 2

    iget-boolean v0, p0, La0/b;->w0:Z

    return v0
.end method

.method public final T()Z
    .registers 13

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_4
    iget v4, p0, La0/l;->s0:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-ge v2, v4, :cond_37

    iget-object v4, p0, La0/l;->r0:[La0/h;

    aget-object v4, v4, v2

    iget-boolean v7, p0, La0/b;->u0:Z

    if-nez v7, :cond_19

    invoke-virtual {v4}, La0/h;->c()Z

    move-result v7

    if-nez v7, :cond_19

    goto :goto_34

    :cond_19
    iget v7, p0, La0/b;->t0:I

    if-eqz v7, :cond_1f

    if-ne v7, v0, :cond_27

    :cond_1f
    invoke-virtual {v4}, La0/h;->A()Z

    move-result v7

    if-nez v7, :cond_27

    :goto_25
    const/4 v3, 0x0

    goto :goto_34

    :cond_27
    iget v7, p0, La0/b;->t0:I

    if-eq v7, v6, :cond_2d

    if-ne v7, v5, :cond_34

    :cond_2d
    invoke-virtual {v4}, La0/h;->B()Z

    move-result v4

    if-nez v4, :cond_34

    goto :goto_25

    :cond_34
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_37
    if-eqz v3, :cond_de

    if-lez v4, :cond_de

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3d
    iget v4, p0, La0/l;->s0:I

    if-ge v1, v4, :cond_ca

    iget-object v4, p0, La0/l;->r0:[La0/h;

    aget-object v4, v4, v1

    iget-boolean v7, p0, La0/b;->u0:Z

    if-nez v7, :cond_51

    invoke-virtual {v4}, La0/h;->c()Z

    move-result v7

    if-nez v7, :cond_51

    goto/16 :goto_c6

    :cond_51
    sget-object v7, La0/e$a;->d:La0/e$a;

    sget-object v8, La0/e$a;->b:La0/e$a;

    sget-object v9, La0/e$a;->c:La0/e$a;

    sget-object v10, La0/e$a;->a:La0/e$a;

    if-nez v3, :cond_89

    iget v3, p0, La0/b;->t0:I

    if-nez v3, :cond_68

    invoke-virtual {v4, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    goto :goto_88

    :cond_68
    if-ne v3, v0, :cond_73

    invoke-virtual {v4, v9}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    goto :goto_88

    :cond_73
    if-ne v3, v6, :cond_7e

    invoke-virtual {v4, v8}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    goto :goto_88

    :cond_7e
    if-ne v3, v5, :cond_88

    invoke-virtual {v4, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    :cond_88
    :goto_88
    const/4 v3, 0x1

    :cond_89
    iget v11, p0, La0/b;->t0:I

    if-nez v11, :cond_9a

    invoke-virtual {v4, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_c6

    :cond_9a
    if-ne v11, v0, :cond_a9

    invoke-virtual {v4, v9}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_c6

    :cond_a9
    if-ne v11, v6, :cond_b8

    invoke-virtual {v4, v8}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_c6

    :cond_b8
    if-ne v11, v5, :cond_c6

    invoke-virtual {v4, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_c6
    :goto_c6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3d

    :cond_ca
    iget v1, p0, La0/b;->v0:I

    add-int/2addr v2, v1

    iget v1, p0, La0/b;->t0:I

    if-eqz v1, :cond_d8

    if-ne v1, v0, :cond_d4

    goto :goto_d8

    :cond_d4
    invoke-virtual {p0, v2, v2}, La0/h;->K(II)V

    goto :goto_db

    :cond_d8
    :goto_d8
    invoke-virtual {p0, v2, v2}, La0/h;->J(II)V

    :goto_db
    iput-boolean v0, p0, La0/b;->w0:Z

    return v0

    :cond_de
    return v1
.end method

.method public final U()I
    .registers 4

    iget v0, p0, La0/b;->t0:I

    if-eqz v0, :cond_10

    const/4 v1, 0x1

    if-eq v0, v1, :cond_10

    const/4 v2, 0x2

    if-eq v0, v2, :cond_f

    const/4 v2, 0x3

    if-eq v0, v2, :cond_f

    const/4 v0, -0x1

    return v0

    :cond_f
    return v1

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Ly/d;Z)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, La0/h;->R:[La0/e;

    const/4 v3, 0x0

    iget-object v4, v0, La0/h;->J:La0/e;

    aput-object v4, v2, v3

    const/4 v5, 0x2

    iget-object v6, v0, La0/h;->K:La0/e;

    aput-object v6, v2, v5

    const/4 v7, 0x1

    iget-object v8, v0, La0/h;->L:La0/e;

    aput-object v8, v2, v7

    const/4 v9, 0x3

    iget-object v10, v0, La0/h;->M:La0/e;

    aput-object v10, v2, v9

    const/4 v11, 0x0

    :goto_1b
    array-length v12, v2

    if-ge v11, v12, :cond_29

    aget-object v12, v2, v11

    invoke-virtual {v1, v12}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v13

    iput-object v13, v12, La0/e;->i:Ly/f;

    add-int/lit8 v11, v11, 0x1

    goto :goto_1b

    :cond_29
    iget v11, v0, La0/b;->t0:I

    if-ltz v11, :cond_1ea

    const/4 v12, 0x4

    if-ge v11, v12, :cond_1ea

    aget-object v2, v2, v11

    iget-boolean v11, v0, La0/b;->w0:Z

    if-nez v11, :cond_39

    invoke-virtual {v0}, La0/b;->T()Z

    :cond_39
    iget-boolean v11, v0, La0/b;->w0:Z

    if-eqz v11, :cond_68

    iput-boolean v3, v0, La0/b;->w0:Z

    iget v2, v0, La0/b;->t0:I

    if-eqz v2, :cond_59

    if-ne v2, v7, :cond_46

    goto :goto_59

    :cond_46
    if-eq v2, v5, :cond_4a

    if-ne v2, v9, :cond_1ea

    :cond_4a
    iget-object v2, v6, La0/e;->i:Ly/f;

    iget v3, v0, La0/h;->b0:I

    invoke-virtual {v1, v2, v3}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v10, La0/e;->i:Ly/f;

    iget v3, v0, La0/h;->b0:I

    invoke-virtual {v1, v2, v3}, Ly/d;->d(Ly/f;I)V

    return-void

    :cond_59
    :goto_59
    iget-object v2, v4, La0/e;->i:Ly/f;

    iget v3, v0, La0/h;->a0:I

    invoke-virtual {v1, v2, v3}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v8, La0/e;->i:Ly/f;

    iget v3, v0, La0/h;->a0:I

    invoke-virtual {v1, v2, v3}, Ly/d;->d(Ly/f;I)V

    return-void

    :cond_68
    const/4 v11, 0x0

    :goto_69
    iget v13, v0, La0/l;->s0:I

    if-ge v11, v13, :cond_b3

    iget-object v13, v0, La0/l;->r0:[La0/h;

    aget-object v13, v13, v11

    iget-boolean v14, v0, La0/b;->u0:Z

    if-nez v14, :cond_7c

    invoke-virtual {v13}, La0/h;->c()Z

    move-result v14

    if-nez v14, :cond_7c

    goto :goto_af

    :cond_7c
    iget v14, v0, La0/b;->t0:I

    sget-object v15, La0/h$a;->c:La0/h$a;

    if-eqz v14, :cond_84

    if-ne v14, v7, :cond_98

    :cond_84
    iget-object v12, v13, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v3

    if-ne v12, v15, :cond_98

    iget-object v12, v13, La0/h;->J:La0/e;

    iget-object v12, v12, La0/e;->f:La0/e;

    if-eqz v12, :cond_98

    iget-object v12, v13, La0/h;->L:La0/e;

    iget-object v12, v12, La0/e;->f:La0/e;

    if-eqz v12, :cond_98

    :goto_96
    const/4 v11, 0x1

    goto :goto_b4

    :cond_98
    if-eq v14, v5, :cond_9c

    if-ne v14, v9, :cond_af

    :cond_9c
    iget-object v12, v13, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v7

    if-ne v12, v15, :cond_af

    iget-object v12, v13, La0/h;->K:La0/e;

    iget-object v12, v12, La0/e;->f:La0/e;

    if-eqz v12, :cond_af

    iget-object v12, v13, La0/h;->M:La0/e;

    iget-object v12, v12, La0/e;->f:La0/e;

    if-eqz v12, :cond_af

    goto :goto_96

    :cond_af
    :goto_af
    add-int/lit8 v11, v11, 0x1

    const/4 v12, 0x4

    goto :goto_69

    :cond_b3
    const/4 v11, 0x0

    :goto_b4
    invoke-virtual {v4}, La0/e;->g()Z

    move-result v12

    if-nez v12, :cond_c3

    invoke-virtual {v8}, La0/e;->g()Z

    move-result v12

    if-eqz v12, :cond_c1

    goto :goto_c3

    :cond_c1
    const/4 v12, 0x0

    goto :goto_c4

    :cond_c3
    :goto_c3
    const/4 v12, 0x1

    :goto_c4
    invoke-virtual {v6}, La0/e;->g()Z

    move-result v13

    if-nez v13, :cond_d3

    invoke-virtual {v10}, La0/e;->g()Z

    move-result v13

    if-eqz v13, :cond_d1

    goto :goto_d3

    :cond_d1
    const/4 v13, 0x0

    goto :goto_d4

    :cond_d3
    :goto_d3
    const/4 v13, 0x1

    :goto_d4
    if-nez v11, :cond_ea

    iget v11, v0, La0/b;->t0:I

    if-nez v11, :cond_dc

    if-nez v12, :cond_e8

    :cond_dc
    if-ne v11, v5, :cond_e0

    if-nez v13, :cond_e8

    :cond_e0
    if-ne v11, v7, :cond_e4

    if-nez v12, :cond_e8

    :cond_e4
    if-ne v11, v9, :cond_ea

    if-eqz v13, :cond_ea

    :cond_e8
    const/4 v11, 0x1

    goto :goto_eb

    :cond_ea
    const/4 v11, 0x0

    :goto_eb
    if-nez v11, :cond_ef

    const/4 v11, 0x4

    goto :goto_f0

    :cond_ef
    const/4 v11, 0x5

    :goto_f0
    const/4 v12, 0x0

    :goto_f1
    iget v13, v0, La0/l;->s0:I

    if-ge v12, v13, :cond_160

    iget-object v13, v0, La0/l;->r0:[La0/h;

    aget-object v13, v13, v12

    iget-boolean v14, v0, La0/b;->u0:Z

    if-nez v14, :cond_104

    invoke-virtual {v13}, La0/h;->c()Z

    move-result v14

    if-nez v14, :cond_104

    goto :goto_15a

    :cond_104
    iget-object v14, v13, La0/h;->R:[La0/e;

    iget v15, v0, La0/b;->t0:I

    aget-object v14, v14, v15

    invoke-virtual {v1, v14}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v14

    iget-object v13, v13, La0/h;->R:[La0/e;

    iget v15, v0, La0/b;->t0:I

    aget-object v13, v13, v15

    iput-object v14, v13, La0/e;->i:Ly/f;

    iget-object v9, v13, La0/e;->f:La0/e;

    if-eqz v9, :cond_121

    iget-object v9, v9, La0/e;->d:La0/h;

    if-ne v9, v0, :cond_121

    iget v9, v13, La0/e;->g:I

    goto :goto_122

    :cond_121
    const/4 v9, 0x0

    :goto_122
    if-eqz v15, :cond_13d

    if-ne v15, v5, :cond_127

    goto :goto_13d

    :cond_127
    iget-object v13, v2, La0/e;->i:Ly/f;

    iget v15, v0, La0/b;->v0:I

    add-int/2addr v15, v9

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v5

    invoke-virtual {v1}, Ly/d;->m()Ly/f;

    move-result-object v7

    iput v3, v7, Ly/f;->d:I

    invoke-virtual {v5, v13, v14, v7, v15}, Ly/b;->c(Ly/f;Ly/f;Ly/f;I)V

    invoke-virtual {v1, v5}, Ly/d;->c(Ly/b;)V

    goto :goto_152

    :cond_13d
    :goto_13d
    iget-object v5, v2, La0/e;->i:Ly/f;

    iget v7, v0, La0/b;->v0:I

    sub-int/2addr v7, v9

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v13

    invoke-virtual {v1}, Ly/d;->m()Ly/f;

    move-result-object v15

    iput v3, v15, Ly/f;->d:I

    invoke-virtual {v13, v5, v14, v15, v7}, Ly/b;->d(Ly/f;Ly/f;Ly/f;I)V

    invoke-virtual {v1, v13}, Ly/d;->c(Ly/b;)V

    :goto_152
    iget-object v5, v2, La0/e;->i:Ly/f;

    iget v7, v0, La0/b;->v0:I

    add-int/2addr v7, v9

    invoke-virtual {v1, v5, v14, v7, v11}, Ly/d;->e(Ly/f;Ly/f;II)V

    :goto_15a
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x2

    const/4 v7, 0x1

    const/4 v9, 0x3

    goto :goto_f1

    :cond_160
    iget v2, v0, La0/b;->t0:I

    const/16 v5, 0x8

    if-nez v2, :cond_185

    iget-object v2, v8, La0/e;->i:Ly/f;

    iget-object v6, v4, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v6, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v5, v0, La0/h;->V:La0/h;

    iget-object v5, v5, La0/h;->L:La0/e;

    iget-object v5, v5, La0/e;->i:Ly/f;

    const/4 v6, 0x4

    invoke-virtual {v1, v2, v5, v3, v6}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->J:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v3}, Ly/d;->e(Ly/f;Ly/f;II)V

    return-void

    :cond_185
    const/4 v7, 0x1

    if-ne v2, v7, :cond_1a7

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v6, v8, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v6, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v5, v0, La0/h;->V:La0/h;

    iget-object v5, v5, La0/h;->J:La0/e;

    iget-object v5, v5, La0/e;->i:Ly/f;

    const/4 v6, 0x4

    invoke-virtual {v1, v2, v5, v3, v6}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v4, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->L:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v3}, Ly/d;->e(Ly/f;Ly/f;II)V

    return-void

    :cond_1a7
    const/4 v4, 0x2

    if-ne v2, v4, :cond_1c9

    iget-object v2, v10, La0/e;->i:Ly/f;

    iget-object v4, v6, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v6, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->M:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    const/4 v5, 0x4

    invoke-virtual {v1, v2, v4, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v6, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->K:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v3}, Ly/d;->e(Ly/f;Ly/f;II)V

    return-void

    :cond_1c9
    const/4 v4, 0x3

    if-ne v2, v4, :cond_1ea

    iget-object v2, v6, La0/e;->i:Ly/f;

    iget-object v4, v10, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v6, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->K:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    const/4 v5, 0x4

    invoke-virtual {v1, v2, v4, v3, v5}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v2, v6, La0/e;->i:Ly/f;

    iget-object v4, v0, La0/h;->V:La0/h;

    iget-object v4, v4, La0/h;->M:La0/e;

    iget-object v4, v4, La0/e;->i:Ly/f;

    invoke-virtual {v1, v2, v4, v3, v3}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_1ea
    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Barrier] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, La0/h;->j0:Ljava/lang/String;

    const-string v2, " {"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_10
    iget v2, p0, La0/l;->s0:I

    if-ge v1, v2, :cond_30

    iget-object v2, p0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v1

    if-lez v1, :cond_20

    const-string v3, ", "

    invoke-static {v0, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_20
    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v2, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_30
    const-string v1, "}"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
