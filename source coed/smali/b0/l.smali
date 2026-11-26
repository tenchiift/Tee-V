###### Class b0.l (b0.l)
.class public final Lb0/l;
.super Lb0/p;


# static fields
.field public static final k:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lb0/l;->k:[I

    return-void
.end method

.method public static m([IIIIIFI)V
    .registers 9

    sub-int/2addr p2, p1

    sub-int/2addr p4, p3

    const/4 p1, -0x1

    const/4 p3, 0x0

    const/high16 v0, 0x3f000000    # 0.5f

    const/4 v1, 0x1

    if-eq p6, p1, :cond_22

    if-eqz p6, :cond_18

    if-eq p6, v1, :cond_e

    goto :goto_38

    :cond_e
    int-to-float p1, p2

    mul-float p1, p1, p5

    add-float/2addr p1, v0

    float-to-int p1, p1

    aput p2, p0, p3

    aput p1, p0, v1

    return-void

    :cond_18
    int-to-float p1, p4

    mul-float p1, p1, p5

    add-float/2addr p1, v0

    float-to-int p1, p1

    aput p1, p0, p3

    aput p4, p0, v1

    return-void

    :cond_22
    int-to-float p1, p4

    mul-float p1, p1, p5

    add-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p6, p2

    div-float/2addr p6, p5

    add-float/2addr p6, v0

    float-to-int p5, p6

    if-gt p1, p2, :cond_32

    aput p1, p0, p3

    aput p4, p0, v1

    return-void

    :cond_32
    if-gt p5, p4, :cond_38

    aput p2, p0, p3

    aput p5, p0, v1

    :cond_38
    :goto_38
    return-void
.end method


# virtual methods
.method public final a(Lb0/d;)V
    .registers 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lb0/p;->j:Lb0/p$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-eq v1, v3, :cond_384

    iget-object v1, v0, Lb0/p;->e:Lb0/g;

    iget-boolean v4, v1, Lb0/f;->j:Z

    sget-object v5, La0/h$a;->c:La0/h$a;

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    iget-object v8, v0, Lb0/p;->h:Lb0/f;

    iget-object v9, v0, Lb0/p;->i:Lb0/f;

    if-nez v4, :cond_28

    iget-object v4, v0, Lb0/p;->d:La0/h$a;

    if-ne v4, v5, :cond_28

    iget-object v4, v0, Lb0/p;->b:La0/h;

    iget v10, v4, La0/h;->r:I

    const/4 v11, 0x2

    if-eq v10, v11, :cond_291

    if-eq v10, v3, :cond_2c

    :cond_28
    :goto_28
    const/high16 p1, 0x3f000000    # 0.5f

    goto/16 :goto_2ac

    :cond_2c
    iget v10, v4, La0/h;->s:I

    const/4 v11, -0x1

    if-eqz v10, :cond_65

    if-ne v10, v3, :cond_34

    goto :goto_65

    :cond_34
    iget v3, v4, La0/h;->Z:I

    if-eq v3, v11, :cond_57

    if-eqz v3, :cond_4c

    if-eq v3, v7, :cond_3e

    const/4 v3, 0x0

    goto :goto_61

    :cond_3e
    iget-object v3, v4, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    iget v3, v3, Lb0/f;->g:I

    int-to-float v3, v3

    iget v4, v4, La0/h;->Y:F

    :goto_47
    mul-float v3, v3, v4

    :goto_49
    add-float/2addr v3, v6

    float-to-int v3, v3

    goto :goto_61

    :cond_4c
    iget-object v3, v4, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    iget v3, v3, Lb0/f;->g:I

    int-to-float v3, v3

    iget v4, v4, La0/h;->Y:F

    div-float/2addr v3, v4

    goto :goto_49

    :cond_57
    iget-object v3, v4, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    iget v3, v3, Lb0/f;->g:I

    int-to-float v3, v3

    iget v4, v4, La0/h;->Y:F

    goto :goto_47

    :goto_61
    invoke-virtual {v1, v3}, Lb0/g;->d(I)V

    goto :goto_28

    :cond_65
    :goto_65
    iget-object v3, v4, La0/h;->e:Lb0/n;

    iget-object v10, v3, Lb0/p;->h:Lb0/f;

    iget-object v3, v3, Lb0/p;->i:Lb0/f;

    iget-object v12, v4, La0/h;->J:La0/e;

    iget-object v12, v12, La0/e;->f:La0/e;

    if-eqz v12, :cond_73

    const/4 v12, 0x1

    goto :goto_74

    :cond_73
    const/4 v12, 0x0

    :goto_74
    iget-object v13, v4, La0/h;->K:La0/e;

    iget-object v13, v13, La0/e;->f:La0/e;

    if-eqz v13, :cond_7c

    const/4 v13, 0x1

    goto :goto_7d

    :cond_7c
    const/4 v13, 0x0

    :goto_7d
    iget-object v14, v4, La0/h;->L:La0/e;

    iget-object v14, v14, La0/e;->f:La0/e;

    if-eqz v14, :cond_85

    const/4 v14, 0x1

    goto :goto_86

    :cond_85
    const/4 v14, 0x0

    :goto_86
    iget-object v15, v4, La0/h;->M:La0/e;

    iget-object v15, v15, La0/e;->f:La0/e;

    if-eqz v15, :cond_90

    const/4 v15, 0x1

    :goto_8d
    const/high16 p1, 0x3f000000    # 0.5f

    goto :goto_92

    :cond_90
    const/4 v15, 0x0

    goto :goto_8d

    :goto_92
    iget v6, v4, La0/h;->Z:I

    if-eqz v12, :cond_1a0

    if-eqz v13, :cond_1a0

    if-eqz v14, :cond_1a0

    if-eqz v15, :cond_1a0

    iget v4, v4, La0/h;->Y:F

    iget-boolean v11, v10, Lb0/f;->j:Z

    iget-object v12, v10, Lb0/f;->l:Ljava/util/ArrayList;

    sget-object v16, Lb0/l;->k:[I

    if-eqz v11, :cond_f4

    iget-boolean v11, v3, Lb0/f;->j:Z

    if-eqz v11, :cond_f4

    iget-boolean v5, v8, Lb0/f;->c:Z

    if-eqz v5, :cond_383

    iget-boolean v5, v9, Lb0/f;->c:Z

    if-nez v5, :cond_b4

    goto/16 :goto_383

    :cond_b4
    iget-object v5, v8, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb0/f;

    iget v5, v5, Lb0/f;->g:I

    iget v8, v8, Lb0/f;->f:I

    add-int v17, v5, v8

    iget-object v5, v9, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb0/f;

    iget v5, v5, Lb0/f;->g:I

    iget v8, v9, Lb0/f;->f:I

    sub-int v18, v5, v8

    iget v5, v10, Lb0/f;->g:I

    iget v8, v10, Lb0/f;->f:I

    add-int v19, v5, v8

    iget v5, v3, Lb0/f;->g:I

    iget v3, v3, Lb0/f;->f:I

    sub-int v20, v5, v3

    move/from16 v21, v4

    move/from16 v22, v6

    invoke-static/range {v16 .. v22}, Lb0/l;->m([IIIIIFI)V

    aget v2, v16, v2

    invoke-virtual {v1, v2}, Lb0/g;->d(I)V

    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->e:Lb0/n;

    iget-object v1, v1, Lb0/p;->e:Lb0/g;

    aget v2, v16, v7

    invoke-virtual {v1, v2}, Lb0/g;->d(I)V

    return-void

    :cond_f4
    move/from16 v21, v4

    move/from16 v22, v6

    iget-boolean v4, v8, Lb0/f;->j:Z

    if-eqz v4, :cond_143

    iget-boolean v4, v9, Lb0/f;->j:Z

    if-eqz v4, :cond_143

    iget-boolean v4, v10, Lb0/f;->c:Z

    if-eqz v4, :cond_383

    iget-boolean v4, v3, Lb0/f;->c:Z

    if-nez v4, :cond_10a

    goto/16 :goto_383

    :cond_10a
    iget v4, v8, Lb0/f;->g:I

    iget v6, v8, Lb0/f;->f:I

    add-int v17, v4, v6

    iget v4, v9, Lb0/f;->g:I

    iget v6, v9, Lb0/f;->f:I

    sub-int v18, v4, v6

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v6, v10, Lb0/f;->f:I

    add-int v19, v4, v6

    iget-object v4, v3, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v6, v3, Lb0/f;->f:I

    sub-int v20, v4, v6

    invoke-static/range {v16 .. v22}, Lb0/l;->m([IIIIIFI)V

    aget v4, v16, v2

    invoke-virtual {v1, v4}, Lb0/g;->d(I)V

    iget-object v4, v0, Lb0/p;->b:La0/h;

    iget-object v4, v4, La0/h;->e:Lb0/n;

    iget-object v4, v4, Lb0/p;->e:Lb0/g;

    aget v6, v16, v7

    invoke-virtual {v4, v6}, Lb0/g;->d(I)V

    :cond_143
    iget-boolean v4, v8, Lb0/f;->c:Z

    if-eqz v4, :cond_383

    iget-boolean v4, v9, Lb0/f;->c:Z

    if-eqz v4, :cond_383

    iget-boolean v4, v10, Lb0/f;->c:Z

    if-eqz v4, :cond_383

    iget-boolean v4, v3, Lb0/f;->c:Z

    if-nez v4, :cond_155

    goto/16 :goto_383

    :cond_155
    iget-object v4, v8, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v6, v8, Lb0/f;->f:I

    add-int v17, v4, v6

    iget-object v4, v9, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v6, v9, Lb0/f;->f:I

    sub-int v18, v4, v6

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v6, v10, Lb0/f;->f:I

    add-int v19, v4, v6

    iget-object v4, v3, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v3, v3, Lb0/f;->f:I

    sub-int v20, v4, v3

    invoke-static/range {v16 .. v22}, Lb0/l;->m([IIIIIFI)V

    aget v3, v16, v2

    invoke-virtual {v1, v3}, Lb0/g;->d(I)V

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    aget v4, v16, v7

    invoke-virtual {v3, v4}, Lb0/g;->d(I)V

    goto/16 :goto_2ac

    :cond_1a0
    if-eqz v12, :cond_21a

    if-eqz v14, :cond_21a

    iget-boolean v3, v8, Lb0/f;->c:Z

    if-eqz v3, :cond_383

    iget-boolean v3, v9, Lb0/f;->c:Z

    if-nez v3, :cond_1ae

    goto/16 :goto_383

    :cond_1ae
    iget v3, v4, La0/h;->Y:F

    iget-object v4, v8, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/f;

    iget v4, v4, Lb0/f;->g:I

    iget v10, v8, Lb0/f;->f:I

    add-int/2addr v4, v10

    iget-object v10, v9, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lb0/f;

    iget v10, v10, Lb0/f;->g:I

    iget v12, v9, Lb0/f;->f:I

    sub-int/2addr v10, v12

    if-eq v6, v11, :cond_1f6

    if-eqz v6, :cond_1f6

    if-eq v6, v7, :cond_1d2

    goto/16 :goto_2ac

    :cond_1d2
    sub-int/2addr v10, v4

    invoke-virtual {v0, v10, v2}, Lb0/p;->g(II)I

    move-result v4

    int-to-float v6, v4

    div-float/2addr v6, v3

    add-float v6, v6, p1

    float-to-int v6, v6

    invoke-virtual {v0, v6, v7}, Lb0/p;->g(II)I

    move-result v10

    if-eq v6, v10, :cond_1e8

    int-to-float v4, v10

    mul-float v4, v4, v3

    add-float v4, v4, p1

    float-to-int v4, v4

    :cond_1e8
    invoke-virtual {v1, v4}, Lb0/g;->d(I)V

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    invoke-virtual {v3, v10}, Lb0/g;->d(I)V

    goto/16 :goto_2ac

    :cond_1f6
    sub-int/2addr v10, v4

    invoke-virtual {v0, v10, v2}, Lb0/p;->g(II)I

    move-result v4

    int-to-float v6, v4

    mul-float v6, v6, v3

    add-float v6, v6, p1

    float-to-int v6, v6

    invoke-virtual {v0, v6, v7}, Lb0/p;->g(II)I

    move-result v10

    if-eq v6, v10, :cond_20c

    int-to-float v4, v10

    div-float/2addr v4, v3

    add-float v4, v4, p1

    float-to-int v4, v4

    :cond_20c
    invoke-virtual {v1, v4}, Lb0/g;->d(I)V

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    invoke-virtual {v3, v10}, Lb0/g;->d(I)V

    goto/16 :goto_2ac

    :cond_21a
    if-eqz v13, :cond_2ac

    if-eqz v15, :cond_2ac

    iget-boolean v12, v10, Lb0/f;->c:Z

    if-eqz v12, :cond_383

    iget-boolean v12, v3, Lb0/f;->c:Z

    if-nez v12, :cond_228

    goto/16 :goto_383

    :cond_228
    iget v4, v4, La0/h;->Y:F

    iget-object v12, v10, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lb0/f;

    iget v12, v12, Lb0/f;->g:I

    iget v10, v10, Lb0/f;->f:I

    add-int/2addr v12, v10

    iget-object v10, v3, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lb0/f;

    iget v10, v10, Lb0/f;->g:I

    iget v3, v3, Lb0/f;->f:I

    sub-int/2addr v10, v3

    if-eq v6, v11, :cond_26e

    if-eqz v6, :cond_24b

    if-eq v6, v7, :cond_26e

    goto :goto_2ac

    :cond_24b
    sub-int/2addr v10, v12

    invoke-virtual {v0, v10, v7}, Lb0/p;->g(II)I

    move-result v3

    int-to-float v6, v3

    mul-float v6, v6, v4

    add-float v6, v6, p1

    float-to-int v6, v6

    invoke-virtual {v0, v6, v2}, Lb0/p;->g(II)I

    move-result v10

    if-eq v6, v10, :cond_261

    int-to-float v3, v10

    div-float/2addr v3, v4

    add-float v3, v3, p1

    float-to-int v3, v3

    :cond_261
    invoke-virtual {v1, v10}, Lb0/g;->d(I)V

    iget-object v4, v0, Lb0/p;->b:La0/h;

    iget-object v4, v4, La0/h;->e:Lb0/n;

    iget-object v4, v4, Lb0/p;->e:Lb0/g;

    invoke-virtual {v4, v3}, Lb0/g;->d(I)V

    goto :goto_2ac

    :cond_26e
    sub-int/2addr v10, v12

    invoke-virtual {v0, v10, v7}, Lb0/p;->g(II)I

    move-result v3

    int-to-float v6, v3

    div-float/2addr v6, v4

    add-float v6, v6, p1

    float-to-int v6, v6

    invoke-virtual {v0, v6, v2}, Lb0/p;->g(II)I

    move-result v10

    if-eq v6, v10, :cond_284

    int-to-float v3, v10

    mul-float v3, v3, v4

    add-float v3, v3, p1

    float-to-int v3, v3

    :cond_284
    invoke-virtual {v1, v10}, Lb0/g;->d(I)V

    iget-object v4, v0, Lb0/p;->b:La0/h;

    iget-object v4, v4, La0/h;->e:Lb0/n;

    iget-object v4, v4, Lb0/p;->e:Lb0/g;

    invoke-virtual {v4, v3}, Lb0/g;->d(I)V

    goto :goto_2ac

    :cond_291
    const/high16 p1, 0x3f000000    # 0.5f

    iget-object v3, v4, La0/h;->V:La0/h;

    if-eqz v3, :cond_2ac

    iget-object v3, v3, La0/h;->d:Lb0/l;

    iget-object v3, v3, Lb0/p;->e:Lb0/g;

    iget-boolean v6, v3, Lb0/f;->j:Z

    if-eqz v6, :cond_2ac

    iget v4, v4, La0/h;->w:F

    iget v3, v3, Lb0/f;->g:I

    int-to-float v3, v3

    mul-float v3, v3, v4

    add-float v3, v3, p1

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Lb0/g;->d(I)V

    :cond_2ac
    :goto_2ac
    iget-boolean v3, v8, Lb0/f;->c:Z

    iget-object v4, v8, Lb0/f;->l:Ljava/util/ArrayList;

    if-eqz v3, :cond_383

    iget-boolean v3, v9, Lb0/f;->c:Z

    iget-object v6, v9, Lb0/f;->l:Ljava/util/ArrayList;

    if-nez v3, :cond_2ba

    goto/16 :goto_383

    :cond_2ba
    iget-boolean v3, v8, Lb0/f;->j:Z

    if-eqz v3, :cond_2c8

    iget-boolean v3, v9, Lb0/f;->j:Z

    if-eqz v3, :cond_2c8

    iget-boolean v3, v1, Lb0/f;->j:Z

    if-eqz v3, :cond_2c8

    goto/16 :goto_383

    :cond_2c8
    iget-boolean v3, v1, Lb0/f;->j:Z

    if-nez v3, :cond_2fe

    iget-object v3, v0, Lb0/p;->d:La0/h$a;

    if-ne v3, v5, :cond_2fe

    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget v10, v3, La0/h;->r:I

    if-nez v10, :cond_2fe

    invoke-virtual {v3}, La0/h;->x()Z

    move-result v3

    if-nez v3, :cond_2fe

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/f;

    iget v3, v3, Lb0/f;->g:I

    iget v4, v8, Lb0/f;->f:I

    add-int/2addr v3, v4

    iget v2, v2, Lb0/f;->g:I

    iget v4, v9, Lb0/f;->f:I

    add-int/2addr v2, v4

    sub-int v4, v2, v3

    invoke-virtual {v8, v3}, Lb0/f;->d(I)V

    invoke-virtual {v9, v2}, Lb0/f;->d(I)V

    invoke-virtual {v1, v4}, Lb0/g;->d(I)V

    return-void

    :cond_2fe
    iget-boolean v3, v1, Lb0/f;->j:Z

    if-nez v3, :cond_346

    iget-object v3, v0, Lb0/p;->d:La0/h$a;

    if-ne v3, v5, :cond_346

    iget v3, v0, Lb0/p;->a:I

    if-ne v3, v7, :cond_346

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_346

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_346

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb0/f;

    iget v3, v3, Lb0/f;->g:I

    iget v7, v8, Lb0/f;->f:I

    add-int/2addr v3, v7

    iget v5, v5, Lb0/f;->g:I

    iget v7, v9, Lb0/f;->f:I

    add-int/2addr v5, v7

    sub-int/2addr v5, v3

    iget v3, v1, Lb0/g;->m:I

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v5, v0, Lb0/p;->b:La0/h;

    iget v7, v5, La0/h;->v:I

    iget v5, v5, La0/h;->u:I

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-lez v7, :cond_343

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    :cond_343
    invoke-virtual {v1, v3}, Lb0/g;->d(I)V

    :cond_346
    iget-boolean v3, v1, Lb0/f;->j:Z

    if-nez v3, :cond_34b

    goto :goto_383

    :cond_34b
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb0/f;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/f;

    iget v4, v3, Lb0/f;->g:I

    iget v5, v8, Lb0/f;->f:I

    add-int/2addr v5, v4

    iget v6, v2, Lb0/f;->g:I

    iget v7, v9, Lb0/f;->f:I

    add-int/2addr v7, v6

    iget-object v10, v0, Lb0/p;->b:La0/h;

    iget v10, v10, La0/h;->f0:F

    if-ne v3, v2, :cond_36a

    const/high16 v10, 0x3f000000    # 0.5f

    goto :goto_36c

    :cond_36a
    move v4, v5

    move v6, v7

    :goto_36c
    sub-int/2addr v6, v4

    iget v2, v1, Lb0/f;->g:I

    sub-int/2addr v6, v2

    int-to-float v2, v4

    add-float v2, v2, p1

    int-to-float v3, v6

    mul-float v3, v3, v10

    add-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v8, v2}, Lb0/f;->d(I)V

    iget v2, v8, Lb0/f;->g:I

    iget v1, v1, Lb0/f;->g:I

    add-int/2addr v2, v1

    invoke-virtual {v9, v2}, Lb0/f;->d(I)V

    :cond_383
    :goto_383
    return-void

    :cond_384
    iget-object v1, v0, Lb0/p;->b:La0/h;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v1, v1, La0/h;->L:La0/e;

    invoke-virtual {v0, v3, v1, v2}, Lb0/p;->l(La0/e;La0/e;I)V

    return-void
.end method

.method public final d()V
    .registers 14

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-boolean v1, v0, La0/h;->a:Z

    iget-object v2, p0, Lb0/p;->e:Lb0/g;

    if-eqz v1, :cond_f

    invoke-virtual {v0}, La0/h;->q()I

    move-result v0

    invoke-virtual {v2, v0}, Lb0/g;->d(I)V

    :cond_f
    iget-boolean v0, v2, Lb0/f;->j:Z

    iget-object v1, v2, Lb0/f;->k:Ljava/util/ArrayList;

    iget-object v3, v2, Lb0/f;->l:Ljava/util/ArrayList;

    sget-object v4, La0/h$a;->d:La0/h$a;

    sget-object v5, La0/h$a;->c:La0/h$a;

    sget-object v6, La0/h$a;->a:La0/h$a;

    const/4 v7, 0x0

    iget-object v8, p0, Lb0/p;->i:Lb0/f;

    iget-object v9, p0, Lb0/p;->h:Lb0/f;

    if-nez v0, :cond_7d

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v10, v0, La0/h;->U:[La0/h$a;

    aget-object v10, v10, v7

    iput-object v10, p0, Lb0/p;->d:La0/h$a;

    if-eq v10, v5, :cond_ad

    if-ne v10, v4, :cond_73

    iget-object v11, v0, La0/h;->V:La0/h;

    if-eqz v11, :cond_73

    iget-object v12, v11, La0/h;->U:[La0/h$a;

    aget-object v12, v12, v7

    if-eq v12, v6, :cond_3a

    if-ne v12, v4, :cond_73

    :cond_3a
    invoke-virtual {v11}, La0/h;->q()I

    move-result v0

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->J:La0/e;

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->L:La0/e;

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, v11, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->h:Lb0/f;

    iget-object v3, p0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->J:La0/e;

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    invoke-static {v9, v1, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v1, v11, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->i:Lb0/f;

    iget-object v3, p0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->L:La0/e;

    invoke-virtual {v3}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-static {v8, v1, v3}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {v2, v0}, Lb0/g;->d(I)V

    return-void

    :cond_73
    if-ne v10, v6, :cond_ad

    invoke-virtual {v0}, La0/h;->q()I

    move-result v0

    invoke-virtual {v2, v0}, Lb0/g;->d(I)V

    goto :goto_ad

    :cond_7d
    iget-object v0, p0, Lb0/p;->d:La0/h$a;

    if-ne v0, v4, :cond_ad

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v10, v0, La0/h;->V:La0/h;

    if-eqz v10, :cond_ad

    iget-object v11, v10, La0/h;->U:[La0/h$a;

    aget-object v11, v11, v7

    if-eq v11, v6, :cond_8f

    if-ne v11, v4, :cond_ad

    :cond_8f
    iget-object v1, v10, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->h:Lb0/f;

    iget-object v0, v0, La0/h;->J:La0/e;

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    invoke-static {v9, v1, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget-object v0, v10, La0/h;->d:Lb0/l;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->L:La0/e;

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    neg-int v1, v1

    invoke-static {v8, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_ad
    :goto_ad
    iget-boolean v0, v2, Lb0/f;->j:Z

    const/4 v4, 0x1

    if-eqz v0, :cond_181

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-boolean v6, v0, La0/h;->a:Z

    if-eqz v6, :cond_181

    iget-object v1, v0, La0/h;->R:[La0/e;

    aget-object v3, v1, v7

    iget-object v5, v3, La0/e;->f:La0/e;

    if-eqz v5, :cond_11e

    aget-object v6, v1, v4

    iget-object v6, v6, La0/e;->f:La0/e;

    if-eqz v6, :cond_11e

    invoke-virtual {v0}, La0/h;->x()Z

    move-result v0

    if-eqz v0, :cond_e6

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v7

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    iput v0, v9, Lb0/f;->f:I

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v4

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    neg-int v0, v0

    iput v0, v8, Lb0/f;->f:I

    return-void

    :cond_e6
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v7

    invoke-static {v0}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_ff

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v7

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    invoke-static {v9, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_ff
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v4

    invoke-static {v0}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_119

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v4

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    neg-int v1, v1

    invoke-static {v8, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_119
    iput-boolean v4, v9, Lb0/f;->b:Z

    iput-boolean v4, v8, Lb0/f;->b:Z

    return-void

    :cond_11e
    if-eqz v5, :cond_139

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_305

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v7

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    invoke-static {v9, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v0, v2, Lb0/f;->g:I

    invoke-static {v8, v9, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_139
    aget-object v1, v1, v4

    iget-object v3, v1, La0/e;->f:La0/e;

    if-eqz v3, :cond_15a

    invoke-static {v1}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_305

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v4

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    neg-int v1, v1

    invoke-static {v8, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v0, v2, Lb0/f;->g:I

    neg-int v0, v0

    invoke-static {v9, v8, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_15a
    instance-of v1, v0, La0/l;

    if-nez v1, :cond_305

    iget-object v1, v0, La0/h;->V:La0/h;

    if-eqz v1, :cond_305

    sget-object v1, La0/e$a;->f:La0/e$a;

    invoke-virtual {v0, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v0

    iget-object v0, v0, La0/e;->f:La0/e;

    if-nez v0, :cond_305

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v1, v0, La0/h;->V:La0/h;

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->h:Lb0/f;

    invoke-virtual {v0}, La0/h;->r()I

    move-result v0

    invoke-static {v9, v1, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    iget v0, v2, Lb0/f;->g:I

    invoke-static {v8, v9, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    return-void

    :cond_181
    iget-object v0, p0, Lb0/p;->d:La0/h$a;

    if-ne v0, v5, :cond_264

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget v5, v0, La0/h;->r:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_24b

    const/4 v6, 0x3

    if-eq v5, v6, :cond_191

    goto/16 :goto_264

    :cond_191
    iget v5, v0, La0/h;->s:I

    if-ne v5, v6, :cond_216

    iput-object p0, v9, Lb0/f;->a:Lb0/p;

    iput-object p0, v8, Lb0/f;->a:Lb0/p;

    iget-object v5, v0, La0/h;->e:Lb0/n;

    iget-object v6, v5, Lb0/p;->h:Lb0/f;

    iput-object p0, v6, Lb0/f;->a:Lb0/p;

    iget-object v5, v5, Lb0/p;->i:Lb0/f;

    iput-object p0, v5, Lb0/f;->a:Lb0/p;

    iput-object p0, v2, Lb0/f;->a:Lb0/p;

    invoke-virtual {v0}, La0/h;->y()Z

    move-result v0

    if-eqz v0, :cond_1ed

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v1, v0, Lb0/p;->e:Lb0/g;

    iput-object p0, v1, Lb0/f;->a:Lb0/p;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_264

    :cond_1ed
    iget-object v0, p0, Lb0/p;->b:La0/h;

    invoke-virtual {v0}, La0/h;->x()Z

    move-result v0

    if-eqz v0, :cond_20a

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    iget-object v0, v0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_264

    :cond_20a
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    iget-object v0, v0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_264

    :cond_216
    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->h:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v4, v2, Lb0/f;->b:Z

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v9, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v8, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_264

    :cond_24b
    iget-object v0, v0, La0/h;->V:La0/h;

    if-nez v0, :cond_250

    goto :goto_264

    :cond_250
    iget-object v0, v0, La0/h;->e:Lb0/n;

    iget-object v0, v0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v4, v2, Lb0/f;->b:Z

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_264
    :goto_264
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v1, v0, La0/h;->R:[La0/e;

    aget-object v3, v1, v7

    iget-object v5, v3, La0/e;->f:La0/e;

    if-eqz v5, :cond_2b7

    aget-object v6, v1, v4

    iget-object v6, v6, La0/e;->f:La0/e;

    if-eqz v6, :cond_2b7

    invoke-virtual {v0}, La0/h;->x()Z

    move-result v0

    if-eqz v0, :cond_294

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v7

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    iput v0, v9, Lb0/f;->f:I

    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v4

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    neg-int v0, v0

    iput v0, v8, Lb0/f;->f:I

    return-void

    :cond_294
    iget-object v0, p0, Lb0/p;->b:La0/h;

    iget-object v0, v0, La0/h;->R:[La0/e;

    aget-object v0, v0, v7

    invoke-static {v0}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v4

    invoke-static {v1}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v1

    if-eqz v0, :cond_2ad

    invoke-virtual {v0, p0}, Lb0/f;->b(Lb0/p;)V

    :cond_2ad
    if-eqz v1, :cond_2b2

    invoke-virtual {v1, p0}, Lb0/f;->b(Lb0/p;)V

    :cond_2b2
    sget-object v0, Lb0/p$a;->b:Lb0/p$a;

    iput-object v0, p0, Lb0/p;->j:Lb0/p$a;

    return-void

    :cond_2b7
    if-eqz v5, :cond_2d0

    invoke-static {v3}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_305

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v7

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    invoke-static {v9, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {p0, v8, v9, v4, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    return-void

    :cond_2d0
    aget-object v1, v1, v4

    iget-object v3, v1, La0/e;->f:La0/e;

    if-eqz v3, :cond_2ef

    invoke-static {v1}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    if-eqz v0, :cond_305

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->R:[La0/e;

    aget-object v1, v1, v4

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    neg-int v1, v1

    invoke-static {v8, v0, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    const/4 v0, -0x1

    invoke-virtual {p0, v9, v8, v0, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    return-void

    :cond_2ef
    instance-of v1, v0, La0/l;

    if-nez v1, :cond_305

    iget-object v1, v0, La0/h;->V:La0/h;

    if-eqz v1, :cond_305

    iget-object v1, v1, La0/h;->d:Lb0/l;

    iget-object v1, v1, Lb0/p;->h:Lb0/f;

    invoke-virtual {v0}, La0/h;->r()I

    move-result v0

    invoke-static {v9, v1, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    invoke-virtual {p0, v8, v9, v4, v2}, Lb0/p;->c(Lb0/f;Lb0/f;ILb0/g;)V

    :cond_305
    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lb0/p;->h:Lb0/f;

    iget-boolean v1, v0, Lb0/f;->j:Z

    if-eqz v1, :cond_c

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget v0, v0, Lb0/f;->g:I

    iput v0, v1, La0/h;->a0:I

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

    iget v0, v0, La0/h;->r:I

    if-nez v0, :cond_e

    return v2

    :cond_e
    const/4 v0, 0x0

    return v0

    :cond_10
    return v2
.end method

.method public final n()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lb0/p;->g:Z

    iget-object v1, p0, Lb0/p;->h:Lb0/f;

    invoke-virtual {v1}, Lb0/f;->c()V

    iput-boolean v0, v1, Lb0/f;->j:Z

    iget-object v1, p0, Lb0/p;->i:Lb0/f;

    invoke-virtual {v1}, Lb0/f;->c()V

    iput-boolean v0, v1, Lb0/f;->j:Z

    iget-object v1, p0, Lb0/p;->e:Lb0/g;

    iput-boolean v0, v1, Lb0/f;->j:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HorizontalRun "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
