###### Class e5.a0 (e5.a0)
.class public final Le5/a0;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:F

.field public final d:F

.field public final e:F

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:[S

.field public j:[S

.field public k:I

.field public l:[S

.field public m:I

.field public n:[S

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I


# direct methods
.method public constructor <init>(IIFFI)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le5/a0;->a:I

    iput p2, p0, Le5/a0;->b:I

    iput p3, p0, Le5/a0;->c:F

    iput p4, p0, Le5/a0;->d:F

    int-to-float p3, p1

    int-to-float p4, p5

    div-float/2addr p3, p4

    iput p3, p0, Le5/a0;->e:F

    div-int/lit16 p3, p1, 0x190

    iput p3, p0, Le5/a0;->f:I

    div-int/lit8 p1, p1, 0x41

    iput p1, p0, Le5/a0;->g:I

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Le5/a0;->h:I

    new-array p3, p1, [S

    iput-object p3, p0, Le5/a0;->i:[S

    mul-int p3, p1, p2

    new-array p3, p3, [S

    iput-object p3, p0, Le5/a0;->j:[S

    mul-int p3, p1, p2

    new-array p3, p3, [S

    iput-object p3, p0, Le5/a0;->l:[S

    mul-int p1, p1, p2

    new-array p1, p1, [S

    iput-object p1, p0, Le5/a0;->n:[S

    return-void
.end method

.method public static e(II[SI[SI[SI)V
    .registers 16

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p1, :cond_28

    mul-int v2, p3, p1

    add-int/2addr v2, v1

    mul-int v3, p7, p1

    add-int/2addr v3, v1

    mul-int v4, p5, p1

    add-int/2addr v4, v1

    const/4 v5, 0x0

    :goto_e
    if-ge v5, p0, :cond_25

    aget-short v6, p4, v4

    sub-int v7, p0, v5

    mul-int v7, v7, v6

    aget-short v6, p6, v3

    mul-int v6, v6, v5

    add-int/2addr v6, v7

    div-int/2addr v6, p0

    int-to-short v6, v6

    aput-short v6, p2, v2

    add-int/2addr v2, p1

    add-int/2addr v4, p1

    add-int/2addr v3, p1

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_28
    return-void
.end method


# virtual methods
.method public final a([SII)V
    .registers 7

    iget-object v0, p0, Le5/a0;->l:[S

    iget v1, p0, Le5/a0;->m:I

    invoke-virtual {p0, v0, v1, p3}, Le5/a0;->c([SII)[S

    move-result-object v0

    iput-object v0, p0, Le5/a0;->l:[S

    iget v1, p0, Le5/a0;->b:I

    mul-int p2, p2, v1

    iget v2, p0, Le5/a0;->m:I

    mul-int v2, v2, v1

    mul-int v1, v1, p3

    invoke-static {p1, p2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Le5/a0;->m:I

    add-int/2addr p1, p3

    iput p1, p0, Le5/a0;->m:I

    return-void
.end method

.method public final b([SII)V
    .registers 10

    iget v0, p0, Le5/a0;->h:I

    div-int/2addr v0, p3

    iget v1, p0, Le5/a0;->b:I

    mul-int p3, p3, v1

    mul-int p2, p2, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v0, :cond_24

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    if-ge v3, p3, :cond_1b

    mul-int v5, v2, p3

    add-int/2addr v5, p2

    add-int/2addr v5, v3

    aget-short v5, p1, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_1b
    div-int/2addr v4, p3

    iget-object v3, p0, Le5/a0;->i:[S

    int-to-short v4, v4

    aput-short v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_24
    return-void
.end method

.method public final c([SII)[S
    .registers 6

    array-length v0, p1

    iget v1, p0, Le5/a0;->b:I

    div-int/2addr v0, v1

    add-int/2addr p2, p3

    if-gt p2, v0, :cond_8

    return-object p1

    :cond_8
    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p3

    mul-int v0, v0, v1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([SI)[S

    move-result-object p1

    return-object p1
.end method

.method public final d([SIII)I
    .registers 14

    iget v0, p0, Le5/a0;->b:I

    mul-int p2, p2, v0

    const/4 v0, 0x0

    const/16 v1, 0xff

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-gt p3, p4, :cond_35

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_e
    if-ge v5, p3, :cond_22

    add-int v7, p2, v5

    aget-short v7, p1, v7

    add-int v8, p2, p3

    add-int/2addr v8, v5

    aget-short v8, p1, v8

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    :cond_22
    mul-int v5, v6, v3

    mul-int v7, v2, p3

    if-ge v5, v7, :cond_2a

    move v3, p3

    move v2, v6

    :cond_2a
    mul-int v5, v6, v1

    mul-int v7, v4, p3

    if-le v5, v7, :cond_32

    move v1, p3

    move v4, v6

    :cond_32
    add-int/lit8 p3, p3, 0x1

    goto :goto_a

    :cond_35
    div-int/2addr v2, v3

    iput v2, p0, Le5/a0;->u:I

    div-int/2addr v4, v1

    iput v4, p0, Le5/a0;->v:I

    return v3
.end method

.method public final f()V
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Le5/a0;->m:I

    iget v2, v0, Le5/a0;->c:F

    iget v3, v0, Le5/a0;->d:F

    div-float/2addr v2, v3

    iget v4, v0, Le5/a0;->e:F

    mul-float v4, v4, v3

    float-to-double v5, v2

    const-wide v7, 0x3ff0000a7c5ac472L    # 1.00001

    iget v3, v0, Le5/a0;->a:I

    const/4 v9, 0x1

    iget v10, v0, Le5/a0;->b:I

    const/4 v12, 0x0

    cmpl-double v13, v5, v7

    if-gtz v13, :cond_36

    const-wide v7, 0x3fefffeb074a771dL    # 0.99999

    cmpg-double v13, v5, v7

    if-gez v13, :cond_27

    goto :goto_36

    :cond_27
    iget-object v2, v0, Le5/a0;->j:[S

    iget v5, v0, Le5/a0;->k:I

    invoke-virtual {v0, v2, v12, v5}, Le5/a0;->a([SII)V

    iput v12, v0, Le5/a0;->k:I

    :goto_30
    move/from16 v25, v4

    const/high16 v21, 0x3f800000    # 1.0f

    goto/16 :goto_180

    :cond_36
    :goto_36
    iget v7, v0, Le5/a0;->k:I

    iget v8, v0, Le5/a0;->h:I

    if-ge v7, v8, :cond_3d

    goto :goto_30

    :cond_3d
    const/4 v13, 0x0

    :goto_3e
    iget v14, v0, Le5/a0;->r:I

    if-lez v14, :cond_5b

    invoke-static {v8, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    iget-object v15, v0, Le5/a0;->j:[S

    invoke-virtual {v0, v15, v13, v14}, Le5/a0;->a([SII)V

    iget v15, v0, Le5/a0;->r:I

    sub-int/2addr v15, v14

    iput v15, v0, Le5/a0;->r:I

    add-int/2addr v13, v14

    move/from16 v24, v2

    move/from16 v25, v4

    move-wide/from16 v26, v5

    const/high16 v21, 0x3f800000    # 1.0f

    goto/16 :goto_16d

    :cond_5b
    iget-object v14, v0, Le5/a0;->j:[S

    const/16 v15, 0xfa0

    if-le v3, v15, :cond_66

    div-int/lit16 v15, v3, 0xfa0

    :goto_63
    const/high16 v21, 0x3f800000    # 1.0f

    goto :goto_68

    :cond_66
    const/4 v15, 0x1

    goto :goto_63

    :goto_68
    iget v11, v0, Le5/a0;->g:I

    iget v12, v0, Le5/a0;->f:I

    if-ne v10, v9, :cond_7b

    if-ne v15, v9, :cond_7b

    invoke-virtual {v0, v14, v13, v12, v11}, Le5/a0;->d([SIII)I

    move-result v11

    move/from16 v24, v2

    move/from16 v25, v4

    move-wide/from16 v26, v5

    goto :goto_b4

    :cond_7b
    invoke-virtual {v0, v14, v13, v15}, Le5/a0;->b([SII)V

    div-int v9, v12, v15

    move/from16 v24, v2

    div-int v2, v11, v15

    move/from16 v25, v4

    iget-object v4, v0, Le5/a0;->i:[S

    move-wide/from16 v26, v5

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v9, v2}, Le5/a0;->d([SIII)I

    move-result v2

    const/4 v5, 0x1

    if-eq v15, v5, :cond_b3

    mul-int v2, v2, v15

    mul-int/lit8 v15, v15, 0x4

    sub-int v5, v2, v15

    add-int/2addr v2, v15

    if-ge v5, v12, :cond_9c

    goto :goto_9d

    :cond_9c
    move v12, v5

    :goto_9d
    if-le v2, v11, :cond_a1

    :goto_9f
    const/4 v5, 0x1

    goto :goto_a3

    :cond_a1
    move v11, v2

    goto :goto_9f

    :goto_a3
    if-ne v10, v5, :cond_aa

    invoke-virtual {v0, v14, v13, v12, v11}, Le5/a0;->d([SIII)I

    move-result v11

    goto :goto_b4

    :cond_aa
    invoke-virtual {v0, v14, v13, v5}, Le5/a0;->b([SII)V

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v12, v11}, Le5/a0;->d([SIII)I

    move-result v11

    goto :goto_b4

    :cond_b3
    move v11, v2

    :goto_b4
    iget v2, v0, Le5/a0;->u:I

    iget v4, v0, Le5/a0;->v:I

    if-eqz v2, :cond_cc

    iget v5, v0, Le5/a0;->s:I

    if-nez v5, :cond_bf

    goto :goto_cc

    :cond_bf
    mul-int/lit8 v6, v2, 0x3

    if-le v4, v6, :cond_c4

    goto :goto_cc

    :cond_c4
    mul-int/lit8 v4, v2, 0x2

    iget v6, v0, Le5/a0;->t:I

    mul-int/lit8 v6, v6, 0x3

    if-gt v4, v6, :cond_cd

    :cond_cc
    :goto_cc
    move v5, v11

    :cond_cd
    iput v2, v0, Le5/a0;->t:I

    iput v11, v0, Le5/a0;->s:I

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    const/high16 v2, 0x40000000    # 2.0f

    cmpl-double v4, v26, v11

    if-lez v4, :cond_117

    iget-object v4, v0, Le5/a0;->j:[S

    cmpl-float v6, v24, v2

    if-ltz v6, :cond_e5

    int-to-float v2, v5

    sub-float v6, v24, v21

    div-float/2addr v2, v6

    float-to-int v2, v2

    goto :goto_f1

    :cond_e5
    int-to-float v6, v5

    sub-float v2, v2, v24

    mul-float v2, v2, v6

    sub-float v6, v24, v21

    div-float/2addr v2, v6

    float-to-int v2, v2

    iput v2, v0, Le5/a0;->r:I

    move v2, v5

    :goto_f1
    iget-object v6, v0, Le5/a0;->l:[S

    iget v9, v0, Le5/a0;->m:I

    invoke-virtual {v0, v6, v9, v2}, Le5/a0;->c([SII)[S

    move-result-object v15

    iput-object v15, v0, Le5/a0;->l:[S

    iget v6, v0, Le5/a0;->m:I

    add-int v20, v13, v5

    iget v14, v0, Le5/a0;->b:I

    move-object/from16 v19, v4

    move-object/from16 v17, v4

    move/from16 v16, v6

    move/from16 v18, v13

    move v13, v2

    invoke-static/range {v13 .. v20}, Le5/a0;->e(II[SI[SI[SI)V

    iget v2, v0, Le5/a0;->m:I

    add-int/2addr v2, v13

    iput v2, v0, Le5/a0;->m:I

    add-int/2addr v5, v13

    add-int v5, v5, v18

    move v13, v5

    goto :goto_16d

    :cond_117
    move/from16 v18, v13

    iget-object v4, v0, Le5/a0;->j:[S

    const/high16 v6, 0x3f000000    # 0.5f

    cmpg-float v6, v24, v6

    if-gez v6, :cond_12a

    int-to-float v2, v5

    mul-float v2, v2, v24

    sub-float v11, v21, v24

    div-float/2addr v2, v11

    float-to-int v2, v2

    move v13, v2

    goto :goto_138

    :cond_12a
    int-to-float v6, v5

    mul-float v2, v2, v24

    sub-float v2, v2, v21

    mul-float v2, v2, v6

    sub-float v11, v21, v24

    div-float/2addr v2, v11

    float-to-int v2, v2

    iput v2, v0, Le5/a0;->r:I

    move v13, v5

    :goto_138
    iget-object v2, v0, Le5/a0;->l:[S

    iget v6, v0, Le5/a0;->m:I

    add-int v9, v5, v13

    invoke-virtual {v0, v2, v6, v9}, Le5/a0;->c([SII)[S

    move-result-object v2

    iput-object v2, v0, Le5/a0;->l:[S

    mul-int v6, v18, v10

    iget v11, v0, Le5/a0;->m:I

    mul-int v11, v11, v10

    mul-int v12, v5, v10

    invoke-static {v4, v6, v2, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v15, v0, Le5/a0;->l:[S

    iget v2, v0, Le5/a0;->m:I

    add-int v16, v2, v5

    add-int v2, v18, v5

    iget v14, v0, Le5/a0;->b:I

    move-object/from16 v19, v4

    move-object/from16 v17, v4

    move/from16 v20, v18

    move/from16 v18, v2

    invoke-static/range {v13 .. v20}, Le5/a0;->e(II[SI[SI[SI)V

    move/from16 v18, v20

    iget v2, v0, Le5/a0;->m:I

    add-int/2addr v2, v9

    iput v2, v0, Le5/a0;->m:I

    add-int v13, v18, v13

    :goto_16d
    add-int v2, v13, v8

    if-le v2, v7, :cond_24c

    iget v2, v0, Le5/a0;->k:I

    sub-int/2addr v2, v13

    iget-object v4, v0, Le5/a0;->j:[S

    mul-int v13, v13, v10

    mul-int v5, v2, v10

    const/4 v6, 0x0

    invoke-static {v4, v13, v4, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v2, v0, Le5/a0;->k:I

    :goto_180
    cmpl-float v2, v25, v21

    if-eqz v2, :cond_24b

    iget v2, v0, Le5/a0;->m:I

    if-ne v2, v1, :cond_18a

    goto/16 :goto_24b

    :cond_18a
    int-to-float v2, v3

    div-float v2, v2, v25

    float-to-int v2, v2

    :goto_18e
    const/16 v4, 0x4000

    if-gt v2, v4, :cond_194

    if-le v3, v4, :cond_199

    :cond_194
    const/4 v5, 0x0

    const/16 v23, 0x1

    goto/16 :goto_245

    :cond_199
    iget v4, v0, Le5/a0;->m:I

    sub-int/2addr v4, v1

    iget-object v5, v0, Le5/a0;->n:[S

    iget v6, v0, Le5/a0;->o:I

    invoke-virtual {v0, v5, v6, v4}, Le5/a0;->c([SII)[S

    move-result-object v5

    iput-object v5, v0, Le5/a0;->n:[S

    iget-object v6, v0, Le5/a0;->l:[S

    mul-int v7, v1, v10

    iget v8, v0, Le5/a0;->o:I

    mul-int v8, v8, v10

    mul-int v9, v4, v10

    invoke-static {v6, v7, v5, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v1, v0, Le5/a0;->m:I

    iget v1, v0, Le5/a0;->o:I

    add-int/2addr v1, v4

    iput v1, v0, Le5/a0;->o:I

    const/4 v5, 0x0

    :goto_1bb
    iget v1, v0, Le5/a0;->o:I

    add-int/lit8 v4, v1, -0x1

    if-ge v5, v4, :cond_231

    :goto_1c1
    iget v1, v0, Le5/a0;->p:I

    const/4 v4, 0x1

    add-int/2addr v1, v4

    mul-int v6, v1, v2

    iget v7, v0, Le5/a0;->q:I

    mul-int v8, v7, v3

    if-le v6, v8, :cond_219

    iget-object v1, v0, Le5/a0;->l:[S

    iget v6, v0, Le5/a0;->m:I

    invoke-virtual {v0, v1, v6, v4}, Le5/a0;->c([SII)[S

    move-result-object v1

    iput-object v1, v0, Le5/a0;->l:[S

    const/4 v1, 0x0

    :goto_1d8
    if-ge v1, v10, :cond_20a

    iget-object v4, v0, Le5/a0;->l:[S

    iget v6, v0, Le5/a0;->m:I

    mul-int v6, v6, v10

    add-int/2addr v6, v1

    iget-object v7, v0, Le5/a0;->n:[S

    mul-int v8, v5, v10

    add-int/2addr v8, v1

    aget-short v9, v7, v8

    add-int/2addr v8, v10

    aget-short v7, v7, v8

    iget v8, v0, Le5/a0;->q:I

    mul-int v8, v8, v3

    iget v11, v0, Le5/a0;->p:I

    mul-int v12, v11, v2

    const/16 v23, 0x1

    add-int/lit8 v11, v11, 0x1

    mul-int v11, v11, v2

    sub-int v8, v11, v8

    sub-int/2addr v11, v12

    mul-int v9, v9, v8

    sub-int v8, v11, v8

    mul-int v8, v8, v7

    add-int/2addr v8, v9

    div-int/2addr v8, v11

    int-to-short v7, v8

    aput-short v7, v4, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d8

    :cond_20a
    iget v1, v0, Le5/a0;->q:I

    const/16 v23, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Le5/a0;->q:I

    iget v1, v0, Le5/a0;->m:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Le5/a0;->m:I

    goto :goto_1c1

    :cond_219
    const/16 v23, 0x1

    iput v1, v0, Le5/a0;->p:I

    if-ne v1, v3, :cond_22e

    const/4 v6, 0x0

    iput v6, v0, Le5/a0;->p:I

    if-ne v7, v2, :cond_227

    const/16 v22, 0x1

    goto :goto_229

    :cond_227
    const/16 v22, 0x0

    :goto_229
    invoke-static/range {v22 .. v22}, Ld7/a;->d(Z)V

    iput v6, v0, Le5/a0;->q:I

    :cond_22e
    add-int/lit8 v5, v5, 0x1

    goto :goto_1bb

    :cond_231
    if-nez v4, :cond_234

    goto :goto_24b

    :cond_234
    iget-object v2, v0, Le5/a0;->n:[S

    mul-int v3, v4, v10

    sub-int/2addr v1, v4

    mul-int v1, v1, v10

    const/4 v5, 0x0

    invoke-static {v2, v3, v2, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, v0, Le5/a0;->o:I

    sub-int/2addr v1, v4

    iput v1, v0, Le5/a0;->o:I

    return-void

    :goto_245
    div-int/lit8 v2, v2, 0x2

    div-int/lit8 v3, v3, 0x2

    goto/16 :goto_18e

    :cond_24b
    :goto_24b
    return-void

    :cond_24c
    const/16 v23, 0x1

    move/from16 v2, v24

    move/from16 v4, v25

    move-wide/from16 v5, v26

    const/4 v9, 0x1

    const/4 v12, 0x0

    goto/16 :goto_3e
.end method
