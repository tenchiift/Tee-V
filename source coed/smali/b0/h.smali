###### Class b0.h (b0.h)
.class public final Lb0/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lb0/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lb0/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lb0/h;->a:Lb0/b$a;

    return-void
.end method

.method public static a(La0/h;)Z
    .registers 10

    iget-object v0, p0, La0/h;->U:[La0/h$a;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const/4 v3, 0x1

    aget-object v0, v0, v3

    iget-object v4, p0, La0/h;->V:La0/h;

    if-eqz v4, :cond_f

    check-cast v4, La0/i;

    goto :goto_10

    :cond_f
    const/4 v4, 0x0

    :goto_10
    sget-object v5, La0/h$a;->a:La0/h$a;

    if-eqz v4, :cond_18

    iget-object v6, v4, La0/h;->U:[La0/h$a;

    aget-object v6, v6, v1

    :cond_18
    if-eqz v4, :cond_1e

    iget-object v4, v4, La0/h;->U:[La0/h$a;

    aget-object v4, v4, v3

    :cond_1e
    sget-object v4, La0/h$a;->c:La0/h$a;

    sget-object v6, La0/h$a;->b:La0/h$a;

    const/4 v7, 0x0

    if-eq v2, v5, :cond_52

    invoke-virtual {p0}, La0/h;->A()Z

    move-result v8

    if-nez v8, :cond_52

    if-eq v2, v6, :cond_52

    if-ne v2, v4, :cond_3f

    iget v8, p0, La0/h;->r:I

    if-nez v8, :cond_3f

    iget v8, p0, La0/h;->Y:F

    cmpl-float v8, v8, v7

    if-nez v8, :cond_3f

    invoke-virtual {p0, v1}, La0/h;->t(I)Z

    move-result v8

    if-nez v8, :cond_52

    :cond_3f
    if-ne v2, v4, :cond_50

    iget v2, p0, La0/h;->r:I

    if-ne v2, v3, :cond_50

    invoke-virtual {p0}, La0/h;->q()I

    move-result v2

    invoke-virtual {p0, v1, v2}, La0/h;->u(II)Z

    move-result v2

    if-eqz v2, :cond_50

    goto :goto_52

    :cond_50
    const/4 v2, 0x0

    goto :goto_53

    :cond_52
    :goto_52
    const/4 v2, 0x1

    :goto_53
    if-eq v0, v5, :cond_82

    invoke-virtual {p0}, La0/h;->B()Z

    move-result v5

    if-nez v5, :cond_82

    if-eq v0, v6, :cond_82

    if-ne v0, v4, :cond_6f

    iget v5, p0, La0/h;->s:I

    if-nez v5, :cond_6f

    iget v5, p0, La0/h;->Y:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_6f

    invoke-virtual {p0, v3}, La0/h;->t(I)Z

    move-result v5

    if-nez v5, :cond_82

    :cond_6f
    if-ne v0, v4, :cond_80

    iget v0, p0, La0/h;->s:I

    if-ne v0, v3, :cond_80

    invoke-virtual {p0}, La0/h;->k()I

    move-result v0

    invoke-virtual {p0, v3, v0}, La0/h;->u(II)Z

    move-result v0

    if-eqz v0, :cond_80

    goto :goto_82

    :cond_80
    const/4 v0, 0x0

    goto :goto_83

    :cond_82
    :goto_82
    const/4 v0, 0x1

    :goto_83
    iget p0, p0, La0/h;->Y:F

    cmpl-float p0, p0, v7

    if-lez p0, :cond_8e

    if-nez v2, :cond_92

    if-eqz v0, :cond_8e

    goto :goto_92

    :cond_8e
    if-eqz v2, :cond_93

    if-eqz v0, :cond_93

    :cond_92
    :goto_92
    return v3

    :cond_93
    return v1
.end method

.method public static b(ILa0/h;Lb0/b$b;Z)V
    .registers 23

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    iget-boolean v3, v0, La0/h;->m:Z

    if-eqz v3, :cond_c

    goto/16 :goto_119

    :cond_c
    instance-of v3, v0, La0/i;

    if-nez v3, :cond_24

    invoke-virtual {v0}, La0/h;->z()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-static {v0}, Lb0/h;->a(La0/h;)Z

    move-result v3

    if-eqz v3, :cond_24

    new-instance v3, Lb0/b$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v1, v3}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_24
    sget-object v3, La0/e$a;->a:La0/e$a;

    invoke-virtual {v0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    sget-object v4, La0/e$a;->c:La0/e$a;

    invoke-virtual {v0, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v3}, La0/e;->d()I

    move-result v5

    invoke-virtual {v4}, La0/e;->d()I

    move-result v6

    iget-object v7, v3, La0/e;->a:Ljava/util/HashSet;

    sget-object v10, La0/h$a;->c:La0/h$a;

    if-eqz v7, :cond_10f

    iget-boolean v3, v3, La0/e;->c:Z

    if-eqz v3, :cond_10f

    invoke-virtual {v7}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_46
    :goto_46
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/e;

    iget-object v13, v7, La0/e;->d:La0/h;

    add-int/lit8 v14, p0, 0x1

    invoke-static {v13}, Lb0/h;->a(La0/h;)Z

    move-result v15

    const/16 v16, 0x0

    iget-object v8, v13, La0/h;->J:La0/e;

    const/16 v17, 0x0

    iget-object v11, v13, La0/h;->L:La0/e;

    invoke-virtual {v13}, La0/h;->z()Z

    move-result v18

    if-eqz v18, :cond_75

    if-eqz v15, :cond_75

    const/16 v18, 0x1

    new-instance v12, Lb0/b$a;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    invoke-static {v13, v1, v12}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    goto :goto_77

    :cond_75
    const/16 v18, 0x1

    :goto_77
    if-ne v7, v8, :cond_81

    iget-object v12, v11, La0/e;->f:La0/e;

    if-eqz v12, :cond_81

    iget-boolean v12, v12, La0/e;->c:Z

    if-nez v12, :cond_8b

    :cond_81
    if-ne v7, v11, :cond_8d

    iget-object v12, v8, La0/e;->f:La0/e;

    if-eqz v12, :cond_8d

    iget-boolean v12, v12, La0/e;->c:Z

    if-eqz v12, :cond_8d

    :cond_8b
    const/4 v12, 0x1

    goto :goto_8e

    :cond_8d
    const/4 v12, 0x0

    :goto_8e
    iget-object v9, v13, La0/h;->U:[La0/h$a;

    aget-object v9, v9, v17

    if-ne v9, v10, :cond_c8

    if-eqz v15, :cond_97

    goto :goto_c8

    :cond_97
    if-ne v9, v10, :cond_46

    iget v7, v13, La0/h;->v:I

    if-ltz v7, :cond_46

    iget v7, v13, La0/h;->u:I

    if-ltz v7, :cond_46

    iget v7, v13, La0/h;->i0:I

    const/16 v8, 0x8

    if-eq v7, v8, :cond_b1

    iget v7, v13, La0/h;->r:I

    if-nez v7, :cond_46

    iget v7, v13, La0/h;->Y:F

    cmpl-float v7, v7, v16

    if-nez v7, :cond_46

    :cond_b1
    invoke-virtual {v13}, La0/h;->x()Z

    move-result v7

    if-nez v7, :cond_46

    iget-boolean v7, v13, La0/h;->G:Z

    if-nez v7, :cond_46

    if-eqz v12, :cond_46

    invoke-virtual {v13}, La0/h;->x()Z

    move-result v7

    if-nez v7, :cond_46

    invoke-static {v14, v0, v1, v13, v2}, Lb0/h;->d(ILa0/h;Lb0/b$b;La0/h;Z)V

    goto/16 :goto_46

    :cond_c8
    :goto_c8
    invoke-virtual {v13}, La0/h;->z()Z

    move-result v9

    if-eqz v9, :cond_d0

    goto/16 :goto_46

    :cond_d0
    if-ne v7, v8, :cond_e8

    iget-object v9, v11, La0/e;->f:La0/e;

    if-nez v9, :cond_e8

    invoke-virtual {v8}, La0/e;->e()I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v13}, La0/h;->q()I

    move-result v8

    add-int/2addr v8, v7

    invoke-virtual {v13, v7, v8}, La0/h;->J(II)V

    invoke-static {v14, v13, v1, v2}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_46

    :cond_e8
    if-ne v7, v11, :cond_102

    iget-object v7, v8, La0/e;->f:La0/e;

    if-nez v7, :cond_102

    invoke-virtual {v11}, La0/e;->e()I

    move-result v7

    sub-int v7, v5, v7

    invoke-virtual {v13}, La0/h;->q()I

    move-result v8

    sub-int v8, v7, v8

    invoke-virtual {v13, v8, v7}, La0/h;->J(II)V

    invoke-static {v14, v13, v1, v2}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_46

    :cond_102
    if-eqz v12, :cond_46

    invoke-virtual {v13}, La0/h;->x()Z

    move-result v7

    if-nez v7, :cond_46

    invoke-static {v14, v13, v1, v2}, Lb0/h;->c(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_46

    :cond_10f
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    instance-of v3, v0, La0/k;

    if-eqz v3, :cond_11a

    :goto_119
    return-void

    :cond_11a
    iget-object v3, v4, La0/e;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_1ea

    iget-boolean v4, v4, La0/e;->c:Z

    if-eqz v4, :cond_1ea

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_126
    :goto_126
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1ea

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iget-object v5, v4, La0/e;->d:La0/h;

    add-int/lit8 v12, p0, 0x1

    invoke-static {v5}, Lb0/h;->a(La0/h;)Z

    move-result v7

    iget-object v8, v5, La0/h;->J:La0/e;

    iget-object v9, v5, La0/h;->L:La0/e;

    invoke-virtual {v5}, La0/h;->z()Z

    move-result v11

    if-eqz v11, :cond_14e

    if-eqz v7, :cond_14e

    new-instance v11, Lb0/b$a;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    invoke-static {v5, v1, v11}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_14e
    if-ne v4, v8, :cond_158

    iget-object v11, v9, La0/e;->f:La0/e;

    if-eqz v11, :cond_158

    iget-boolean v11, v11, La0/e;->c:Z

    if-nez v11, :cond_162

    :cond_158
    if-ne v4, v9, :cond_164

    iget-object v11, v8, La0/e;->f:La0/e;

    if-eqz v11, :cond_164

    iget-boolean v11, v11, La0/e;->c:Z

    if-eqz v11, :cond_164

    :cond_162
    const/4 v11, 0x1

    goto :goto_165

    :cond_164
    const/4 v11, 0x0

    :goto_165
    iget-object v13, v5, La0/h;->U:[La0/h$a;

    aget-object v13, v13, v17

    if-ne v13, v10, :cond_16d

    if-eqz v7, :cond_170

    :cond_16d
    const/16 v7, 0x8

    goto :goto_1a3

    :cond_170
    if-ne v13, v10, :cond_1a0

    iget v4, v5, La0/h;->v:I

    if-ltz v4, :cond_1a0

    iget v4, v5, La0/h;->u:I

    if-ltz v4, :cond_1a0

    iget v4, v5, La0/h;->i0:I

    const/16 v7, 0x8

    if-eq v4, v7, :cond_18a

    iget v4, v5, La0/h;->r:I

    if-nez v4, :cond_126

    iget v4, v5, La0/h;->Y:F

    cmpl-float v4, v4, v16

    if-nez v4, :cond_126

    :cond_18a
    invoke-virtual {v5}, La0/h;->x()Z

    move-result v4

    if-nez v4, :cond_126

    iget-boolean v4, v5, La0/h;->G:Z

    if-nez v4, :cond_126

    if-eqz v11, :cond_126

    invoke-virtual {v5}, La0/h;->x()Z

    move-result v4

    if-nez v4, :cond_126

    invoke-static {v12, v0, v1, v5, v2}, Lb0/h;->d(ILa0/h;Lb0/b$b;La0/h;Z)V

    goto :goto_126

    :cond_1a0
    const/16 v7, 0x8

    goto :goto_126

    :goto_1a3
    invoke-virtual {v5}, La0/h;->z()Z

    move-result v13

    if-eqz v13, :cond_1ab

    goto/16 :goto_126

    :cond_1ab
    if-ne v4, v8, :cond_1c3

    iget-object v13, v9, La0/e;->f:La0/e;

    if-nez v13, :cond_1c3

    invoke-virtual {v8}, La0/e;->e()I

    move-result v4

    add-int/2addr v4, v6

    invoke-virtual {v5}, La0/h;->q()I

    move-result v8

    add-int/2addr v8, v4

    invoke-virtual {v5, v4, v8}, La0/h;->J(II)V

    invoke-static {v12, v5, v1, v2}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_126

    :cond_1c3
    if-ne v4, v9, :cond_1dd

    iget-object v4, v8, La0/e;->f:La0/e;

    if-nez v4, :cond_1dd

    invoke-virtual {v9}, La0/e;->e()I

    move-result v4

    sub-int v4, v6, v4

    invoke-virtual {v5}, La0/h;->q()I

    move-result v8

    sub-int v8, v4, v8

    invoke-virtual {v5, v8, v4}, La0/h;->J(II)V

    invoke-static {v12, v5, v1, v2}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_126

    :cond_1dd
    if-eqz v11, :cond_126

    invoke-virtual {v5}, La0/h;->x()Z

    move-result v4

    if-nez v4, :cond_126

    invoke-static {v12, v5, v1, v2}, Lb0/h;->c(ILa0/h;Lb0/b$b;Z)V

    goto/16 :goto_126

    :cond_1ea
    const/4 v1, 0x1

    iput-boolean v1, v0, La0/h;->m:Z

    return-void
.end method

.method public static c(ILa0/h;Lb0/b$b;Z)V
    .registers 10

    iget v0, p1, La0/h;->f0:F

    iget-object v1, p1, La0/h;->J:La0/e;

    iget-object v2, v1, La0/e;->f:La0/e;

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    iget-object v3, p1, La0/h;->L:La0/e;

    iget-object v4, v3, La0/e;->f:La0/e;

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    sub-int v3, v4, v3

    const/high16 v5, 0x3f000000    # 0.5f

    if-ne v2, v4, :cond_24

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_26

    :cond_24
    move v2, v1

    move v4, v3

    :goto_26
    invoke-virtual {p1}, La0/h;->q()I

    move-result v1

    sub-int v3, v4, v2

    sub-int/2addr v3, v1

    if-le v2, v4, :cond_32

    sub-int v3, v2, v4

    sub-int/2addr v3, v1

    :cond_32
    if-lez v3, :cond_3a

    int-to-float v3, v3

    mul-float v0, v0, v3

    add-float/2addr v0, v5

    :goto_38
    float-to-int v0, v0

    goto :goto_3e

    :cond_3a
    int-to-float v3, v3

    mul-float v0, v0, v3

    goto :goto_38

    :goto_3e
    add-int/2addr v0, v2

    add-int v3, v0, v1

    if-le v2, v4, :cond_45

    sub-int v3, v0, v1

    :cond_45
    invoke-virtual {p1, v0, v3}, La0/h;->J(II)V

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p1, p2, p3}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    return-void
.end method

.method public static d(ILa0/h;Lb0/b$b;La0/h;Z)V
    .registers 12

    iget v0, p3, La0/h;->f0:F

    iget-object v1, p3, La0/h;->J:La0/e;

    iget-object v2, v1, La0/e;->f:La0/e;

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    add-int/2addr v1, v2

    iget-object v2, p3, La0/h;->L:La0/e;

    iget-object v3, v2, La0/e;->f:La0/e;

    invoke-virtual {v3}, La0/e;->d()I

    move-result v3

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    sub-int/2addr v3, v2

    if-lt v3, v1, :cond_6a

    invoke-virtual {p3}, La0/h;->q()I

    move-result v2

    iget v4, p3, La0/h;->i0:I

    const/16 v5, 0x8

    const/high16 v6, 0x3f000000    # 0.5f

    if-eq v4, v5, :cond_59

    iget v4, p3, La0/h;->r:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_47

    instance-of v2, p1, La0/i;

    if-eqz v2, :cond_38

    invoke-virtual {p1}, La0/h;->q()I

    move-result p1

    goto :goto_3e

    :cond_38
    iget-object p1, p1, La0/h;->V:La0/h;

    invoke-virtual {p1}, La0/h;->q()I

    move-result p1

    :goto_3e
    iget v2, p3, La0/h;->f0:F

    mul-float v2, v2, v6

    int-to-float p1, p1

    mul-float v2, v2, p1

    float-to-int v2, v2

    goto :goto_4b

    :cond_47
    if-nez v4, :cond_4b

    sub-int v2, v3, v1

    :cond_4b
    :goto_4b
    iget p1, p3, La0/h;->u:I

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget p1, p3, La0/h;->v:I

    if-lez p1, :cond_59

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_59
    sub-int/2addr v3, v1

    sub-int/2addr v3, v2

    int-to-float p1, v3

    mul-float v0, v0, p1

    add-float/2addr v0, v6

    float-to-int p1, v0

    add-int/2addr v1, p1

    add-int/2addr v2, v1

    invoke-virtual {p3, v1, v2}, La0/h;->J(II)V

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p3, p2, p4}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    :cond_6a
    return-void
.end method

.method public static e(ILa0/h;Lb0/b$b;)V
    .registers 9

    iget v0, p1, La0/h;->g0:F

    iget-object v1, p1, La0/h;->K:La0/e;

    iget-object v2, v1, La0/e;->f:La0/e;

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    iget-object v3, p1, La0/h;->M:La0/e;

    iget-object v4, v3, La0/e;->f:La0/e;

    invoke-virtual {v4}, La0/e;->d()I

    move-result v4

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    sub-int v3, v4, v3

    const/high16 v5, 0x3f000000    # 0.5f

    if-ne v2, v4, :cond_24

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_26

    :cond_24
    move v2, v1

    move v4, v3

    :goto_26
    invoke-virtual {p1}, La0/h;->k()I

    move-result v1

    sub-int v3, v4, v2

    sub-int/2addr v3, v1

    if-le v2, v4, :cond_32

    sub-int v3, v2, v4

    sub-int/2addr v3, v1

    :cond_32
    if-lez v3, :cond_3a

    int-to-float v3, v3

    mul-float v0, v0, v3

    add-float/2addr v0, v5

    :goto_38
    float-to-int v0, v0

    goto :goto_3e

    :cond_3a
    int-to-float v3, v3

    mul-float v0, v0, v3

    goto :goto_38

    :goto_3e
    add-int v3, v2, v0

    add-int v5, v3, v1

    if-le v2, v4, :cond_48

    sub-int v3, v2, v0

    sub-int v5, v3, v1

    :cond_48
    invoke-virtual {p1, v3, v5}, La0/h;->K(II)V

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p1, p2}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    return-void
.end method

.method public static f(ILa0/h;Lb0/b$b;La0/h;)V
    .registers 11

    iget v0, p3, La0/h;->g0:F

    iget-object v1, p3, La0/h;->K:La0/e;

    iget-object v2, v1, La0/e;->f:La0/e;

    invoke-virtual {v2}, La0/e;->d()I

    move-result v2

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    add-int/2addr v1, v2

    iget-object v2, p3, La0/h;->M:La0/e;

    iget-object v3, v2, La0/e;->f:La0/e;

    invoke-virtual {v3}, La0/e;->d()I

    move-result v3

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    sub-int/2addr v3, v2

    if-lt v3, v1, :cond_68

    invoke-virtual {p3}, La0/h;->k()I

    move-result v2

    iget v4, p3, La0/h;->i0:I

    const/16 v5, 0x8

    const/high16 v6, 0x3f000000    # 0.5f

    if-eq v4, v5, :cond_57

    iget v4, p3, La0/h;->s:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_45

    instance-of v2, p1, La0/i;

    if-eqz v2, :cond_38

    invoke-virtual {p1}, La0/h;->k()I

    move-result p1

    goto :goto_3e

    :cond_38
    iget-object p1, p1, La0/h;->V:La0/h;

    invoke-virtual {p1}, La0/h;->k()I

    move-result p1

    :goto_3e
    mul-float v2, v0, v6

    int-to-float p1, p1

    mul-float v2, v2, p1

    float-to-int v2, v2

    goto :goto_49

    :cond_45
    if-nez v4, :cond_49

    sub-int v2, v3, v1

    :cond_49
    :goto_49
    iget p1, p3, La0/h;->x:I

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget p1, p3, La0/h;->y:I

    if-lez p1, :cond_57

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_57
    sub-int/2addr v3, v1

    sub-int/2addr v3, v2

    int-to-float p1, v3

    mul-float v0, v0, p1

    add-float/2addr v0, v6

    float-to-int p1, v0

    add-int/2addr v1, p1

    add-int/2addr v2, v1

    invoke-virtual {p3, v1, v2}, La0/h;->K(II)V

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p3, p2}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    :cond_68
    return-void
.end method

.method public static g(ILa0/h;Lb0/b$b;)V
    .registers 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    iget-boolean v2, v0, La0/h;->n:Z

    if-eqz v2, :cond_a

    goto/16 :goto_110

    :cond_a
    instance-of v2, v0, La0/i;

    if-nez v2, :cond_22

    invoke-virtual {v0}, La0/h;->z()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-static {v0}, Lb0/h;->a(La0/h;)Z

    move-result v2

    if-eqz v2, :cond_22

    new-instance v2, Lb0/b$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v1, v2}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_22
    sget-object v2, La0/e$a;->b:La0/e$a;

    invoke-virtual {v0, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    sget-object v3, La0/e$a;->d:La0/e$a;

    invoke-virtual {v0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    invoke-virtual {v2}, La0/e;->d()I

    move-result v4

    invoke-virtual {v3}, La0/e;->d()I

    move-result v5

    iget-object v6, v2, La0/e;->a:Ljava/util/HashSet;

    const/16 v8, 0x8

    sget-object v9, La0/h$a;->c:La0/h$a;

    if-eqz v6, :cond_108

    iget-boolean v2, v2, La0/e;->c:Z

    if-eqz v2, :cond_108

    invoke-virtual {v6}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_46
    :goto_46
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_108

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/e;

    iget-object v12, v6, La0/e;->d:La0/h;

    add-int/lit8 v13, p0, 0x1

    invoke-static {v12}, Lb0/h;->a(La0/h;)Z

    move-result v14

    iget-object v15, v12, La0/h;->K:La0/e;

    const/16 v16, 0x0

    iget-object v7, v12, La0/h;->M:La0/e;

    invoke-virtual {v12}, La0/h;->z()Z

    move-result v17

    if-eqz v17, :cond_70

    if-eqz v14, :cond_70

    new-instance v10, Lb0/b$a;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-static {v12, v1, v10}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_70
    if-ne v6, v15, :cond_7a

    iget-object v10, v7, La0/e;->f:La0/e;

    if-eqz v10, :cond_7a

    iget-boolean v10, v10, La0/e;->c:Z

    if-nez v10, :cond_84

    :cond_7a
    if-ne v6, v7, :cond_88

    iget-object v10, v15, La0/e;->f:La0/e;

    if-eqz v10, :cond_88

    iget-boolean v10, v10, La0/e;->c:Z

    if-eqz v10, :cond_88

    :cond_84
    const/4 v10, 0x1

    :goto_85
    const/16 v18, 0x1

    goto :goto_8a

    :cond_88
    const/4 v10, 0x0

    goto :goto_85

    :goto_8a
    iget-object v11, v12, La0/h;->U:[La0/h$a;

    aget-object v11, v11, v18

    if-ne v11, v9, :cond_c1

    if-eqz v14, :cond_93

    goto :goto_c1

    :cond_93
    if-ne v11, v9, :cond_46

    iget v6, v12, La0/h;->y:I

    if-ltz v6, :cond_46

    iget v6, v12, La0/h;->x:I

    if-ltz v6, :cond_46

    iget v6, v12, La0/h;->i0:I

    if-eq v6, v8, :cond_ab

    iget v6, v12, La0/h;->s:I

    if-nez v6, :cond_46

    iget v6, v12, La0/h;->Y:F

    cmpl-float v6, v6, v16

    if-nez v6, :cond_46

    :cond_ab
    invoke-virtual {v12}, La0/h;->y()Z

    move-result v6

    if-nez v6, :cond_46

    iget-boolean v6, v12, La0/h;->G:Z

    if-nez v6, :cond_46

    if-eqz v10, :cond_46

    invoke-virtual {v12}, La0/h;->y()Z

    move-result v6

    if-nez v6, :cond_46

    invoke-static {v13, v0, v1, v12}, Lb0/h;->f(ILa0/h;Lb0/b$b;La0/h;)V

    goto :goto_46

    :cond_c1
    :goto_c1
    invoke-virtual {v12}, La0/h;->z()Z

    move-result v11

    if-eqz v11, :cond_c9

    goto/16 :goto_46

    :cond_c9
    if-ne v6, v15, :cond_e1

    iget-object v11, v7, La0/e;->f:La0/e;

    if-nez v11, :cond_e1

    invoke-virtual {v15}, La0/e;->e()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v12}, La0/h;->k()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v12, v6, v7}, La0/h;->K(II)V

    invoke-static {v13, v12, v1}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_46

    :cond_e1
    if-ne v6, v7, :cond_fb

    iget-object v6, v15, La0/e;->f:La0/e;

    if-nez v6, :cond_fb

    invoke-virtual {v7}, La0/e;->e()I

    move-result v6

    sub-int v6, v4, v6

    invoke-virtual {v12}, La0/h;->k()I

    move-result v7

    sub-int v7, v6, v7

    invoke-virtual {v12, v7, v6}, La0/h;->K(II)V

    invoke-static {v13, v12, v1}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_46

    :cond_fb
    if-eqz v10, :cond_46

    invoke-virtual {v12}, La0/h;->y()Z

    move-result v6

    if-nez v6, :cond_46

    invoke-static {v13, v12, v1}, Lb0/h;->e(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_46

    :cond_108
    const/16 v16, 0x0

    const/16 v18, 0x1

    instance-of v2, v0, La0/k;

    if-eqz v2, :cond_111

    :goto_110
    return-void

    :cond_111
    iget-object v2, v3, La0/e;->a:Ljava/util/HashSet;

    if-eqz v2, :cond_1d9

    iget-boolean v3, v3, La0/e;->c:Z

    if-eqz v3, :cond_1d9

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11d
    :goto_11d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/e;

    iget-object v4, v3, La0/e;->d:La0/h;

    add-int/lit8 v6, p0, 0x1

    invoke-static {v4}, Lb0/h;->a(La0/h;)Z

    move-result v7

    iget-object v10, v4, La0/h;->K:La0/e;

    iget-object v11, v4, La0/h;->M:La0/e;

    invoke-virtual {v4}, La0/h;->z()Z

    move-result v12

    if-eqz v12, :cond_145

    if-eqz v7, :cond_145

    new-instance v12, Lb0/b$a;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    invoke-static {v4, v1, v12}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_145
    if-ne v3, v10, :cond_14f

    iget-object v12, v11, La0/e;->f:La0/e;

    if-eqz v12, :cond_14f

    iget-boolean v12, v12, La0/e;->c:Z

    if-nez v12, :cond_159

    :cond_14f
    if-ne v3, v11, :cond_15b

    iget-object v12, v10, La0/e;->f:La0/e;

    if-eqz v12, :cond_15b

    iget-boolean v12, v12, La0/e;->c:Z

    if-eqz v12, :cond_15b

    :cond_159
    const/4 v12, 0x1

    goto :goto_15c

    :cond_15b
    const/4 v12, 0x0

    :goto_15c
    iget-object v13, v4, La0/h;->U:[La0/h$a;

    aget-object v13, v13, v18

    if-ne v13, v9, :cond_193

    if-eqz v7, :cond_165

    goto :goto_193

    :cond_165
    if-ne v13, v9, :cond_11d

    iget v3, v4, La0/h;->y:I

    if-ltz v3, :cond_11d

    iget v3, v4, La0/h;->x:I

    if-ltz v3, :cond_11d

    iget v3, v4, La0/h;->i0:I

    if-eq v3, v8, :cond_17d

    iget v3, v4, La0/h;->s:I

    if-nez v3, :cond_11d

    iget v3, v4, La0/h;->Y:F

    cmpl-float v3, v3, v16

    if-nez v3, :cond_11d

    :cond_17d
    invoke-virtual {v4}, La0/h;->y()Z

    move-result v3

    if-nez v3, :cond_11d

    iget-boolean v3, v4, La0/h;->G:Z

    if-nez v3, :cond_11d

    if-eqz v12, :cond_11d

    invoke-virtual {v4}, La0/h;->y()Z

    move-result v3

    if-nez v3, :cond_11d

    invoke-static {v6, v0, v1, v4}, Lb0/h;->f(ILa0/h;Lb0/b$b;La0/h;)V

    goto :goto_11d

    :cond_193
    :goto_193
    invoke-virtual {v4}, La0/h;->z()Z

    move-result v7

    if-eqz v7, :cond_19a

    goto :goto_11d

    :cond_19a
    if-ne v3, v10, :cond_1b2

    iget-object v7, v11, La0/e;->f:La0/e;

    if-nez v7, :cond_1b2

    invoke-virtual {v10}, La0/e;->e()I

    move-result v3

    add-int/2addr v3, v5

    invoke-virtual {v4}, La0/h;->k()I

    move-result v7

    add-int/2addr v7, v3

    invoke-virtual {v4, v3, v7}, La0/h;->K(II)V

    invoke-static {v6, v4, v1}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_11d

    :cond_1b2
    if-ne v3, v11, :cond_1cc

    iget-object v3, v10, La0/e;->f:La0/e;

    if-nez v3, :cond_1cc

    invoke-virtual {v11}, La0/e;->e()I

    move-result v3

    sub-int v3, v5, v3

    invoke-virtual {v4}, La0/h;->k()I

    move-result v7

    sub-int v7, v3, v7

    invoke-virtual {v4, v7, v3}, La0/h;->K(II)V

    invoke-static {v6, v4, v1}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_11d

    :cond_1cc
    if-eqz v12, :cond_11d

    invoke-virtual {v4}, La0/h;->y()Z

    move-result v3

    if-nez v3, :cond_11d

    invoke-static {v6, v4, v1}, Lb0/h;->e(ILa0/h;Lb0/b$b;)V

    goto/16 :goto_11d

    :cond_1d9
    sget-object v2, La0/e$a;->e:La0/e$a;

    invoke-virtual {v0, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    iget-object v3, v2, La0/e;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_254

    iget-boolean v3, v2, La0/e;->c:Z

    if-eqz v3, :cond_254

    invoke-virtual {v2}, La0/e;->d()I

    move-result v3

    iget-object v2, v2, La0/e;->a:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_254

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iget-object v5, v4, La0/e;->d:La0/h;

    add-int/lit8 v11, p0, 0x1

    invoke-static {v5}, Lb0/h;->a(La0/h;)Z

    move-result v6

    iget-object v7, v5, La0/h;->N:La0/e;

    invoke-virtual {v5}, La0/h;->z()Z

    move-result v8

    if-eqz v8, :cond_217

    if-eqz v6, :cond_217

    new-instance v8, Lb0/b$a;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    invoke-static {v5, v1, v8}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_217
    iget-object v8, v5, La0/h;->U:[La0/h$a;

    aget-object v8, v8, v18

    if-ne v8, v9, :cond_21f

    if-eqz v6, :cond_251

    :cond_21f
    invoke-virtual {v5}, La0/h;->z()Z

    move-result v6

    if-eqz v6, :cond_226

    goto :goto_1f1

    :cond_226
    if-ne v4, v7, :cond_251

    invoke-virtual {v4}, La0/e;->e()I

    move-result v4

    add-int/2addr v4, v3

    iget-boolean v6, v5, La0/h;->E:Z

    if-nez v6, :cond_232

    goto :goto_24b

    :cond_232
    iget v6, v5, La0/h;->c0:I

    sub-int v6, v4, v6

    iget v8, v5, La0/h;->X:I

    add-int/2addr v8, v6

    iput v6, v5, La0/h;->b0:I

    iget-object v10, v5, La0/h;->K:La0/e;

    invoke-virtual {v10, v6}, La0/e;->l(I)V

    iget-object v6, v5, La0/h;->M:La0/e;

    invoke-virtual {v6, v8}, La0/e;->l(I)V

    invoke-virtual {v7, v4}, La0/e;->l(I)V

    const/4 v4, 0x1

    iput-boolean v4, v5, La0/h;->l:Z

    :goto_24b
    :try_start_24b
    invoke-static {v11, v5, v1}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V
    :try_end_24e
    .catchall {:try_start_24b .. :try_end_24e} :catchall_24f

    goto :goto_251

    :catchall_24f
    move-exception v0

    throw v0

    :cond_251
    :goto_251
    const/16 v18, 0x1

    goto :goto_1f1

    :cond_254
    const/4 v4, 0x1

    iput-boolean v4, v0, La0/h;->n:Z

    return-void
.end method
