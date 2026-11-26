###### Class a0.j (a0.j)
.class public final La0/j;
.super La0/o;


# instance fields
.field public E0:I

.field public F0:I

.field public G0:I

.field public H0:I

.field public I0:I

.field public J0:I

.field public K0:F

.field public L0:F

.field public M0:F

.field public N0:F

.field public O0:F

.field public P0:F

.field public Q0:I

.field public R0:I

.field public S0:I

.field public T0:I

.field public U0:I

.field public V0:I

.field public W0:I

.field public final X0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "La0/j$a;",
            ">;"
        }
    .end annotation
.end field

.field public Y0:[La0/h;

.field public Z0:[La0/h;

.field public a1:[I

.field public b1:[La0/h;

.field public c1:I


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, La0/o;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, La0/j;->E0:I

    iput v0, p0, La0/j;->F0:I

    iput v0, p0, La0/j;->G0:I

    iput v0, p0, La0/j;->H0:I

    iput v0, p0, La0/j;->I0:I

    iput v0, p0, La0/j;->J0:I

    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, p0, La0/j;->K0:F

    iput v1, p0, La0/j;->L0:F

    iput v1, p0, La0/j;->M0:F

    iput v1, p0, La0/j;->N0:F

    iput v1, p0, La0/j;->O0:F

    iput v1, p0, La0/j;->P0:F

    const/4 v1, 0x0

    iput v1, p0, La0/j;->Q0:I

    iput v1, p0, La0/j;->R0:I

    const/4 v2, 0x2

    iput v2, p0, La0/j;->S0:I

    iput v2, p0, La0/j;->T0:I

    iput v1, p0, La0/j;->U0:I

    iput v0, p0, La0/j;->V0:I

    iput v1, p0, La0/j;->W0:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La0/j;->X0:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, La0/j;->Y0:[La0/h;

    iput-object v0, p0, La0/j;->Z0:[La0/h;

    iput-object v0, p0, La0/j;->a1:[I

    iput v1, p0, La0/j;->c1:I

    return-void
.end method


# virtual methods
.method public final T(IIII)V
    .registers 43

    move-object/from16 v1, p0

    move/from16 v8, p1

    iget v0, v1, La0/l;->s0:I

    sget-object v12, La0/h$a;->c:La0/h$a;

    sget-object v13, La0/h$a;->b:La0/h$a;

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-lez v0, :cond_77

    iget-object v0, v1, La0/h;->V:La0/h;

    if-eqz v0, :cond_17

    check-cast v0, La0/i;

    iget-object v0, v0, La0/i;->v0:Lb0/b$b;

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    if-nez v0, :cond_21

    iput v15, v1, La0/o;->A0:I

    iput v15, v1, La0/o;->B0:I

    iput-boolean v15, v1, La0/o;->z0:Z

    return-void

    :cond_21
    const/4 v3, 0x0

    :goto_22
    iget v4, v1, La0/l;->s0:I

    if-ge v3, v4, :cond_77

    iget-object v4, v1, La0/l;->r0:[La0/h;

    aget-object v4, v4, v3

    if-nez v4, :cond_2d

    goto :goto_74

    :cond_2d
    instance-of v5, v4, La0/k;

    if-eqz v5, :cond_32

    goto :goto_74

    :cond_32
    invoke-virtual {v4, v15}, La0/h;->j(I)La0/h$a;

    move-result-object v5

    invoke-virtual {v4, v14}, La0/h;->j(I)La0/h$a;

    move-result-object v6

    if-ne v5, v12, :cond_47

    iget v7, v4, La0/h;->r:I

    if-eq v7, v14, :cond_47

    if-ne v6, v12, :cond_47

    iget v7, v4, La0/h;->s:I

    if-eq v7, v14, :cond_47

    goto :goto_74

    :cond_47
    if-ne v5, v12, :cond_4a

    move-object v5, v13

    :cond_4a
    if-ne v6, v12, :cond_4d

    move-object v6, v13

    :cond_4d
    iget-object v7, v1, La0/o;->C0:Lb0/b$a;

    iput-object v5, v7, Lb0/b$a;->a:La0/h$a;

    iput-object v6, v7, Lb0/b$a;->b:La0/h$a;

    invoke-virtual {v4}, La0/h;->q()I

    move-result v5

    iput v5, v7, Lb0/b$a;->c:I

    invoke-virtual {v4}, La0/h;->k()I

    move-result v5

    iput v5, v7, Lb0/b$a;->d:I

    move-object v5, v0

    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {v5, v4, v7}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget v5, v7, Lb0/b$a;->e:I

    invoke-virtual {v4, v5}, La0/h;->O(I)V

    iget v5, v7, Lb0/b$a;->f:I

    invoke-virtual {v4, v5}, La0/h;->L(I)V

    iget v5, v7, Lb0/b$a;->g:I

    invoke-virtual {v4, v5}, La0/h;->I(I)V

    :goto_74
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_77
    iget v0, v1, La0/o;->x0:I

    iget v3, v1, La0/o;->y0:I

    iget v4, v1, La0/o;->t0:I

    iget v5, v1, La0/o;->u0:I

    const/4 v6, 0x2

    new-array v7, v6, [I

    sub-int v16, p2, v0

    sub-int v16, v16, v3

    iget v2, v1, La0/j;->W0:I

    if-ne v2, v14, :cond_8e

    sub-int v16, p4, v4

    sub-int v16, v16, v5

    :cond_8e
    move/from16 v28, v16

    const/4 v6, -0x1

    if-nez v2, :cond_a0

    iget v2, v1, La0/j;->E0:I

    if-ne v2, v6, :cond_99

    iput v15, v1, La0/j;->E0:I

    :cond_99
    iget v2, v1, La0/j;->F0:I

    if-ne v2, v6, :cond_ac

    iput v15, v1, La0/j;->F0:I

    goto :goto_ac

    :cond_a0
    iget v2, v1, La0/j;->E0:I

    if-ne v2, v6, :cond_a6

    iput v15, v1, La0/j;->E0:I

    :cond_a6
    iget v2, v1, La0/j;->F0:I

    if-ne v2, v6, :cond_ac

    iput v15, v1, La0/j;->F0:I

    :cond_ac
    :goto_ac
    iget-object v2, v1, La0/l;->r0:[La0/h;

    const/4 v6, 0x0

    const/16 v18, 0x0

    const/16 v29, 0x0

    :goto_b3
    iget v15, v1, La0/l;->s0:I

    const/16 v14, 0x8

    if-ge v6, v15, :cond_c7

    iget-object v15, v1, La0/l;->r0:[La0/h;

    aget-object v15, v15, v6

    iget v15, v15, La0/h;->i0:I

    if-ne v15, v14, :cond_c3

    add-int/lit8 v18, v18, 0x1

    :cond_c3
    add-int/lit8 v6, v6, 0x1

    const/4 v14, 0x1

    goto :goto_b3

    :cond_c7
    if-lez v18, :cond_f3

    sub-int v15, v15, v18

    new-array v2, v15, [La0/h;

    const/4 v6, 0x0

    const/4 v15, 0x0

    :goto_cf
    iget v14, v1, La0/l;->s0:I

    if-ge v6, v14, :cond_ec

    iget-object v14, v1, La0/l;->r0:[La0/h;

    aget-object v14, v14, v6

    move/from16 v19, v0

    iget v0, v14, La0/h;->i0:I

    move-object/from16 v20, v2

    const/16 v2, 0x8

    if-eq v0, v2, :cond_e5

    aput-object v14, v20, v15

    add-int/lit8 v15, v15, 0x1

    :cond_e5
    add-int/lit8 v6, v6, 0x1

    move/from16 v0, v19

    move-object/from16 v2, v20

    goto :goto_cf

    :cond_ec
    move-object/from16 v20, v2

    move-object/from16 v14, v20

    :goto_f0
    move/from16 v19, v0

    goto :goto_f5

    :cond_f3
    move-object v14, v2

    goto :goto_f0

    :goto_f5
    iput-object v14, v1, La0/j;->b1:[La0/h;

    iput v15, v1, La0/j;->c1:I

    iget v0, v1, La0/j;->U0:I

    iget-object v2, v1, La0/j;->X0:Ljava/util/ArrayList;

    if-eqz v0, :cond_60d

    iget-object v6, v1, La0/h;->U:[La0/h$a;

    iget-object v11, v1, La0/h;->K:La0/e;

    move-object/from16 v18, v11

    iget-object v11, v1, La0/h;->J:La0/e;

    move-object/from16 v20, v11

    iget-object v11, v1, La0/h;->L:La0/e;

    move-object/from16 v31, v11

    iget-object v11, v1, La0/h;->M:La0/e;

    move-object/from16 v21, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_446

    const/4 v2, 0x2

    if-eq v0, v2, :cond_30a

    const/4 v2, 0x3

    if-eq v0, v2, :cond_128

    :goto_11a
    move/from16 v33, v3

    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v36, v7

    move/from16 v32, v19

    :goto_124
    const/16 v30, 0x1

    goto/16 :goto_693

    :cond_128
    iget v2, v1, La0/j;->W0:I

    if-nez v15, :cond_12d

    goto :goto_11a

    :cond_12d
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->clear()V

    new-instance v0, La0/j$a;

    move/from16 v16, v5

    iget-object v5, v1, La0/h;->L:La0/e;

    move-object/from16 v17, v6

    iget-object v6, v1, La0/h;->M:La0/e;

    move/from16 v22, v3

    iget-object v3, v1, La0/h;->J:La0/e;

    move/from16 v23, v4

    iget-object v4, v1, La0/h;->K:La0/e;

    move-object/from16 v36, v7

    move-object/from16 v37, v11

    move/from16 v35, v16

    move/from16 v32, v19

    move-object/from16 v11, v21

    move/from16 v33, v22

    move/from16 v34, v23

    move/from16 v7, v28

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v2, :cond_1c3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_15e
    if-ge v3, v15, :cond_224

    const/16 v30, 0x1

    add-int/lit8 v4, v4, 0x1

    aget-object v10, v14, v3

    invoke-virtual {v1, v10, v7}, La0/j;->W(La0/h;I)I

    move-result v16

    move/from16 v19, v2

    iget-object v2, v10, La0/h;->U:[La0/h$a;

    aget-object v2, v2, v29

    if-ne v2, v12, :cond_174

    add-int/lit8 v5, v5, 0x1

    :cond_174
    move/from16 v21, v5

    if-eq v6, v7, :cond_17f

    iget v2, v1, La0/j;->Q0:I

    add-int/2addr v2, v6

    add-int v2, v2, v16

    if-le v2, v7, :cond_185

    :cond_17f
    iget-object v2, v0, La0/j$a;->b:La0/h;

    if-eqz v2, :cond_185

    const/4 v2, 0x1

    goto :goto_186

    :cond_185
    const/4 v2, 0x0

    :goto_186
    if-nez v2, :cond_191

    if-lez v3, :cond_191

    iget v5, v1, La0/j;->V0:I

    if-lez v5, :cond_191

    if-le v4, v5, :cond_191

    const/4 v2, 0x1

    :cond_191
    if-eqz v2, :cond_1ad

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    move v2, v3

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    move v9, v2

    move/from16 v2, v19

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    iput v9, v0, La0/j$a;->n:I

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v6, v16

    const/4 v4, 0x1

    goto :goto_1bb

    :cond_1ad
    move v9, v3

    move/from16 v2, v19

    if-lez v9, :cond_1b9

    iget v3, v1, La0/j;->Q0:I

    add-int v3, v3, v16

    add-int/2addr v3, v6

    move v6, v3

    goto :goto_1bb

    :cond_1b9
    move/from16 v6, v16

    :goto_1bb
    invoke-virtual {v0, v10}, La0/j$a;->a(La0/h;)V

    add-int/lit8 v3, v9, 0x1

    move/from16 v5, v21

    goto :goto_15e

    :cond_1c3
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    :goto_1c7
    if-ge v9, v15, :cond_223

    const/16 v30, 0x1

    add-int/lit8 v3, v3, 0x1

    aget-object v10, v14, v9

    invoke-virtual {v1, v10, v7}, La0/j;->V(La0/h;I)I

    move-result v16

    iget-object v6, v10, La0/h;->U:[La0/h$a;

    aget-object v6, v6, v30

    if-ne v6, v12, :cond_1db

    add-int/lit8 v4, v4, 0x1

    :cond_1db
    move/from16 v19, v4

    if-eq v5, v7, :cond_1e6

    iget v4, v1, La0/j;->R0:I

    add-int/2addr v4, v5

    add-int v4, v4, v16

    if-le v4, v7, :cond_1ec

    :cond_1e6
    iget-object v4, v0, La0/j$a;->b:La0/h;

    if-eqz v4, :cond_1ec

    const/4 v4, 0x1

    goto :goto_1ed

    :cond_1ec
    const/4 v4, 0x0

    :goto_1ed
    if-nez v4, :cond_1f8

    if-lez v9, :cond_1f8

    iget v6, v1, La0/j;->V0:I

    if-lez v6, :cond_1f8

    if-le v3, v6, :cond_1f8

    const/4 v4, 0x1

    :cond_1f8
    if-eqz v4, :cond_210

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    iput v9, v0, La0/j$a;->n:I

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v5, v16

    const/4 v3, 0x1

    goto :goto_21b

    :cond_210
    if-lez v9, :cond_219

    iget v4, v1, La0/j;->R0:I

    add-int v4, v4, v16

    add-int/2addr v4, v5

    move v5, v4

    goto :goto_21b

    :cond_219
    move/from16 v5, v16

    :goto_21b
    invoke-virtual {v0, v10}, La0/j$a;->a(La0/h;)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v4, v19

    goto :goto_1c7

    :cond_223
    move v5, v4

    :cond_224
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v3, v1, La0/o;->x0:I

    iget v4, v1, La0/o;->t0:I

    iget v6, v1, La0/o;->y0:I

    iget v9, v1, La0/o;->u0:I

    aget-object v10, v17, v29

    if-eq v10, v13, :cond_23d

    const/16 v30, 0x1

    aget-object v10, v17, v30

    if-ne v10, v13, :cond_23b

    goto :goto_23d

    :cond_23b
    const/4 v10, 0x0

    goto :goto_23e

    :cond_23d
    :goto_23d
    const/4 v10, 0x1

    :goto_23e
    if-lez v5, :cond_263

    if-eqz v10, :cond_263

    const/4 v5, 0x0

    :goto_243
    if-ge v5, v0, :cond_263

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La0/j$a;

    if-nez v2, :cond_257

    invoke-virtual {v10}, La0/j$a;->d()I

    move-result v12

    sub-int v12, v7, v12

    invoke-virtual {v10, v12}, La0/j$a;->e(I)V

    goto :goto_260

    :cond_257
    invoke-virtual {v10}, La0/j$a;->c()I

    move-result v12

    sub-int v12, v7, v12

    invoke-virtual {v10, v12}, La0/j$a;->e(I)V

    :goto_260
    add-int/lit8 v5, v5, 0x1

    goto :goto_243

    :cond_263
    move/from16 v24, v3

    move/from16 v25, v4

    move/from16 v26, v6

    move/from16 v27, v9

    move-object/from16 v21, v18

    move-object/from16 v22, v31

    move-object/from16 v23, v37

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_274
    if-ge v3, v0, :cond_302

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/j$a;

    if-nez v2, :cond_2be

    add-int/lit8 v9, v0, -0x1

    if-ge v3, v9, :cond_293

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/j$a;

    iget-object v9, v9, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->K:La0/e;

    move-object/from16 v23, v9

    const/16 v27, 0x0

    goto :goto_299

    :cond_293
    iget v9, v1, La0/o;->u0:I

    move/from16 v27, v9

    move-object/from16 v23, v37

    :goto_299
    iget-object v9, v6, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->M:La0/e;

    move/from16 v19, v2

    move-object/from16 v18, v6

    move/from16 v28, v7

    invoke-virtual/range {v18 .. v28}, La0/j$a;->f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V

    invoke-virtual {v6}, La0/j$a;->d()I

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v6}, La0/j$a;->c()I

    move-result v6

    add-int/2addr v6, v5

    if-lez v3, :cond_2b8

    iget v5, v1, La0/j;->R0:I

    add-int/2addr v6, v5

    :cond_2b8
    move v5, v6

    move-object/from16 v21, v9

    const/16 v25, 0x0

    goto :goto_2fe

    :cond_2be
    add-int/lit8 v9, v0, -0x1

    if-ge v3, v9, :cond_2d3

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/j$a;

    iget-object v9, v9, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->J:La0/e;

    move-object/from16 v22, v9

    const/16 v26, 0x0

    goto :goto_2d9

    :cond_2d3
    iget v9, v1, La0/o;->y0:I

    move/from16 v26, v9

    move-object/from16 v22, v31

    :goto_2d9
    iget-object v9, v6, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->L:La0/e;

    move/from16 v19, v2

    move-object/from16 v18, v6

    move/from16 v28, v7

    invoke-virtual/range {v18 .. v28}, La0/j$a;->f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V

    invoke-virtual/range {v18 .. v18}, La0/j$a;->d()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual/range {v18 .. v18}, La0/j$a;->c()I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-lez v3, :cond_2f8

    iget v5, v1, La0/j;->Q0:I

    add-int/2addr v6, v5

    :cond_2f8
    move v5, v4

    move v4, v6

    move-object/from16 v20, v9

    const/16 v24, 0x0

    :goto_2fe
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_274

    :cond_302
    aput v4, v36, v29

    const/16 v30, 0x1

    aput v5, v36, v30

    goto/16 :goto_124

    :cond_30a
    move/from16 v33, v3

    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v36, v7

    move/from16 v32, v19

    move/from16 v7, v28

    iget v0, v1, La0/j;->W0:I

    if-nez v0, :cond_33f

    iget v2, v1, La0/j;->V0:I

    if-gtz v2, :cond_33d

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_321
    if-ge v2, v15, :cond_33b

    if-lez v2, :cond_328

    iget v5, v1, La0/j;->Q0:I

    add-int/2addr v3, v5

    :cond_328
    aget-object v5, v14, v2

    if-nez v5, :cond_32d

    goto :goto_338

    :cond_32d
    invoke-virtual {v1, v5, v7}, La0/j;->W(La0/h;I)I

    move-result v5

    add-int/2addr v5, v3

    if-le v5, v7, :cond_335

    goto :goto_33b

    :cond_335
    add-int/lit8 v4, v4, 0x1

    move v3, v5

    :goto_338
    add-int/lit8 v2, v2, 0x1

    goto :goto_321

    :cond_33b
    :goto_33b
    const/4 v2, 0x0

    goto :goto_362

    :cond_33d
    move v4, v2

    goto :goto_33b

    :cond_33f
    iget v2, v1, La0/j;->V0:I

    if-gtz v2, :cond_361

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_346
    if-ge v2, v15, :cond_360

    if-lez v2, :cond_34d

    iget v5, v1, La0/j;->R0:I

    add-int/2addr v3, v5

    :cond_34d
    aget-object v5, v14, v2

    if-nez v5, :cond_352

    goto :goto_35d

    :cond_352
    invoke-virtual {v1, v5, v7}, La0/j;->V(La0/h;I)I

    move-result v5

    add-int/2addr v5, v3

    if-le v5, v7, :cond_35a

    goto :goto_360

    :cond_35a
    add-int/lit8 v4, v4, 0x1

    move v3, v5

    :goto_35d
    add-int/lit8 v2, v2, 0x1

    goto :goto_346

    :cond_360
    :goto_360
    move v2, v4

    :cond_361
    const/4 v4, 0x0

    :goto_362
    iget-object v3, v1, La0/j;->a1:[I

    if-nez v3, :cond_36b

    const/4 v3, 0x2

    new-array v3, v3, [I

    iput-object v3, v1, La0/j;->a1:[I

    :cond_36b
    if-nez v2, :cond_370

    const/4 v3, 0x1

    if-eq v0, v3, :cond_374

    :cond_370
    if-nez v4, :cond_376

    if-nez v0, :cond_376

    :cond_374
    const/4 v3, 0x1

    goto :goto_377

    :cond_376
    const/4 v3, 0x0

    :goto_377
    if-nez v3, :cond_43d

    if-nez v0, :cond_385

    int-to-float v2, v15

    int-to-float v5, v4

    div-float/2addr v2, v5

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v2, v5

    goto :goto_38e

    :cond_385
    int-to-float v4, v15

    int-to-float v5, v2

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    :goto_38e
    iget-object v5, v1, La0/j;->Z0:[La0/h;

    if-eqz v5, :cond_395

    array-length v6, v5

    if-ge v6, v4, :cond_397

    :cond_395
    const/4 v6, 0x0

    goto :goto_39c

    :cond_397
    const/4 v6, 0x0

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3a0

    :goto_39c
    new-array v5, v4, [La0/h;

    iput-object v5, v1, La0/j;->Z0:[La0/h;

    :goto_3a0
    iget-object v5, v1, La0/j;->Y0:[La0/h;

    if-eqz v5, :cond_3ac

    array-length v9, v5

    if-ge v9, v2, :cond_3a8

    goto :goto_3ac

    :cond_3a8
    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3b0

    :cond_3ac
    :goto_3ac
    new-array v5, v2, [La0/h;

    iput-object v5, v1, La0/j;->Y0:[La0/h;

    :goto_3b0
    const/4 v5, 0x0

    :goto_3b1
    if-ge v5, v4, :cond_3f6

    const/4 v6, 0x0

    :goto_3b4
    if-ge v6, v2, :cond_3f3

    mul-int v9, v6, v4

    add-int/2addr v9, v5

    const/4 v10, 0x1

    if-ne v0, v10, :cond_3bf

    mul-int v9, v5, v2

    add-int/2addr v9, v6

    :cond_3bf
    array-length v10, v14

    if-lt v9, v10, :cond_3c3

    goto :goto_3f0

    :cond_3c3
    aget-object v9, v14, v9

    if-nez v9, :cond_3c8

    goto :goto_3f0

    :cond_3c8
    invoke-virtual {v1, v9, v7}, La0/j;->W(La0/h;I)I

    move-result v10

    iget-object v11, v1, La0/j;->Z0:[La0/h;

    aget-object v11, v11, v5

    if-eqz v11, :cond_3d8

    invoke-virtual {v11}, La0/h;->q()I

    move-result v11

    if-ge v11, v10, :cond_3dc

    :cond_3d8
    iget-object v10, v1, La0/j;->Z0:[La0/h;

    aput-object v9, v10, v5

    :cond_3dc
    invoke-virtual {v1, v9, v7}, La0/j;->V(La0/h;I)I

    move-result v10

    iget-object v11, v1, La0/j;->Y0:[La0/h;

    aget-object v11, v11, v6

    if-eqz v11, :cond_3ec

    invoke-virtual {v11}, La0/h;->k()I

    move-result v11

    if-ge v11, v10, :cond_3f0

    :cond_3ec
    iget-object v10, v1, La0/j;->Y0:[La0/h;

    aput-object v9, v10, v6

    :cond_3f0
    :goto_3f0
    add-int/lit8 v6, v6, 0x1

    goto :goto_3b4

    :cond_3f3
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b1

    :cond_3f6
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_3f8
    if-ge v5, v4, :cond_40e

    iget-object v9, v1, La0/j;->Z0:[La0/h;

    aget-object v9, v9, v5

    if-eqz v9, :cond_40b

    if-lez v5, :cond_405

    iget v10, v1, La0/j;->Q0:I

    add-int/2addr v6, v10

    :cond_405
    invoke-virtual {v1, v9, v7}, La0/j;->W(La0/h;I)I

    move-result v9

    add-int/2addr v9, v6

    move v6, v9

    :cond_40b
    add-int/lit8 v5, v5, 0x1

    goto :goto_3f8

    :cond_40e
    const/4 v5, 0x0

    const/4 v9, 0x0

    :goto_410
    if-ge v5, v2, :cond_426

    iget-object v10, v1, La0/j;->Y0:[La0/h;

    aget-object v10, v10, v5

    if-eqz v10, :cond_423

    if-lez v5, :cond_41d

    iget v11, v1, La0/j;->R0:I

    add-int/2addr v9, v11

    :cond_41d
    invoke-virtual {v1, v10, v7}, La0/j;->V(La0/h;I)I

    move-result v10

    add-int/2addr v10, v9

    move v9, v10

    :cond_423
    add-int/lit8 v5, v5, 0x1

    goto :goto_410

    :cond_426
    aput v6, v36, v29

    const/4 v10, 0x1

    aput v9, v36, v10

    if-nez v0, :cond_435

    if-le v6, v7, :cond_374

    if-le v4, v10, :cond_374

    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_377

    :cond_435
    if-le v9, v7, :cond_374

    if-le v2, v10, :cond_374

    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_377

    :cond_43d
    const/4 v10, 0x1

    iget-object v0, v1, La0/j;->a1:[I

    aput v4, v0, v29

    aput v2, v0, v10

    goto/16 :goto_124

    :cond_446
    move/from16 v33, v3

    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v17, v6

    move-object/from16 v36, v7

    move-object/from16 v37, v11

    move/from16 v32, v19

    move-object/from16 v11, v21

    move/from16 v7, v28

    iget v2, v1, La0/j;->W0:I

    if-nez v15, :cond_45e

    goto/16 :goto_124

    :cond_45e
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v2, :cond_4cc

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_476
    if-ge v9, v15, :cond_527

    aget-object v10, v14, v9

    invoke-virtual {v1, v10, v7}, La0/j;->W(La0/h;I)I

    move-result v16

    iget-object v5, v10, La0/h;->U:[La0/h$a;

    aget-object v5, v5, v29

    if-ne v5, v12, :cond_486

    add-int/lit8 v3, v3, 0x1

    :cond_486
    move/from16 v19, v3

    if-eq v4, v7, :cond_491

    iget v3, v1, La0/j;->Q0:I

    add-int/2addr v3, v4

    add-int v3, v3, v16

    if-le v3, v7, :cond_497

    :cond_491
    iget-object v3, v0, La0/j$a;->b:La0/h;

    if-eqz v3, :cond_497

    const/4 v3, 0x1

    goto :goto_498

    :cond_497
    const/4 v3, 0x0

    :goto_498
    if-nez v3, :cond_4a5

    if-lez v9, :cond_4a5

    iget v5, v1, La0/j;->V0:I

    if-lez v5, :cond_4a5

    rem-int v5, v9, v5

    if-nez v5, :cond_4a5

    const/4 v3, 0x1

    :cond_4a5
    if-eqz v3, :cond_4bc

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    iput v9, v0, La0/j$a;->n:I

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4b9
    move/from16 v4, v16

    goto :goto_4c4

    :cond_4bc
    if-lez v9, :cond_4b9

    iget v3, v1, La0/j;->Q0:I

    add-int v3, v3, v16

    add-int/2addr v3, v4

    move v4, v3

    :goto_4c4
    invoke-virtual {v0, v10}, La0/j$a;->a(La0/h;)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, v19

    goto :goto_476

    :cond_4cc
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_4cf
    if-ge v9, v15, :cond_527

    aget-object v10, v14, v9

    invoke-virtual {v1, v10, v7}, La0/j;->V(La0/h;I)I

    move-result v16

    iget-object v5, v10, La0/h;->U:[La0/h$a;

    const/16 v30, 0x1

    aget-object v5, v5, v30

    if-ne v5, v12, :cond_4e1

    add-int/lit8 v3, v3, 0x1

    :cond_4e1
    move/from16 v19, v3

    if-eq v4, v7, :cond_4ec

    iget v3, v1, La0/j;->R0:I

    add-int/2addr v3, v4

    add-int v3, v3, v16

    if-le v3, v7, :cond_4f2

    :cond_4ec
    iget-object v3, v0, La0/j$a;->b:La0/h;

    if-eqz v3, :cond_4f2

    const/4 v3, 0x1

    goto :goto_4f3

    :cond_4f2
    const/4 v3, 0x0

    :goto_4f3
    if-nez v3, :cond_500

    if-lez v9, :cond_500

    iget v5, v1, La0/j;->V0:I

    if-lez v5, :cond_500

    rem-int v5, v9, v5

    if-nez v5, :cond_500

    const/4 v3, 0x1

    :cond_500
    if-eqz v3, :cond_517

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    iput v9, v0, La0/j$a;->n:I

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_514
    move/from16 v4, v16

    goto :goto_51f

    :cond_517
    if-lez v9, :cond_514

    iget v3, v1, La0/j;->R0:I

    add-int v3, v3, v16

    add-int/2addr v3, v4

    move v4, v3

    :goto_51f
    invoke-virtual {v0, v10}, La0/j$a;->a(La0/h;)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, v19

    goto :goto_4cf

    :cond_527
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v4, v1, La0/o;->x0:I

    iget v5, v1, La0/o;->t0:I

    iget v6, v1, La0/o;->y0:I

    iget v9, v1, La0/o;->u0:I

    aget-object v10, v17, v29

    if-eq v10, v13, :cond_540

    const/16 v30, 0x1

    aget-object v10, v17, v30

    if-ne v10, v13, :cond_53e

    goto :goto_540

    :cond_53e
    const/4 v10, 0x0

    goto :goto_541

    :cond_540
    :goto_540
    const/4 v10, 0x1

    :goto_541
    if-lez v3, :cond_566

    if-eqz v10, :cond_566

    const/4 v3, 0x0

    :goto_546
    if-ge v3, v0, :cond_566

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La0/j$a;

    if-nez v2, :cond_55a

    invoke-virtual {v10}, La0/j$a;->d()I

    move-result v12

    sub-int v12, v7, v12

    invoke-virtual {v10, v12}, La0/j$a;->e(I)V

    goto :goto_563

    :cond_55a
    invoke-virtual {v10}, La0/j$a;->c()I

    move-result v12

    sub-int v12, v7, v12

    invoke-virtual {v10, v12}, La0/j$a;->e(I)V

    :goto_563
    add-int/lit8 v3, v3, 0x1

    goto :goto_546

    :cond_566
    move/from16 v24, v4

    move/from16 v25, v5

    move/from16 v26, v6

    move/from16 v27, v9

    move-object/from16 v21, v18

    move-object/from16 v22, v31

    move-object/from16 v23, v37

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_577
    if-ge v3, v0, :cond_605

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/j$a;

    if-nez v2, :cond_5c1

    add-int/lit8 v9, v0, -0x1

    if-ge v3, v9, :cond_596

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/j$a;

    iget-object v9, v9, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->K:La0/e;

    move-object/from16 v23, v9

    const/16 v27, 0x0

    goto :goto_59c

    :cond_596
    iget v9, v1, La0/o;->u0:I

    move/from16 v27, v9

    move-object/from16 v23, v37

    :goto_59c
    iget-object v9, v6, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->M:La0/e;

    move/from16 v19, v2

    move-object/from16 v18, v6

    move/from16 v28, v7

    invoke-virtual/range {v18 .. v28}, La0/j$a;->f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V

    invoke-virtual {v6}, La0/j$a;->d()I

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v6}, La0/j$a;->c()I

    move-result v6

    add-int/2addr v6, v5

    if-lez v3, :cond_5bb

    iget v5, v1, La0/j;->R0:I

    add-int/2addr v6, v5

    :cond_5bb
    move v5, v6

    move-object/from16 v21, v9

    const/16 v25, 0x0

    goto :goto_601

    :cond_5c1
    add-int/lit8 v9, v0, -0x1

    if-ge v3, v9, :cond_5d6

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/j$a;

    iget-object v9, v9, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->J:La0/e;

    move-object/from16 v22, v9

    const/16 v26, 0x0

    goto :goto_5dc

    :cond_5d6
    iget v9, v1, La0/o;->y0:I

    move/from16 v26, v9

    move-object/from16 v22, v31

    :goto_5dc
    iget-object v9, v6, La0/j$a;->b:La0/h;

    iget-object v9, v9, La0/h;->L:La0/e;

    move/from16 v19, v2

    move-object/from16 v18, v6

    move/from16 v28, v7

    invoke-virtual/range {v18 .. v28}, La0/j$a;->f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V

    invoke-virtual/range {v18 .. v18}, La0/j$a;->d()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual/range {v18 .. v18}, La0/j$a;->c()I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-lez v3, :cond_5fb

    iget v5, v1, La0/j;->Q0:I

    add-int/2addr v6, v5

    :cond_5fb
    move v5, v4

    move v4, v6

    move-object/from16 v20, v9

    const/16 v24, 0x0

    :goto_601
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_577

    :cond_605
    aput v4, v36, v29

    const/16 v30, 0x1

    aput v5, v36, v30

    goto/16 :goto_124

    :cond_60d
    move-object v11, v2

    move/from16 v33, v3

    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v36, v7

    move/from16 v32, v19

    move/from16 v7, v28

    iget v2, v1, La0/j;->W0:I

    if-nez v15, :cond_620

    goto/16 :goto_124

    :cond_620
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_637

    new-instance v0, La0/j$a;

    iget-object v5, v1, La0/h;->L:La0/e;

    iget-object v6, v1, La0/h;->M:La0/e;

    iget-object v3, v1, La0/h;->J:La0/e;

    iget-object v4, v1, La0/h;->K:La0/e;

    invoke-direct/range {v0 .. v7}, La0/j$a;-><init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_678

    :cond_637
    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/j$a;

    iput v0, v3, La0/j$a;->c:I

    const/4 v6, 0x0

    iput-object v6, v3, La0/j$a;->b:La0/h;

    iput v0, v3, La0/j$a;->l:I

    iput v0, v3, La0/j$a;->m:I

    iput v0, v3, La0/j$a;->n:I

    iput v0, v3, La0/j$a;->o:I

    iput v0, v3, La0/j$a;->p:I

    iget v0, v1, La0/o;->x0:I

    iget v4, v1, La0/o;->t0:I

    iget v5, v1, La0/o;->y0:I

    iget v6, v1, La0/o;->u0:I

    iget-object v9, v1, La0/h;->J:La0/e;

    iget-object v10, v1, La0/h;->K:La0/e;

    iget-object v11, v1, La0/h;->L:La0/e;

    iget-object v12, v1, La0/h;->M:La0/e;

    move/from16 v24, v0

    move/from16 v19, v2

    move-object/from16 v18, v3

    move/from16 v25, v4

    move/from16 v26, v5

    move/from16 v27, v6

    move/from16 v28, v7

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    invoke-virtual/range {v18 .. v28}, La0/j$a;->f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V

    move-object/from16 v0, v18

    :goto_678
    const/4 v2, 0x0

    :goto_679
    if-ge v2, v15, :cond_683

    aget-object v3, v14, v2

    invoke-virtual {v0, v3}, La0/j$a;->a(La0/h;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_679

    :cond_683
    invoke-virtual {v0}, La0/j$a;->d()I

    move-result v2

    const/16 v29, 0x0

    aput v2, v36, v29

    invoke-virtual {v0}, La0/j$a;->c()I

    move-result v0

    const/16 v30, 0x1

    aput v0, v36, v30

    :goto_693
    aget v0, v36, v29

    add-int v0, v0, v32

    add-int v0, v0, v33

    aget v2, v36, v30

    add-int v2, v2, v34

    add-int v2, v2, v35

    const/high16 v3, -0x80000000

    const/high16 v4, 0x40000000    # 2.0f

    if-ne v8, v4, :cond_6aa

    move/from16 v0, p2

    :goto_6a7
    move/from16 v10, p3

    goto :goto_6b9

    :cond_6aa
    if-ne v8, v3, :cond_6b3

    move/from16 v9, p2

    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_6a7

    :cond_6b3
    move/from16 v10, p3

    if-nez v8, :cond_6b8

    goto :goto_6b9

    :cond_6b8
    const/4 v0, 0x0

    :goto_6b9
    if-ne v10, v4, :cond_6be

    move/from16 v2, p4

    goto :goto_6cb

    :cond_6be
    if-ne v10, v3, :cond_6c7

    move/from16 v11, p4

    invoke-static {v2, v11}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_6cb

    :cond_6c7
    if-nez v10, :cond_6ca

    goto :goto_6cb

    :cond_6ca
    const/4 v2, 0x0

    :goto_6cb
    iput v0, v1, La0/o;->A0:I

    iput v2, v1, La0/o;->B0:I

    invoke-virtual {v1, v0}, La0/h;->O(I)V

    invoke-virtual {v1, v2}, La0/h;->L(I)V

    iget v0, v1, La0/l;->s0:I

    if-lez v0, :cond_6db

    const/4 v14, 0x1

    goto :goto_6dc

    :cond_6db
    const/4 v14, 0x0

    :goto_6dc
    iput-boolean v14, v1, La0/o;->z0:Z

    return-void
.end method

.method public final V(La0/h;I)I
    .registers 13

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p1, La0/h;->U:[La0/h$a;

    const/4 v2, 0x1

    aget-object v3, v1, v2

    sget-object v4, La0/h$a;->c:La0/h$a;

    if-ne v3, v4, :cond_4a

    iget v3, p1, La0/h;->s:I

    if-nez v3, :cond_12

    return v0

    :cond_12
    const/4 v4, 0x2

    if-ne v3, v4, :cond_31

    iget v3, p1, La0/h;->z:F

    int-to-float p2, p2

    mul-float v3, v3, p2

    float-to-int v9, v3

    invoke-virtual {p1}, La0/h;->k()I

    move-result p2

    if-eq v9, p2, :cond_30

    iput-boolean v2, p1, La0/h;->g:Z

    aget-object v6, v1, v0

    invoke-virtual {p1}, La0/h;->q()I

    move-result v7

    sget-object v8, La0/h$a;->a:La0/h$a;

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v4 .. v9}, La0/o;->U(La0/h;La0/h$a;ILa0/h$a;I)V

    :cond_30
    return v9

    :cond_31
    move-object v5, p1

    if-ne v3, v2, :cond_39

    invoke-virtual {v5}, La0/h;->k()I

    move-result p1

    return p1

    :cond_39
    const/4 p1, 0x3

    if-ne v3, p1, :cond_4b

    invoke-virtual {v5}, La0/h;->q()I

    move-result p1

    int-to-float p1, p1

    iget p2, v5, La0/h;->Y:F

    mul-float p1, p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    return p1

    :cond_4a
    move-object v5, p1

    :cond_4b
    invoke-virtual {v5}, La0/h;->k()I

    move-result p1

    return p1
.end method

.method public final W(La0/h;I)I
    .registers 13

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p1, La0/h;->U:[La0/h$a;

    aget-object v2, v1, v0

    sget-object v3, La0/h$a;->c:La0/h$a;

    if-ne v2, v3, :cond_4a

    iget v2, p1, La0/h;->r:I

    if-nez v2, :cond_11

    return v0

    :cond_11
    const/4 v0, 0x2

    const/4 v3, 0x1

    if-ne v2, v0, :cond_31

    iget v0, p1, La0/h;->w:F

    int-to-float p2, p2

    mul-float v0, v0, p2

    float-to-int v7, v0

    invoke-virtual {p1}, La0/h;->q()I

    move-result p2

    if-eq v7, p2, :cond_30

    iput-boolean v3, p1, La0/h;->g:Z

    aget-object v8, v1, v3

    invoke-virtual {p1}, La0/h;->k()I

    move-result v9

    sget-object v6, La0/h$a;->a:La0/h$a;

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v4 .. v9}, La0/o;->U(La0/h;La0/h$a;ILa0/h$a;I)V

    :cond_30
    return v7

    :cond_31
    move-object v5, p1

    if-ne v2, v3, :cond_39

    invoke-virtual {v5}, La0/h;->q()I

    move-result p1

    return p1

    :cond_39
    const/4 p1, 0x3

    if-ne v2, p1, :cond_4b

    invoke-virtual {v5}, La0/h;->k()I

    move-result p1

    int-to-float p1, p1

    iget p2, v5, La0/h;->Y:F

    mul-float p1, p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    return p1

    :cond_4a
    move-object v5, p1

    :cond_4b
    invoke-virtual {v5}, La0/h;->q()I

    move-result p1

    return p1
.end method

.method public final b(Ly/d;Z)V
    .registers 14

    invoke-super {p0, p1, p2}, La0/h;->b(Ly/d;Z)V

    iget-object p1, p0, La0/h;->V:La0/h;

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-eqz p1, :cond_11

    check-cast p1, La0/i;

    iget-boolean p1, p1, La0/i;->w0:Z

    if-eqz p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    iget v1, p0, La0/j;->U0:I

    iget-object v2, p0, La0/j;->X0:Ljava/util/ArrayList;

    if-eqz v1, :cond_157

    if-eq v1, v0, :cond_13d

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3c

    const/4 v3, 0x3

    if-eq v1, v3, :cond_22

    goto/16 :goto_166

    :cond_22
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_27
    if-ge v3, v1, :cond_166

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/j$a;

    add-int/lit8 v5, v1, -0x1

    if-ne v3, v5, :cond_35

    const/4 v5, 0x1

    goto :goto_36

    :cond_35
    const/4 v5, 0x0

    :goto_36
    invoke-virtual {v4, v3, p1, v5}, La0/j$a;->b(IZZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    :cond_3c
    iget-object v1, p0, La0/j;->a1:[I

    if-eqz v1, :cond_166

    iget-object v1, p0, La0/j;->Z0:[La0/h;

    if-eqz v1, :cond_166

    iget-object v1, p0, La0/j;->Y0:[La0/h;

    if-nez v1, :cond_4a

    goto/16 :goto_166

    :cond_4a
    const/4 v1, 0x0

    :goto_4b
    iget v2, p0, La0/j;->c1:I

    if-ge v1, v2, :cond_59

    iget-object v2, p0, La0/j;->b1:[La0/h;

    aget-object v2, v2, v1

    invoke-virtual {v2}, La0/h;->D()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4b

    :cond_59
    iget-object v1, p0, La0/j;->a1:[I

    aget v2, v1, p2

    aget v1, v1, v0

    iget v3, p0, La0/j;->K0:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_63
    const/16 v6, 0x8

    if-ge v5, v2, :cond_b0

    if-eqz p1, :cond_72

    sub-int v3, v2, v5

    sub-int/2addr v3, v0

    const/high16 v7, 0x3f800000    # 1.0f

    iget v8, p0, La0/j;->K0:F

    sub-float/2addr v7, v8

    goto :goto_74

    :cond_72
    move v7, v3

    move v3, v5

    :goto_74
    iget-object v8, p0, La0/j;->Z0:[La0/h;

    aget-object v3, v8, v3

    if-eqz v3, :cond_ac

    iget-object v8, v3, La0/h;->J:La0/e;

    iget v9, v3, La0/h;->i0:I

    if-ne v9, v6, :cond_81

    goto :goto_ac

    :cond_81
    if-nez v5, :cond_90

    iget-object v6, p0, La0/h;->J:La0/e;

    iget v9, p0, La0/o;->x0:I

    invoke-virtual {v3, v8, v6, v9}, La0/h;->f(La0/e;La0/e;I)V

    iget v6, p0, La0/j;->E0:I

    iput v6, v3, La0/h;->k0:I

    iput v7, v3, La0/h;->f0:F

    :cond_90
    add-int/lit8 v6, v2, -0x1

    if-ne v5, v6, :cond_9d

    iget-object v6, v3, La0/h;->L:La0/e;

    iget-object v9, p0, La0/h;->L:La0/e;

    iget v10, p0, La0/o;->y0:I

    invoke-virtual {v3, v6, v9, v10}, La0/h;->f(La0/e;La0/e;I)V

    :cond_9d
    if-lez v5, :cond_ab

    if-eqz v4, :cond_ab

    iget-object v6, v4, La0/h;->L:La0/e;

    iget v9, p0, La0/j;->Q0:I

    invoke-virtual {v3, v8, v6, v9}, La0/h;->f(La0/e;La0/e;I)V

    invoke-virtual {v4, v6, v8, p2}, La0/h;->f(La0/e;La0/e;I)V

    :cond_ab
    move-object v4, v3

    :cond_ac
    :goto_ac
    add-int/lit8 v5, v5, 0x1

    move v3, v7

    goto :goto_63

    :cond_b0
    const/4 p1, 0x0

    :goto_b1
    if-ge p1, v1, :cond_f0

    iget-object v3, p0, La0/j;->Y0:[La0/h;

    aget-object v3, v3, p1

    if-eqz v3, :cond_ed

    iget-object v5, v3, La0/h;->K:La0/e;

    iget v7, v3, La0/h;->i0:I

    if-ne v7, v6, :cond_c0

    goto :goto_ed

    :cond_c0
    if-nez p1, :cond_d1

    iget-object v7, p0, La0/h;->K:La0/e;

    iget v8, p0, La0/o;->t0:I

    invoke-virtual {v3, v5, v7, v8}, La0/h;->f(La0/e;La0/e;I)V

    iget v7, p0, La0/j;->F0:I

    iput v7, v3, La0/h;->l0:I

    iget v7, p0, La0/j;->L0:F

    iput v7, v3, La0/h;->g0:F

    :cond_d1
    add-int/lit8 v7, v1, -0x1

    if-ne p1, v7, :cond_de

    iget-object v7, v3, La0/h;->M:La0/e;

    iget-object v8, p0, La0/h;->M:La0/e;

    iget v9, p0, La0/o;->u0:I

    invoke-virtual {v3, v7, v8, v9}, La0/h;->f(La0/e;La0/e;I)V

    :cond_de
    if-lez p1, :cond_ec

    if-eqz v4, :cond_ec

    iget-object v7, v4, La0/h;->M:La0/e;

    iget v8, p0, La0/j;->R0:I

    invoke-virtual {v3, v5, v7, v8}, La0/h;->f(La0/e;La0/e;I)V

    invoke-virtual {v4, v7, v5, p2}, La0/h;->f(La0/e;La0/e;I)V

    :cond_ec
    move-object v4, v3

    :cond_ed
    :goto_ed
    add-int/lit8 p1, p1, 0x1

    goto :goto_b1

    :cond_f0
    const/4 p1, 0x0

    :goto_f1
    if-ge p1, v2, :cond_166

    const/4 v3, 0x0

    :goto_f4
    if-ge v3, v1, :cond_13a

    mul-int v4, v3, v2

    add-int/2addr v4, p1

    iget v5, p0, La0/j;->W0:I

    if-ne v5, v0, :cond_100

    mul-int v4, p1, v1

    add-int/2addr v4, v3

    :cond_100
    iget-object v5, p0, La0/j;->b1:[La0/h;

    array-length v7, v5

    if-lt v4, v7, :cond_106

    goto :goto_137

    :cond_106
    aget-object v4, v5, v4

    if-eqz v4, :cond_137

    iget v5, v4, La0/h;->i0:I

    if-ne v5, v6, :cond_10f

    goto :goto_137

    :cond_10f
    iget-object v5, p0, La0/j;->Z0:[La0/h;

    aget-object v5, v5, p1

    iget-object v7, p0, La0/j;->Y0:[La0/h;

    aget-object v7, v7, v3

    if-eq v4, v5, :cond_127

    iget-object v8, v4, La0/h;->J:La0/e;

    iget-object v9, v5, La0/h;->J:La0/e;

    invoke-virtual {v4, v8, v9, p2}, La0/h;->f(La0/e;La0/e;I)V

    iget-object v8, v4, La0/h;->L:La0/e;

    iget-object v5, v5, La0/h;->L:La0/e;

    invoke-virtual {v4, v8, v5, p2}, La0/h;->f(La0/e;La0/e;I)V

    :cond_127
    if-eq v4, v7, :cond_137

    iget-object v5, v4, La0/h;->K:La0/e;

    iget-object v8, v7, La0/h;->K:La0/e;

    invoke-virtual {v4, v5, v8, p2}, La0/h;->f(La0/e;La0/e;I)V

    iget-object v5, v4, La0/h;->M:La0/e;

    iget-object v7, v7, La0/h;->M:La0/e;

    invoke-virtual {v4, v5, v7, p2}, La0/h;->f(La0/e;La0/e;I)V

    :cond_137
    :goto_137
    add-int/lit8 v3, v3, 0x1

    goto :goto_f4

    :cond_13a
    add-int/lit8 p1, p1, 0x1

    goto :goto_f1

    :cond_13d
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_142
    if-ge v3, v1, :cond_166

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/j$a;

    add-int/lit8 v5, v1, -0x1

    if-ne v3, v5, :cond_150

    const/4 v5, 0x1

    goto :goto_151

    :cond_150
    const/4 v5, 0x0

    :goto_151
    invoke-virtual {v4, v3, p1, v5}, La0/j$a;->b(IZZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_142

    :cond_157
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_166

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/j$a;

    invoke-virtual {v1, p2, p1, v0}, La0/j$a;->b(IZZ)V

    :cond_166
    :goto_166
    iput-boolean p2, p0, La0/o;->z0:Z

    return-void
.end method

###### Class a0.j.a (a0.j$a)
.class public final La0/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:La0/h;

.field public c:I

.field public d:La0/e;

.field public e:La0/e;

.field public f:La0/e;

.field public g:La0/e;

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public final synthetic r:La0/j;


# direct methods
.method public constructor <init>(La0/j;ILa0/e;La0/e;La0/e;La0/e;I)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/j$a;->r:La0/j;

    const/4 v0, 0x0

    iput-object v0, p0, La0/j$a;->b:La0/h;

    const/4 v0, 0x0

    iput v0, p0, La0/j$a;->c:I

    iput v0, p0, La0/j$a;->l:I

    iput v0, p0, La0/j$a;->m:I

    iput v0, p0, La0/j$a;->n:I

    iput v0, p0, La0/j$a;->o:I

    iput v0, p0, La0/j$a;->p:I

    iput p2, p0, La0/j$a;->a:I

    iput-object p3, p0, La0/j$a;->d:La0/e;

    iput-object p4, p0, La0/j$a;->e:La0/e;

    iput-object p5, p0, La0/j$a;->f:La0/e;

    iput-object p6, p0, La0/j$a;->g:La0/e;

    iget p2, p1, La0/o;->x0:I

    iput p2, p0, La0/j$a;->h:I

    iget p2, p1, La0/o;->t0:I

    iput p2, p0, La0/j$a;->i:I

    iget p2, p1, La0/o;->y0:I

    iput p2, p0, La0/j$a;->j:I

    iget p1, p1, La0/o;->u0:I

    iput p1, p0, La0/j$a;->k:I

    iput p7, p0, La0/j$a;->q:I

    return-void
.end method


# virtual methods
.method public final a(La0/h;)V
    .registers 10

    iget v0, p0, La0/j$a;->a:I

    const/16 v1, 0x8

    sget-object v2, La0/h$a;->c:La0/h$a;

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, La0/j$a;->r:La0/j;

    if-nez v0, :cond_41

    iget v0, p0, La0/j$a;->q:I

    invoke-virtual {v5, p1, v0}, La0/j;->W(La0/h;I)I

    move-result v0

    iget-object v6, p1, La0/h;->U:[La0/h$a;

    aget-object v6, v6, v4

    if-ne v6, v2, :cond_1e

    iget v0, p0, La0/j$a;->p:I

    add-int/2addr v0, v3

    iput v0, p0, La0/j$a;->p:I

    const/4 v0, 0x0

    :cond_1e
    iget v2, v5, La0/j;->Q0:I

    iget v6, p1, La0/h;->i0:I

    if-ne v6, v1, :cond_25

    goto :goto_26

    :cond_25
    move v4, v2

    :goto_26
    iget v1, p0, La0/j$a;->l:I

    add-int/2addr v0, v4

    add-int/2addr v0, v1

    iput v0, p0, La0/j$a;->l:I

    iget v0, p0, La0/j$a;->q:I

    invoke-virtual {v5, p1, v0}, La0/j;->V(La0/h;I)I

    move-result v0

    iget-object v1, p0, La0/j$a;->b:La0/h;

    if-eqz v1, :cond_3a

    iget v1, p0, La0/j$a;->c:I

    if-ge v1, v0, :cond_75

    :cond_3a
    iput-object p1, p0, La0/j$a;->b:La0/h;

    iput v0, p0, La0/j$a;->c:I

    iput v0, p0, La0/j$a;->m:I

    goto :goto_75

    :cond_41
    iget v0, p0, La0/j$a;->q:I

    invoke-virtual {v5, p1, v0}, La0/j;->W(La0/h;I)I

    move-result v0

    iget v6, p0, La0/j$a;->q:I

    invoke-virtual {v5, p1, v6}, La0/j;->V(La0/h;I)I

    move-result v6

    iget-object v7, p1, La0/h;->U:[La0/h$a;

    aget-object v7, v7, v3

    if-ne v7, v2, :cond_59

    iget v2, p0, La0/j$a;->p:I

    add-int/2addr v2, v3

    iput v2, p0, La0/j$a;->p:I

    const/4 v6, 0x0

    :cond_59
    iget v2, v5, La0/j;->R0:I

    iget v5, p1, La0/h;->i0:I

    if-ne v5, v1, :cond_60

    goto :goto_61

    :cond_60
    move v4, v2

    :goto_61
    iget v1, p0, La0/j$a;->m:I

    add-int/2addr v6, v4

    add-int/2addr v6, v1

    iput v6, p0, La0/j$a;->m:I

    iget-object v1, p0, La0/j$a;->b:La0/h;

    if-eqz v1, :cond_6f

    iget v1, p0, La0/j$a;->c:I

    if-ge v1, v0, :cond_75

    :cond_6f
    iput-object p1, p0, La0/j$a;->b:La0/h;

    iput v0, p0, La0/j$a;->c:I

    iput v0, p0, La0/j$a;->l:I

    :cond_75
    :goto_75
    iget p1, p0, La0/j$a;->o:I

    add-int/2addr p1, v3

    iput p1, p0, La0/j$a;->o:I

    return-void
.end method

.method public final b(IZZ)V
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, La0/j$a;->o:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    iget-object v4, v0, La0/j$a;->r:La0/j;

    if-ge v3, v1, :cond_1e

    iget v5, v0, La0/j$a;->n:I

    add-int/2addr v5, v3

    iget v6, v4, La0/j;->c1:I

    if-lt v5, v6, :cond_12

    goto :goto_1e

    :cond_12
    iget-object v4, v4, La0/j;->b1:[La0/h;

    aget-object v4, v4, v5

    if-eqz v4, :cond_1b

    invoke-virtual {v4}, La0/h;->D()V

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_1e
    :goto_1e
    if-eqz v1, :cond_2e0

    iget-object v3, v0, La0/j$a;->b:La0/h;

    if-nez v3, :cond_26

    goto/16 :goto_2e0

    :cond_26
    if-eqz p3, :cond_2c

    if-nez p1, :cond_2c

    const/4 v5, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v5, 0x0

    :goto_2d
    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_31
    if-ge v7, v1, :cond_53

    if-eqz p2, :cond_39

    add-int/lit8 v10, v1, -0x1

    sub-int/2addr v10, v7

    goto :goto_3a

    :cond_39
    move v10, v7

    :goto_3a
    iget v11, v0, La0/j$a;->n:I

    add-int/2addr v11, v10

    iget v10, v4, La0/j;->c1:I

    if-lt v11, v10, :cond_42

    goto :goto_53

    :cond_42
    iget-object v10, v4, La0/j;->b1:[La0/h;

    aget-object v10, v10, v11

    if-eqz v10, :cond_50

    iget v10, v10, La0/h;->i0:I

    if-nez v10, :cond_50

    if-ne v8, v6, :cond_4f

    move v8, v7

    :cond_4f
    move v9, v7

    :cond_50
    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    :cond_53
    :goto_53
    iget v7, v0, La0/j$a;->a:I

    if-nez v7, :cond_1b4

    iget-object v7, v0, La0/j$a;->b:La0/h;

    iget v11, v4, La0/j;->F0:I

    iput v11, v7, La0/h;->l0:I

    iget-object v11, v7, La0/h;->M:La0/e;

    iget-object v12, v7, La0/h;->K:La0/e;

    iget v13, v0, La0/j$a;->i:I

    if-lez p1, :cond_68

    iget v14, v4, La0/j;->R0:I

    add-int/2addr v13, v14

    :cond_68
    iget-object v14, v0, La0/j$a;->e:La0/e;

    invoke-virtual {v12, v14, v13}, La0/e;->a(La0/e;I)V

    if-eqz p3, :cond_76

    iget-object v13, v0, La0/j$a;->g:La0/e;

    iget v14, v0, La0/j$a;->k:I

    invoke-virtual {v11, v13, v14}, La0/e;->a(La0/e;I)V

    :cond_76
    if-lez p1, :cond_81

    iget-object v13, v0, La0/j$a;->e:La0/e;

    iget-object v13, v13, La0/e;->d:La0/h;

    iget-object v13, v13, La0/h;->M:La0/e;

    invoke-virtual {v13, v12, v2}, La0/e;->a(La0/e;I)V

    :cond_81
    iget v13, v4, La0/j;->T0:I

    const/4 v14, 0x3

    if-ne v13, v14, :cond_a8

    iget-boolean v13, v7, La0/h;->E:Z

    if-nez v13, :cond_a8

    const/4 v13, 0x0

    :goto_8b
    if-ge v13, v1, :cond_a8

    if-eqz p2, :cond_93

    add-int/lit8 v15, v1, -0x1

    sub-int/2addr v15, v13

    goto :goto_94

    :cond_93
    move v15, v13

    :goto_94
    iget v10, v0, La0/j$a;->n:I

    add-int/2addr v10, v15

    iget v15, v4, La0/j;->c1:I

    if-lt v10, v15, :cond_9c

    goto :goto_a8

    :cond_9c
    iget-object v15, v4, La0/j;->b1:[La0/h;

    aget-object v10, v15, v10

    iget-boolean v15, v10, La0/h;->E:Z

    if-eqz v15, :cond_a5

    goto :goto_a9

    :cond_a5
    add-int/lit8 v13, v13, 0x1

    goto :goto_8b

    :cond_a8
    :goto_a8
    move-object v10, v7

    :goto_a9
    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_ab
    if-ge v15, v1, :cond_2e0

    if-eqz p2, :cond_b6

    add-int/lit8 v16, v1, -0x1

    sub-int v16, v16, v15

    :goto_b3
    const/16 v17, 0x1

    goto :goto_b9

    :cond_b6
    move/from16 v16, v15

    goto :goto_b3

    :goto_b9
    iget v3, v0, La0/j$a;->n:I

    add-int v3, v3, v16

    iget v14, v4, La0/j;->c1:I

    if-lt v3, v14, :cond_c3

    goto/16 :goto_2e0

    :cond_c3
    iget-object v14, v4, La0/j;->b1:[La0/h;

    aget-object v3, v14, v3

    if-nez v3, :cond_d2

    move/from16 v20, v1

    move/from16 v18, v5

    move/from16 v19, v9

    const/4 v5, 0x3

    goto/16 :goto_1a7

    :cond_d2
    iget-object v14, v3, La0/h;->M:La0/e;

    iget-object v2, v3, La0/h;->K:La0/e;

    iget-object v6, v3, La0/h;->J:La0/e;

    move/from16 v18, v5

    if-nez v15, :cond_e6

    iget-object v5, v0, La0/j$a;->d:La0/e;

    move/from16 v19, v9

    iget v9, v0, La0/j$a;->h:I

    invoke-virtual {v3, v6, v5, v9}, La0/h;->f(La0/e;La0/e;I)V

    goto :goto_e8

    :cond_e6
    move/from16 v19, v9

    :goto_e8
    if-nez v16, :cond_12a

    iget v5, v4, La0/j;->E0:I

    if-eqz p2, :cond_f7

    const/high16 v16, 0x3f800000    # 1.0f

    iget v9, v4, La0/j;->K0:F

    sub-float v9, v16, v9

    :goto_f4
    move/from16 v20, v5

    goto :goto_fc

    :cond_f7
    const/high16 v16, 0x3f800000    # 1.0f

    iget v9, v4, La0/j;->K0:F

    goto :goto_f4

    :goto_fc
    iget v5, v0, La0/j$a;->n:I

    if-nez v5, :cond_111

    iget v5, v4, La0/j;->G0:I

    move/from16 v21, v9

    const/4 v9, -0x1

    if-eq v5, v9, :cond_113

    if-eqz p2, :cond_10e

    iget v9, v4, La0/j;->M0:F

    :goto_10b
    sub-float v9, v16, v9

    goto :goto_126

    :cond_10e
    iget v9, v4, La0/j;->M0:F

    goto :goto_126

    :cond_111
    move/from16 v21, v9

    :cond_113
    if-eqz p3, :cond_122

    iget v5, v4, La0/j;->I0:I

    const/4 v9, -0x1

    if-eq v5, v9, :cond_122

    if-eqz p2, :cond_11f

    iget v9, v4, La0/j;->O0:F

    goto :goto_10b

    :cond_11f
    iget v9, v4, La0/j;->O0:F

    goto :goto_126

    :cond_122
    move/from16 v5, v20

    move/from16 v9, v21

    :goto_126
    iput v5, v3, La0/h;->k0:I

    iput v9, v3, La0/h;->f0:F

    :cond_12a
    add-int/lit8 v5, v1, -0x1

    if-ne v15, v5, :cond_13a

    iget-object v5, v3, La0/h;->L:La0/e;

    iget-object v9, v0, La0/j$a;->f:La0/e;

    move/from16 v20, v1

    iget v1, v0, La0/j$a;->j:I

    invoke-virtual {v3, v5, v9, v1}, La0/h;->f(La0/e;La0/e;I)V

    goto :goto_13c

    :cond_13a
    move/from16 v20, v1

    :goto_13c
    if-eqz v13, :cond_163

    iget-object v1, v13, La0/h;->L:La0/e;

    iget v5, v4, La0/j;->Q0:I

    invoke-virtual {v6, v1, v5}, La0/e;->a(La0/e;I)V

    if-ne v15, v8, :cond_151

    iget v5, v0, La0/j$a;->h:I

    invoke-virtual {v6}, La0/e;->h()Z

    move-result v9

    if-eqz v9, :cond_151

    iput v5, v6, La0/e;->h:I

    :cond_151
    const/4 v5, 0x0

    invoke-virtual {v1, v6, v5}, La0/e;->a(La0/e;I)V

    add-int/lit8 v9, v19, 0x1

    if-ne v15, v9, :cond_163

    iget v5, v0, La0/j$a;->j:I

    invoke-virtual {v1}, La0/e;->h()Z

    move-result v6

    if-eqz v6, :cond_163

    iput v5, v1, La0/e;->h:I

    :cond_163
    if-eq v3, v7, :cond_1a5

    iget v1, v4, La0/j;->T0:I

    const/4 v5, 0x3

    if-ne v1, v5, :cond_17d

    iget-boolean v6, v10, La0/h;->E:Z

    if-eqz v6, :cond_17d

    if-eq v3, v10, :cond_17d

    iget-boolean v6, v3, La0/h;->E:Z

    if-eqz v6, :cond_17d

    iget-object v1, v3, La0/h;->N:La0/e;

    iget-object v2, v10, La0/h;->N:La0/e;

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6}, La0/e;->a(La0/e;I)V

    goto :goto_1a6

    :cond_17d
    if-eqz v1, :cond_1a0

    const/4 v6, 0x1

    if-eq v1, v6, :cond_19b

    if-eqz v18, :cond_193

    iget-object v1, v0, La0/j$a;->e:La0/e;

    iget v6, v0, La0/j$a;->i:I

    invoke-virtual {v2, v1, v6}, La0/e;->a(La0/e;I)V

    iget-object v1, v0, La0/j$a;->g:La0/e;

    iget v2, v0, La0/j$a;->k:I

    invoke-virtual {v14, v1, v2}, La0/e;->a(La0/e;I)V

    goto :goto_1a6

    :cond_193
    const/4 v6, 0x0

    invoke-virtual {v2, v12, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {v14, v11, v6}, La0/e;->a(La0/e;I)V

    goto :goto_1a6

    :cond_19b
    const/4 v6, 0x0

    invoke-virtual {v14, v11, v6}, La0/e;->a(La0/e;I)V

    goto :goto_1a6

    :cond_1a0
    const/4 v6, 0x0

    invoke-virtual {v2, v12, v6}, La0/e;->a(La0/e;I)V

    goto :goto_1a6

    :cond_1a5
    const/4 v5, 0x3

    :goto_1a6
    move-object v13, v3

    :goto_1a7
    add-int/lit8 v15, v15, 0x1

    move/from16 v5, v18

    move/from16 v9, v19

    move/from16 v1, v20

    const/4 v2, 0x0

    const/4 v6, -0x1

    const/4 v14, 0x3

    goto/16 :goto_ab

    :cond_1b4
    move/from16 v20, v1

    move/from16 v18, v5

    move/from16 v19, v9

    iget-object v1, v0, La0/j$a;->b:La0/h;

    iget v2, v4, La0/j;->E0:I

    iput v2, v1, La0/h;->k0:I

    iget-object v2, v1, La0/h;->J:La0/e;

    iget-object v3, v1, La0/h;->L:La0/e;

    iget v5, v0, La0/j$a;->h:I

    if-lez p1, :cond_1cb

    iget v6, v4, La0/j;->Q0:I

    add-int/2addr v5, v6

    :cond_1cb
    if-eqz p2, :cond_1e8

    iget-object v6, v0, La0/j$a;->f:La0/e;

    invoke-virtual {v3, v6, v5}, La0/e;->a(La0/e;I)V

    if-eqz p3, :cond_1db

    iget-object v5, v0, La0/j$a;->d:La0/e;

    iget v6, v0, La0/j$a;->j:I

    invoke-virtual {v2, v5, v6}, La0/e;->a(La0/e;I)V

    :cond_1db
    if-lez p1, :cond_202

    iget-object v5, v0, La0/j$a;->f:La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    iget-object v5, v5, La0/h;->J:La0/e;

    const/4 v6, 0x0

    invoke-virtual {v5, v3, v6}, La0/e;->a(La0/e;I)V

    goto :goto_202

    :cond_1e8
    iget-object v6, v0, La0/j$a;->d:La0/e;

    invoke-virtual {v2, v6, v5}, La0/e;->a(La0/e;I)V

    if-eqz p3, :cond_1f6

    iget-object v5, v0, La0/j$a;->f:La0/e;

    iget v6, v0, La0/j$a;->j:I

    invoke-virtual {v3, v5, v6}, La0/e;->a(La0/e;I)V

    :cond_1f6
    if-lez p1, :cond_202

    iget-object v5, v0, La0/j$a;->d:La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    iget-object v5, v5, La0/h;->L:La0/e;

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6}, La0/e;->a(La0/e;I)V

    :cond_202
    :goto_202
    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_204
    move/from16 v6, v20

    if-ge v5, v6, :cond_2e0

    iget v7, v0, La0/j$a;->n:I

    add-int/2addr v7, v5

    iget v9, v4, La0/j;->c1:I

    if-lt v7, v9, :cond_211

    goto/16 :goto_2e0

    :cond_211
    iget-object v9, v4, La0/j;->b1:[La0/h;

    aget-object v7, v9, v7

    if-nez v7, :cond_21e

    move/from16 v20, v6

    const/4 v6, -0x1

    const/4 v9, 0x0

    const/4 v13, 0x1

    goto/16 :goto_2dc

    :cond_21e
    iget-object v9, v7, La0/h;->K:La0/e;

    iget-object v11, v7, La0/h;->L:La0/e;

    iget-object v12, v7, La0/h;->J:La0/e;

    if-nez v5, :cond_251

    iget-object v13, v0, La0/j$a;->e:La0/e;

    iget v14, v0, La0/j$a;->i:I

    invoke-virtual {v7, v9, v13, v14}, La0/h;->f(La0/e;La0/e;I)V

    iget v13, v4, La0/j;->F0:I

    iget v14, v4, La0/j;->L0:F

    iget v15, v0, La0/j$a;->n:I

    if-nez v15, :cond_240

    iget v15, v4, La0/j;->H0:I

    move/from16 v20, v6

    const/4 v6, -0x1

    if-eq v15, v6, :cond_243

    iget v14, v4, La0/j;->N0:F

    :goto_23e
    move v13, v15

    goto :goto_24c

    :cond_240
    move/from16 v20, v6

    const/4 v6, -0x1

    :cond_243
    if-eqz p3, :cond_24c

    iget v15, v4, La0/j;->J0:I

    if-eq v15, v6, :cond_24c

    iget v14, v4, La0/j;->P0:F

    goto :goto_23e

    :cond_24c
    :goto_24c
    iput v13, v7, La0/h;->l0:I

    iput v14, v7, La0/h;->g0:F

    goto :goto_254

    :cond_251
    move/from16 v20, v6

    const/4 v6, -0x1

    :goto_254
    add-int/lit8 v13, v20, -0x1

    if-ne v5, v13, :cond_261

    iget-object v13, v7, La0/h;->M:La0/e;

    iget-object v14, v0, La0/j$a;->g:La0/e;

    iget v15, v0, La0/j$a;->k:I

    invoke-virtual {v7, v13, v14, v15}, La0/h;->f(La0/e;La0/e;I)V

    :cond_261
    if-eqz v10, :cond_28a

    iget-object v10, v10, La0/h;->M:La0/e;

    iget v13, v4, La0/j;->R0:I

    invoke-virtual {v9, v10, v13}, La0/e;->a(La0/e;I)V

    if-ne v5, v8, :cond_276

    iget v13, v0, La0/j$a;->i:I

    invoke-virtual {v9}, La0/e;->h()Z

    move-result v14

    if-eqz v14, :cond_276

    iput v13, v9, La0/e;->h:I

    :cond_276
    const/4 v13, 0x0

    invoke-virtual {v10, v9, v13}, La0/e;->a(La0/e;I)V

    const/16 v17, 0x1

    add-int/lit8 v9, v19, 0x1

    if-ne v5, v9, :cond_28a

    iget v9, v0, La0/j$a;->k:I

    invoke-virtual {v10}, La0/e;->h()Z

    move-result v13

    if-eqz v13, :cond_28a

    iput v9, v10, La0/e;->h:I

    :cond_28a
    if-eq v7, v1, :cond_2aa

    const/4 v9, 0x2

    if-eqz p2, :cond_2ad

    iget v10, v4, La0/j;->S0:I

    if-eqz v10, :cond_2a6

    const/4 v13, 0x1

    if-eq v10, v13, :cond_2a1

    if-eq v10, v9, :cond_299

    goto :goto_2aa

    :cond_299
    const/4 v13, 0x0

    invoke-virtual {v12, v2, v13}, La0/e;->a(La0/e;I)V

    invoke-virtual {v11, v3, v13}, La0/e;->a(La0/e;I)V

    goto :goto_2aa

    :cond_2a1
    const/4 v13, 0x0

    invoke-virtual {v12, v2, v13}, La0/e;->a(La0/e;I)V

    goto :goto_2aa

    :cond_2a6
    const/4 v13, 0x0

    invoke-virtual {v11, v3, v13}, La0/e;->a(La0/e;I)V

    :cond_2aa
    :goto_2aa
    const/4 v9, 0x0

    const/4 v13, 0x1

    goto :goto_2db

    :cond_2ad
    iget v10, v4, La0/j;->S0:I

    if-eqz v10, :cond_2d6

    const/4 v13, 0x1

    if-eq v10, v13, :cond_2d1

    if-eq v10, v9, :cond_2b8

    :goto_2b6
    const/4 v9, 0x0

    goto :goto_2db

    :cond_2b8
    if-eqz v18, :cond_2c9

    iget-object v9, v0, La0/j$a;->d:La0/e;

    iget v10, v0, La0/j$a;->h:I

    invoke-virtual {v12, v9, v10}, La0/e;->a(La0/e;I)V

    iget-object v9, v0, La0/j$a;->f:La0/e;

    iget v10, v0, La0/j$a;->j:I

    invoke-virtual {v11, v9, v10}, La0/e;->a(La0/e;I)V

    goto :goto_2b6

    :cond_2c9
    const/4 v9, 0x0

    invoke-virtual {v12, v2, v9}, La0/e;->a(La0/e;I)V

    invoke-virtual {v11, v3, v9}, La0/e;->a(La0/e;I)V

    goto :goto_2db

    :cond_2d1
    const/4 v9, 0x0

    invoke-virtual {v11, v3, v9}, La0/e;->a(La0/e;I)V

    goto :goto_2db

    :cond_2d6
    const/4 v9, 0x0

    const/4 v13, 0x1

    invoke-virtual {v12, v2, v9}, La0/e;->a(La0/e;I)V

    :goto_2db
    move-object v10, v7

    :goto_2dc
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_204

    :cond_2e0
    :goto_2e0
    return-void
.end method

.method public final c()I
    .registers 3

    iget v0, p0, La0/j$a;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    iget v0, p0, La0/j$a;->m:I

    iget-object v1, p0, La0/j$a;->r:La0/j;

    iget v1, v1, La0/j;->R0:I

    sub-int/2addr v0, v1

    return v0

    :cond_d
    iget v0, p0, La0/j$a;->m:I

    return v0
.end method

.method public final d()I
    .registers 3

    iget v0, p0, La0/j$a;->a:I

    if-nez v0, :cond_c

    iget v0, p0, La0/j$a;->l:I

    iget-object v1, p0, La0/j$a;->r:La0/j;

    iget v1, v1, La0/j;->Q0:I

    sub-int/2addr v0, v1

    return v0

    :cond_c
    iget v0, p0, La0/j$a;->l:I

    return v0
.end method

.method public final e(I)V
    .registers 13

    iget v0, p0, La0/j$a;->p:I

    if-nez v0, :cond_6

    goto/16 :goto_d1

    :cond_6
    iget v1, p0, La0/j$a;->o:I

    div-int v5, p1, v0

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_c
    if-ge v0, v1, :cond_5f

    iget v2, p0, La0/j$a;->n:I

    add-int v3, v2, v0

    move v4, v2

    iget-object v2, p0, La0/j$a;->r:La0/j;

    iget v6, v2, La0/j;->c1:I

    if-lt v3, v6, :cond_1a

    goto :goto_5f

    :cond_1a
    iget-object v3, v2, La0/j;->b1:[La0/h;

    add-int/2addr v4, v0

    aget-object v3, v3, v4

    iget v4, p0, La0/j$a;->a:I

    sget-object v6, La0/h$a;->a:La0/h$a;

    sget-object v7, La0/h$a;->c:La0/h$a;

    const/4 v8, 0x1

    if-nez v4, :cond_41

    if-eqz v3, :cond_5c

    iget-object v4, v3, La0/h;->U:[La0/h$a;

    aget-object v9, v4, p1

    if-ne v9, v7, :cond_5c

    iget v7, v3, La0/h;->r:I

    if-nez v7, :cond_5c

    aget-object v4, v4, v8

    invoke-virtual {v3}, La0/h;->k()I

    move-result v7

    move-object v10, v6

    move-object v6, v4

    move-object v4, v10

    invoke-virtual/range {v2 .. v7}, La0/o;->U(La0/h;La0/h$a;ILa0/h$a;I)V

    goto :goto_5c

    :cond_41
    move-object v4, v6

    if-eqz v3, :cond_5c

    iget-object v6, v3, La0/h;->U:[La0/h$a;

    aget-object v8, v6, v8

    if-ne v8, v7, :cond_5c

    iget v7, v3, La0/h;->s:I

    if-nez v7, :cond_5c

    aget-object v6, v6, p1

    move v7, v5

    invoke-virtual {v3}, La0/h;->q()I

    move-result v5

    move-object v10, v6

    move-object v6, v4

    move-object v4, v10

    invoke-virtual/range {v2 .. v7}, La0/o;->U(La0/h;La0/h$a;ILa0/h$a;I)V

    move v5, v7

    :cond_5c
    :goto_5c
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_5f
    :goto_5f
    iput p1, p0, La0/j$a;->l:I

    iput p1, p0, La0/j$a;->m:I

    const/4 v0, 0x0

    iput-object v0, p0, La0/j$a;->b:La0/h;

    iput p1, p0, La0/j$a;->c:I

    iget v0, p0, La0/j$a;->o:I

    const/4 v1, 0x0

    :goto_6b
    if-ge v1, v0, :cond_d1

    iget v2, p0, La0/j$a;->n:I

    add-int/2addr v2, v1

    iget-object v3, p0, La0/j$a;->r:La0/j;

    iget v4, v3, La0/j;->c1:I

    if-lt v2, v4, :cond_77

    goto :goto_d1

    :cond_77
    iget-object v4, v3, La0/j;->b1:[La0/h;

    aget-object v2, v4, v2

    iget v4, p0, La0/j$a;->a:I

    const/16 v5, 0x8

    if-nez v4, :cond_a7

    invoke-virtual {v2}, La0/h;->q()I

    move-result v4

    iget v6, v3, La0/j;->Q0:I

    iget v7, v2, La0/h;->i0:I

    if-ne v7, v5, :cond_8c

    const/4 v6, 0x0

    :cond_8c
    iget v5, p0, La0/j$a;->l:I

    add-int/2addr v4, v6

    add-int/2addr v4, v5

    iput v4, p0, La0/j$a;->l:I

    iget v4, p0, La0/j$a;->q:I

    invoke-virtual {v3, v2, v4}, La0/j;->V(La0/h;I)I

    move-result v3

    iget-object v4, p0, La0/j$a;->b:La0/h;

    if-eqz v4, :cond_a0

    iget v4, p0, La0/j$a;->c:I

    if-ge v4, v3, :cond_ce

    :cond_a0
    iput-object v2, p0, La0/j$a;->b:La0/h;

    iput v3, p0, La0/j$a;->c:I

    iput v3, p0, La0/j$a;->m:I

    goto :goto_ce

    :cond_a7
    iget v4, p0, La0/j$a;->q:I

    invoke-virtual {v3, v2, v4}, La0/j;->W(La0/h;I)I

    move-result v4

    iget v6, p0, La0/j$a;->q:I

    invoke-virtual {v3, v2, v6}, La0/j;->V(La0/h;I)I

    move-result v6

    iget v3, v3, La0/j;->R0:I

    iget v7, v2, La0/h;->i0:I

    if-ne v7, v5, :cond_ba

    const/4 v3, 0x0

    :cond_ba
    iget v5, p0, La0/j$a;->m:I

    add-int/2addr v6, v3

    add-int/2addr v6, v5

    iput v6, p0, La0/j$a;->m:I

    iget-object v3, p0, La0/j$a;->b:La0/h;

    if-eqz v3, :cond_c8

    iget v3, p0, La0/j$a;->c:I

    if-ge v3, v4, :cond_ce

    :cond_c8
    iput-object v2, p0, La0/j$a;->b:La0/h;

    iput v4, p0, La0/j$a;->c:I

    iput v4, p0, La0/j$a;->l:I

    :cond_ce
    :goto_ce
    add-int/lit8 v1, v1, 0x1

    goto :goto_6b

    :cond_d1
    :goto_d1
    return-void
.end method

.method public final f(ILa0/e;La0/e;La0/e;La0/e;IIIII)V
    .registers 11

    iput p1, p0, La0/j$a;->a:I

    iput-object p2, p0, La0/j$a;->d:La0/e;

    iput-object p3, p0, La0/j$a;->e:La0/e;

    iput-object p4, p0, La0/j$a;->f:La0/e;

    iput-object p5, p0, La0/j$a;->g:La0/e;

    iput p6, p0, La0/j$a;->h:I

    iput p7, p0, La0/j$a;->i:I

    iput p8, p0, La0/j$a;->j:I

    iput p9, p0, La0/j$a;->k:I

    iput p10, p0, La0/j$a;->q:I

    return-void
.end method
