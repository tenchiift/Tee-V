###### Class b0.c (b0.c)
.class public final Lb0/c;
.super Lb0/p;


# instance fields
.field public final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb0/p;",
            ">;"
        }
    .end annotation
.end field

.field public l:I


# direct methods
.method public constructor <init>(La0/h;I)V
    .registers 8

    invoke-direct {p0, p1}, Lb0/p;-><init>(La0/h;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lb0/c;->k:Ljava/util/ArrayList;

    iput p2, p0, Lb0/p;->f:I

    iget-object v0, p0, Lb0/p;->b:La0/h;

    invoke-virtual {v0, p2}, La0/h;->m(I)La0/h;

    move-result-object p2

    :goto_12
    move-object v4, v0

    move-object v0, p2

    move-object p2, v4

    if-eqz v0, :cond_1e

    iget p2, p0, Lb0/p;->f:I

    invoke-virtual {v0, p2}, La0/h;->m(I)La0/h;

    move-result-object p2

    goto :goto_12

    :cond_1e
    iput-object p2, p0, Lb0/p;->b:La0/h;

    iget v0, p0, Lb0/p;->f:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_29

    iget-object v0, p2, La0/h;->d:Lb0/l;

    goto :goto_2f

    :cond_29
    if-ne v0, v2, :cond_2e

    iget-object v0, p2, La0/h;->e:Lb0/n;

    goto :goto_2f

    :cond_2e
    move-object v0, v1

    :goto_2f
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Lb0/p;->f:I

    invoke-virtual {p2, v0}, La0/h;->l(I)La0/h;

    move-result-object p2

    :goto_38
    if-eqz p2, :cond_51

    iget v0, p0, Lb0/p;->f:I

    if-nez v0, :cond_41

    iget-object v0, p2, La0/h;->d:Lb0/l;

    goto :goto_47

    :cond_41
    if-ne v0, v2, :cond_46

    iget-object v0, p2, La0/h;->e:Lb0/n;

    goto :goto_47

    :cond_46
    move-object v0, v1

    :goto_47
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Lb0/p;->f:I

    invoke-virtual {p2, v0}, La0/h;->l(I)La0/h;

    move-result-object p2

    goto :goto_38

    :cond_51
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    :cond_56
    :goto_56
    if-ge v0, p2, :cond_70

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lb0/p;

    iget v3, p0, Lb0/p;->f:I

    if-nez v3, :cond_69

    iget-object v1, v1, Lb0/p;->b:La0/h;

    iput-object p0, v1, La0/h;->b:Lb0/c;

    goto :goto_56

    :cond_69
    if-ne v3, v2, :cond_56

    iget-object v1, v1, Lb0/p;->b:La0/h;

    iput-object p0, v1, La0/h;->c:Lb0/c;

    goto :goto_56

    :cond_70
    iget p2, p0, Lb0/p;->f:I

    if-nez p2, :cond_8e

    iget-object p2, p0, Lb0/p;->b:La0/h;

    iget-object p2, p2, La0/h;->V:La0/h;

    check-cast p2, La0/i;

    iget-boolean p2, p2, La0/i;->w0:Z

    if-eqz p2, :cond_8e

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-le p2, v2, :cond_8e

    invoke-static {v2, p1}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lb0/p;

    iget-object p1, p1, Lb0/p;->b:La0/h;

    iput-object p1, p0, Lb0/p;->b:La0/h;

    :cond_8e
    iget p1, p0, Lb0/p;->f:I

    if-nez p1, :cond_97

    iget-object p1, p0, Lb0/p;->b:La0/h;

    iget p1, p1, La0/h;->k0:I

    goto :goto_9b

    :cond_97
    iget-object p1, p0, Lb0/p;->b:La0/h;

    iget p1, p1, La0/h;->l0:I

    :goto_9b
    iput p1, p0, Lb0/c;->l:I

    return-void
.end method


# virtual methods
.method public final a(Lb0/d;)V
    .registers 30

    move-object/from16 v0, p0

    iget-object v1, v0, Lb0/p;->h:Lb0/f;

    iget-boolean v2, v1, Lb0/f;->j:Z

    if-eqz v2, :cond_3ba

    iget-object v2, v0, Lb0/p;->i:Lb0/f;

    iget-boolean v3, v2, Lb0/f;->j:Z

    if-nez v3, :cond_10

    goto/16 :goto_3ba

    :cond_10
    iget-object v3, v0, Lb0/p;->b:La0/h;

    iget-object v3, v3, La0/h;->V:La0/h;

    instance-of v4, v3, La0/i;

    if-eqz v4, :cond_1d

    check-cast v3, La0/i;

    iget-boolean v3, v3, La0/i;->w0:Z

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    iget v4, v2, Lb0/f;->g:I

    iget v6, v1, Lb0/f;->g:I

    sub-int/2addr v4, v6

    iget-object v6, v0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_2a
    const/4 v9, -0x1

    const/16 v10, 0x8

    if-ge v8, v7, :cond_3e

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lb0/p;

    iget-object v11, v11, Lb0/p;->b:La0/h;

    iget v11, v11, La0/h;->i0:I

    if-ne v11, v10, :cond_3f

    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    :cond_3e
    const/4 v8, -0x1

    :cond_3f
    add-int/lit8 v11, v7, -0x1

    move v12, v11

    :goto_42
    if-ltz v12, :cond_54

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lb0/p;

    iget-object v13, v13, Lb0/p;->b:La0/h;

    iget v13, v13, La0/h;->i0:I

    if-ne v13, v10, :cond_53

    add-int/lit8 v12, v12, -0x1

    goto :goto_42

    :cond_53
    move v9, v12

    :cond_54
    const/4 v12, 0x0

    :goto_55
    sget-object v14, La0/h$a;->c:La0/h$a;

    const/4 v15, 0x2

    const/16 p1, 0x0

    if-ge v12, v15, :cond_10e

    const/4 v5, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_64
    if-ge v5, v7, :cond_f8

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v13, v21

    check-cast v13, Lb0/p;

    move/from16 v21, v3

    iget-object v3, v13, Lb0/p;->b:La0/h;

    move/from16 v23, v12

    iget v12, v3, La0/h;->i0:I

    if-ne v12, v10, :cond_7a

    goto/16 :goto_ee

    :cond_7a
    add-int/lit8 v19, v19, 0x1

    if-lez v5, :cond_85

    if-lt v5, v8, :cond_85

    iget-object v12, v13, Lb0/p;->h:Lb0/f;

    iget v12, v12, Lb0/f;->f:I

    add-int/2addr v15, v12

    :cond_85
    iget-object v12, v13, Lb0/p;->e:Lb0/g;

    iget v10, v12, Lb0/f;->g:I

    move/from16 v24, v10

    iget-object v10, v13, Lb0/p;->d:La0/h$a;

    if-eq v10, v14, :cond_91

    const/4 v10, 0x1

    goto :goto_92

    :cond_91
    const/4 v10, 0x0

    :goto_92
    if-eqz v10, :cond_b4

    iget v12, v0, Lb0/p;->f:I

    move/from16 v25, v10

    if-nez v12, :cond_a4

    iget-object v10, v3, La0/h;->d:Lb0/l;

    iget-object v10, v10, Lb0/p;->e:Lb0/g;

    iget-boolean v10, v10, Lb0/f;->j:Z

    if-nez v10, :cond_a4

    goto/16 :goto_3ba

    :cond_a4
    const/4 v10, 0x1

    if-ne v12, v10, :cond_b1

    iget-object v12, v3, La0/h;->e:Lb0/n;

    iget-object v12, v12, Lb0/p;->e:Lb0/g;

    iget-boolean v12, v12, Lb0/f;->j:Z

    if-nez v12, :cond_b1

    goto/16 :goto_3ba

    :cond_b1
    move/from16 v26, v15

    goto :goto_cd

    :cond_b4
    move/from16 v25, v10

    move/from16 v26, v15

    const/4 v10, 0x1

    iget v15, v13, Lb0/p;->a:I

    if-ne v15, v10, :cond_c6

    if-nez v23, :cond_c6

    iget v10, v12, Lb0/g;->m:I

    add-int/lit8 v18, v18, 0x1

    :goto_c3
    const/16 v25, 0x1

    goto :goto_cf

    :cond_c6
    iget-boolean v10, v12, Lb0/f;->j:Z

    if-eqz v10, :cond_cd

    move/from16 v10, v24

    goto :goto_c3

    :cond_cd
    :goto_cd
    move/from16 v10, v24

    :goto_cf
    if-nez v25, :cond_e2

    add-int/lit8 v18, v18, 0x1

    iget-object v3, v3, La0/h;->m0:[F

    iget v10, v0, Lb0/p;->f:I

    aget v3, v3, v10

    cmpl-float v10, v3, p1

    if-ltz v10, :cond_df

    add-float v20, v20, v3

    :cond_df
    move/from16 v15, v26

    goto :goto_e4

    :cond_e2
    add-int v15, v26, v10

    :goto_e4
    if-ge v5, v11, :cond_ee

    if-ge v5, v9, :cond_ee

    iget-object v3, v13, Lb0/p;->i:Lb0/f;

    iget v3, v3, Lb0/f;->f:I

    neg-int v3, v3

    add-int/2addr v15, v3

    :cond_ee
    :goto_ee
    add-int/lit8 v5, v5, 0x1

    move/from16 v3, v21

    move/from16 v12, v23

    const/16 v10, 0x8

    goto/16 :goto_64

    :cond_f8
    move/from16 v21, v3

    move/from16 v23, v12

    if-lt v15, v4, :cond_109

    if-nez v18, :cond_101

    goto :goto_109

    :cond_101
    add-int/lit8 v12, v23, 0x1

    move/from16 v3, v21

    const/16 v10, 0x8

    goto/16 :goto_55

    :cond_109
    :goto_109
    move/from16 v3, v18

    move/from16 v5, v19

    goto :goto_115

    :cond_10e
    move/from16 v21, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v15, 0x0

    const/16 v20, 0x0

    :goto_115
    iget v1, v1, Lb0/f;->g:I

    if-eqz v21, :cond_11b

    iget v1, v2, Lb0/f;->g:I

    :cond_11b
    const/high16 v2, 0x3f000000    # 0.5f

    if-le v15, v4, :cond_132

    const/high16 v10, 0x40000000    # 2.0f

    if-eqz v21, :cond_12b

    sub-int v12, v15, v4

    int-to-float v12, v12

    div-float/2addr v12, v10

    add-float/2addr v12, v2

    float-to-int v10, v12

    add-int/2addr v1, v10

    goto :goto_132

    :cond_12b
    sub-int v12, v15, v4

    int-to-float v12, v12

    div-float/2addr v12, v10

    add-float/2addr v12, v2

    float-to-int v10, v12

    sub-int/2addr v1, v10

    :cond_132
    :goto_132
    if-lez v3, :cond_1fe

    sub-int v10, v4, v15

    int-to-float v10, v10

    int-to-float v12, v3

    div-float v12, v10, v12

    add-float/2addr v12, v2

    float-to-int v12, v12

    const/4 v13, 0x0

    const/16 v18, 0x0

    :goto_13f
    if-ge v13, v7, :cond_1b7

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    const/high16 v23, 0x3f000000    # 0.5f

    move-object/from16 v2, v19

    check-cast v2, Lb0/p;

    move/from16 v19, v1

    iget-object v1, v2, Lb0/p;->b:La0/h;

    move/from16 v24, v3

    iget-object v3, v2, Lb0/p;->e:Lb0/g;

    move/from16 v25, v10

    iget v10, v1, La0/h;->i0:I

    move/from16 v26, v12

    const/16 v12, 0x8

    if-ne v10, v12, :cond_160

    :cond_15d
    move/from16 v27, v13

    goto :goto_1aa

    :cond_160
    iget-object v10, v2, Lb0/p;->d:La0/h$a;

    if-ne v10, v14, :cond_15d

    iget-boolean v10, v3, Lb0/f;->j:Z

    if-nez v10, :cond_15d

    cmpl-float v10, v20, p1

    if-lez v10, :cond_17a

    iget-object v10, v1, La0/h;->m0:[F

    iget v12, v0, Lb0/p;->f:I

    aget v10, v10, v12

    mul-float v10, v10, v25

    div-float v10, v10, v20

    add-float v10, v10, v23

    float-to-int v10, v10

    goto :goto_17c

    :cond_17a
    move/from16 v10, v26

    :goto_17c
    iget v12, v0, Lb0/p;->f:I

    if-nez v12, :cond_185

    iget v12, v1, La0/h;->v:I

    iget v1, v1, La0/h;->u:I

    goto :goto_189

    :cond_185
    iget v12, v1, La0/h;->y:I

    iget v1, v1, La0/h;->x:I

    :goto_189
    iget v2, v2, Lb0/p;->a:I

    move/from16 v27, v13

    const/4 v13, 0x1

    if-ne v2, v13, :cond_197

    iget v2, v3, Lb0/g;->m:I

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_198

    :cond_197
    move v2, v10

    :goto_198
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-lez v12, :cond_1a2

    invoke-static {v12, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_1a2
    if-eq v1, v10, :cond_1a7

    add-int/lit8 v18, v18, 0x1

    move v10, v1

    :cond_1a7
    invoke-virtual {v3, v10}, Lb0/g;->d(I)V

    :goto_1aa
    add-int/lit8 v13, v27, 0x1

    move/from16 v1, v19

    move/from16 v3, v24

    move/from16 v10, v25

    move/from16 v12, v26

    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_13f

    :cond_1b7
    move/from16 v19, v1

    move/from16 v24, v3

    const/high16 v23, 0x3f000000    # 0.5f

    if-lez v18, :cond_1ef

    sub-int v3, v24, v18

    const/4 v1, 0x0

    const/4 v15, 0x0

    :goto_1c3
    if-ge v1, v7, :cond_1f1

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/p;

    iget-object v10, v2, Lb0/p;->b:La0/h;

    iget v10, v10, La0/h;->i0:I

    const/16 v12, 0x8

    if-ne v10, v12, :cond_1d4

    goto :goto_1ec

    :cond_1d4
    if-lez v1, :cond_1dd

    if-lt v1, v8, :cond_1dd

    iget-object v10, v2, Lb0/p;->h:Lb0/f;

    iget v10, v10, Lb0/f;->f:I

    add-int/2addr v15, v10

    :cond_1dd
    iget-object v10, v2, Lb0/p;->e:Lb0/g;

    iget v10, v10, Lb0/f;->g:I

    add-int/2addr v15, v10

    if-ge v1, v11, :cond_1ec

    if-ge v1, v9, :cond_1ec

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget v2, v2, Lb0/f;->f:I

    neg-int v2, v2

    add-int/2addr v15, v2

    :cond_1ec
    :goto_1ec
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c3

    :cond_1ef
    move/from16 v3, v24

    :cond_1f1
    iget v1, v0, Lb0/c;->l:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1fc

    if-nez v18, :cond_1fc

    const/4 v1, 0x0

    iput v1, v0, Lb0/c;->l:I

    goto :goto_206

    :cond_1fc
    const/4 v1, 0x0

    goto :goto_206

    :cond_1fe
    move/from16 v19, v1

    move/from16 v24, v3

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/high16 v23, 0x3f000000    # 0.5f

    :goto_206
    if-le v15, v4, :cond_20a

    iput v2, v0, Lb0/c;->l:I

    :cond_20a
    if-lez v5, :cond_212

    if-nez v3, :cond_212

    if-ne v8, v9, :cond_212

    iput v2, v0, Lb0/c;->l:I

    :cond_212
    iget v2, v0, Lb0/c;->l:I

    const/4 v10, 0x1

    if-ne v2, v10, :cond_2a6

    if-le v5, v10, :cond_21d

    sub-int/2addr v4, v15

    sub-int/2addr v5, v10

    div-int/2addr v4, v5

    goto :goto_226

    :cond_21d
    if-ne v5, v10, :cond_225

    sub-int/2addr v4, v15

    const/16 v17, 0x2

    div-int/lit8 v4, v4, 0x2

    goto :goto_226

    :cond_225
    const/4 v4, 0x0

    :goto_226
    if-lez v3, :cond_229

    const/4 v4, 0x0

    :cond_229
    move/from16 v1, v19

    const/4 v5, 0x0

    :goto_22c
    if-ge v5, v7, :cond_3ba

    if-eqz v21, :cond_235

    add-int/lit8 v2, v5, 0x1

    sub-int v2, v7, v2

    goto :goto_236

    :cond_235
    move v2, v5

    :goto_236
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/p;

    iget-object v3, v2, Lb0/p;->b:La0/h;

    iget-object v10, v2, Lb0/p;->i:Lb0/f;

    iget-object v12, v2, Lb0/p;->h:Lb0/f;

    iget v3, v3, La0/h;->i0:I

    const/16 v13, 0x8

    if-ne v3, v13, :cond_24f

    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    goto :goto_2a3

    :cond_24f
    if-lez v5, :cond_256

    if-eqz v21, :cond_255

    sub-int/2addr v1, v4

    goto :goto_256

    :cond_255
    add-int/2addr v1, v4

    :cond_256
    :goto_256
    if-lez v5, :cond_263

    if-lt v5, v8, :cond_263

    if-eqz v21, :cond_260

    iget v3, v12, Lb0/f;->f:I

    sub-int/2addr v1, v3

    goto :goto_263

    :cond_260
    iget v3, v12, Lb0/f;->f:I

    add-int/2addr v1, v3

    :cond_263
    :goto_263
    if-eqz v21, :cond_269

    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    goto :goto_26c

    :cond_269
    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    :goto_26c
    iget-object v3, v2, Lb0/p;->e:Lb0/g;

    iget v13, v3, Lb0/f;->g:I

    iget-object v15, v2, Lb0/p;->d:La0/h$a;

    if-ne v15, v14, :cond_27e

    iget v15, v2, Lb0/p;->a:I

    move/from16 v16, v1

    const/4 v1, 0x1

    if-ne v15, v1, :cond_280

    iget v13, v3, Lb0/g;->m:I

    goto :goto_280

    :cond_27e
    move/from16 v16, v1

    :cond_280
    :goto_280
    if-eqz v21, :cond_285

    sub-int v1, v16, v13

    goto :goto_287

    :cond_285
    add-int v1, v16, v13

    :goto_287
    if-eqz v21, :cond_28e

    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    :goto_28c
    const/4 v13, 0x1

    goto :goto_292

    :cond_28e
    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    goto :goto_28c

    :goto_292
    iput-boolean v13, v2, Lb0/p;->g:Z

    if-ge v5, v11, :cond_2a3

    if-ge v5, v9, :cond_2a3

    if-eqz v21, :cond_29f

    iget v2, v10, Lb0/f;->f:I

    neg-int v2, v2

    sub-int/2addr v1, v2

    goto :goto_2a3

    :cond_29f
    iget v2, v10, Lb0/f;->f:I

    neg-int v2, v2

    add-int/2addr v1, v2

    :cond_2a3
    :goto_2a3
    add-int/lit8 v5, v5, 0x1

    goto :goto_22c

    :cond_2a6
    if-nez v2, :cond_325

    sub-int/2addr v4, v15

    const/16 v22, 0x1

    add-int/lit8 v5, v5, 0x1

    div-int/2addr v4, v5

    if-lez v3, :cond_2b1

    const/4 v4, 0x0

    :cond_2b1
    move/from16 v1, v19

    const/4 v5, 0x0

    :goto_2b4
    if-ge v5, v7, :cond_3ba

    if-eqz v21, :cond_2bd

    add-int/lit8 v2, v5, 0x1

    sub-int v2, v7, v2

    goto :goto_2be

    :cond_2bd
    move v2, v5

    :goto_2be
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/p;

    iget-object v3, v2, Lb0/p;->b:La0/h;

    iget-object v10, v2, Lb0/p;->i:Lb0/f;

    iget-object v12, v2, Lb0/p;->h:Lb0/f;

    iget v3, v3, La0/h;->i0:I

    const/16 v13, 0x8

    if-ne v3, v13, :cond_2d7

    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    goto :goto_322

    :cond_2d7
    if-eqz v21, :cond_2db

    sub-int/2addr v1, v4

    goto :goto_2dc

    :cond_2db
    add-int/2addr v1, v4

    :goto_2dc
    if-lez v5, :cond_2e9

    if-lt v5, v8, :cond_2e9

    if-eqz v21, :cond_2e6

    iget v3, v12, Lb0/f;->f:I

    sub-int/2addr v1, v3

    goto :goto_2e9

    :cond_2e6
    iget v3, v12, Lb0/f;->f:I

    add-int/2addr v1, v3

    :cond_2e9
    :goto_2e9
    if-eqz v21, :cond_2ef

    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    goto :goto_2f2

    :cond_2ef
    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    :goto_2f2
    iget-object v3, v2, Lb0/p;->e:Lb0/g;

    iget v13, v3, Lb0/f;->g:I

    iget-object v15, v2, Lb0/p;->d:La0/h$a;

    if-ne v15, v14, :cond_305

    iget v2, v2, Lb0/p;->a:I

    const/4 v15, 0x1

    if-ne v2, v15, :cond_305

    iget v2, v3, Lb0/g;->m:I

    invoke-static {v13, v2}, Ljava/lang/Math;->min(II)I

    move-result v13

    :cond_305
    if-eqz v21, :cond_309

    sub-int/2addr v1, v13

    goto :goto_30a

    :cond_309
    add-int/2addr v1, v13

    :goto_30a
    if-eqz v21, :cond_310

    invoke-virtual {v12, v1}, Lb0/f;->d(I)V

    goto :goto_313

    :cond_310
    invoke-virtual {v10, v1}, Lb0/f;->d(I)V

    :goto_313
    if-ge v5, v11, :cond_322

    if-ge v5, v9, :cond_322

    if-eqz v21, :cond_31e

    iget v2, v10, Lb0/f;->f:I

    neg-int v2, v2

    sub-int/2addr v1, v2

    goto :goto_322

    :cond_31e
    iget v2, v10, Lb0/f;->f:I

    neg-int v2, v2

    add-int/2addr v1, v2

    :cond_322
    :goto_322
    add-int/lit8 v5, v5, 0x1

    goto :goto_2b4

    :cond_325
    const/4 v5, 0x2

    if-ne v2, v5, :cond_3ba

    iget v2, v0, Lb0/p;->f:I

    if-nez v2, :cond_331

    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget v2, v2, La0/h;->f0:F

    goto :goto_335

    :cond_331
    iget-object v2, v0, Lb0/p;->b:La0/h;

    iget v2, v2, La0/h;->g0:F

    :goto_335
    if-eqz v21, :cond_33b

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v2, v5, v2

    :cond_33b
    sub-int/2addr v4, v15

    int-to-float v4, v4

    mul-float v4, v4, v2

    add-float v4, v4, v23

    float-to-int v2, v4

    if-ltz v2, :cond_346

    if-lez v3, :cond_347

    :cond_346
    const/4 v2, 0x0

    :cond_347
    if-eqz v21, :cond_34c

    sub-int v2, v19, v2

    goto :goto_34e

    :cond_34c
    add-int v2, v19, v2

    :goto_34e
    const/4 v5, 0x0

    :goto_34f
    if-ge v5, v7, :cond_3ba

    if-eqz v21, :cond_358

    add-int/lit8 v1, v5, 0x1

    sub-int v1, v7, v1

    goto :goto_359

    :cond_358
    move v1, v5

    :goto_359
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/p;

    iget-object v3, v1, Lb0/p;->b:La0/h;

    iget-object v4, v1, Lb0/p;->i:Lb0/f;

    iget-object v10, v1, Lb0/p;->h:Lb0/f;

    iget v3, v3, La0/h;->i0:I

    const/16 v12, 0x8

    if-ne v3, v12, :cond_373

    invoke-virtual {v10, v2}, Lb0/f;->d(I)V

    invoke-virtual {v4, v2}, Lb0/f;->d(I)V

    const/4 v15, 0x1

    goto :goto_3b7

    :cond_373
    if-lez v5, :cond_380

    if-lt v5, v8, :cond_380

    if-eqz v21, :cond_37d

    iget v3, v10, Lb0/f;->f:I

    sub-int/2addr v2, v3

    goto :goto_380

    :cond_37d
    iget v3, v10, Lb0/f;->f:I

    add-int/2addr v2, v3

    :cond_380
    :goto_380
    if-eqz v21, :cond_386

    invoke-virtual {v4, v2}, Lb0/f;->d(I)V

    goto :goto_389

    :cond_386
    invoke-virtual {v10, v2}, Lb0/f;->d(I)V

    :goto_389
    iget-object v3, v1, Lb0/p;->e:Lb0/g;

    iget v13, v3, Lb0/f;->g:I

    iget-object v15, v1, Lb0/p;->d:La0/h$a;

    if-ne v15, v14, :cond_399

    iget v1, v1, Lb0/p;->a:I

    const/4 v15, 0x1

    if-ne v1, v15, :cond_39a

    iget v13, v3, Lb0/g;->m:I

    goto :goto_39a

    :cond_399
    const/4 v15, 0x1

    :cond_39a
    :goto_39a
    if-eqz v21, :cond_39e

    sub-int/2addr v2, v13

    goto :goto_39f

    :cond_39e
    add-int/2addr v2, v13

    :goto_39f
    if-eqz v21, :cond_3a5

    invoke-virtual {v10, v2}, Lb0/f;->d(I)V

    goto :goto_3a8

    :cond_3a5
    invoke-virtual {v4, v2}, Lb0/f;->d(I)V

    :goto_3a8
    if-ge v5, v11, :cond_3b7

    if-ge v5, v9, :cond_3b7

    if-eqz v21, :cond_3b3

    iget v1, v4, Lb0/f;->f:I

    neg-int v1, v1

    sub-int/2addr v2, v1

    goto :goto_3b7

    :cond_3b3
    iget v1, v4, Lb0/f;->f:I

    neg-int v1, v1

    add-int/2addr v2, v1

    :cond_3b7
    :goto_3b7
    add-int/lit8 v5, v5, 0x1

    goto :goto_34f

    :cond_3ba
    :goto_3ba
    return-void
.end method

.method public final d()V
    .registers 8

    iget-object v0, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_16

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lb0/p;

    invoke-virtual {v4}, Lb0/p;->d()V

    goto :goto_8

    :cond_16
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ge v1, v3, :cond_1e

    return-void

    :cond_1e
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/p;

    iget-object v4, v4, Lb0/p;->b:La0/h;

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/p;

    iget-object v0, v0, Lb0/p;->b:La0/h;

    iget v1, p0, Lb0/p;->f:I

    iget-object v5, p0, Lb0/p;->i:Lb0/f;

    iget-object v6, p0, Lb0/p;->h:Lb0/f;

    if-nez v1, :cond_6f

    iget-object v1, v4, La0/h;->J:La0/e;

    iget-object v0, v0, La0/h;->L:La0/e;

    invoke-static {v1, v2}, Lb0/p;->i(La0/e;I)Lb0/f;

    move-result-object v3

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    invoke-virtual {p0}, Lb0/c;->m()La0/h;

    move-result-object v4

    if-eqz v4, :cond_4f

    iget-object v1, v4, La0/h;->J:La0/e;

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    :cond_4f
    if-eqz v3, :cond_54

    invoke-static {v6, v3, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_54
    invoke-static {v0, v2}, Lb0/p;->i(La0/e;I)Lb0/f;

    move-result-object v1

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    invoke-virtual {p0}, Lb0/c;->n()La0/h;

    move-result-object v2

    if-eqz v2, :cond_68

    iget-object v0, v2, La0/h;->L:La0/e;

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    :cond_68
    if-eqz v1, :cond_a6

    neg-int v0, v0

    invoke-static {v5, v1, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    goto :goto_a6

    :cond_6f
    iget-object v1, v4, La0/h;->K:La0/e;

    iget-object v0, v0, La0/h;->M:La0/e;

    invoke-static {v1, v3}, Lb0/p;->i(La0/e;I)Lb0/f;

    move-result-object v2

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    invoke-virtual {p0}, Lb0/c;->m()La0/h;

    move-result-object v4

    if-eqz v4, :cond_87

    iget-object v1, v4, La0/h;->K:La0/e;

    invoke-virtual {v1}, La0/e;->e()I

    move-result v1

    :cond_87
    if-eqz v2, :cond_8c

    invoke-static {v6, v2, v1}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_8c
    invoke-static {v0, v3}, Lb0/p;->i(La0/e;I)Lb0/f;

    move-result-object v1

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    invoke-virtual {p0}, Lb0/c;->n()La0/h;

    move-result-object v2

    if-eqz v2, :cond_a0

    iget-object v0, v2, La0/h;->M:La0/e;

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    :cond_a0
    if-eqz v1, :cond_a6

    neg-int v0, v0

    invoke-static {v5, v1, v0}, Lb0/p;->b(Lb0/f;Lb0/f;I)V

    :cond_a6
    :goto_a6
    iput-object p0, v6, Lb0/f;->a:Lb0/p;

    iput-object p0, v5, Lb0/f;->a:Lb0/p;

    return-void
.end method

.method public final e()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_15

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/p;

    invoke-virtual {v1}, Lb0/p;->e()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public final f()V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, Lb0/p;->c:Lb0/m;

    iget-object v0, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_18

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lb0/p;

    invoke-virtual {v3}, Lb0/p;->f()V

    goto :goto_a

    :cond_18
    return-void
.end method

.method public final j()J
    .registers 9

    iget-object v0, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v1, :cond_25

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb0/p;

    iget-object v6, v5, Lb0/p;->h:Lb0/f;

    iget v6, v6, Lb0/f;->f:I

    int-to-long v6, v6

    add-long/2addr v2, v6

    invoke-virtual {v5}, Lb0/p;->j()J

    move-result-wide v6

    add-long/2addr v6, v2

    iget-object v2, v5, Lb0/p;->i:Lb0/f;

    iget v2, v2, Lb0/f;->f:I

    int-to-long v2, v2

    add-long/2addr v2, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_25
    return-wide v2
.end method

.method public final k()Z
    .registers 6

    iget-object v0, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_1a

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb0/p;

    invoke-virtual {v4}, Lb0/p;->k()Z

    move-result v4

    if-nez v4, :cond_17

    return v2

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1a
    const/4 v0, 0x1

    return v0
.end method

.method public final m()La0/h;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1b

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/p;

    iget-object v1, v1, Lb0/p;->b:La0/h;

    iget v2, v1, La0/h;->i0:I

    const/16 v3, 0x8

    if-eq v2, v3, :cond_18

    return-object v1

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    const/4 v0, 0x0

    return-object v0
.end method

.method public final n()La0/h;
    .registers 6

    iget-object v0, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_8
    if-ltz v1, :cond_1c

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/p;

    iget-object v2, v2, Lb0/p;->b:La0/h;

    iget v3, v2, La0/h;->i0:I

    const/16 v4, 0x8

    if-eq v3, v4, :cond_19

    return-object v2

    :cond_19
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ChainRun "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lb0/p;->f:I

    if-nez v1, :cond_e

    const-string v1, "horizontal : "

    goto :goto_10

    :cond_e
    const-string v1, "vertical : "

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lb0/c;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_32

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lb0/p;

    const-string v5, "<"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "> "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    :cond_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
