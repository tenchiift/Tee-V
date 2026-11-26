###### Class f7.h (f7.h)
.class public final Lf7/h;
.super Ljava/lang/Object;

# interfaces
.implements Le7/h;
.implements Lf7/a;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final c:Lf7/f;

.field public final d:Lf7/c;

.field public final e:Ld7/f0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/f0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ld7/f0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/f0<",
            "Lf7/d;",
            ">;"
        }
    .end annotation
.end field

.field public final g:[F

.field public final h:[F

.field public i:I

.field public j:Landroid/graphics/SurfaceTexture;

.field public volatile k:I

.field public l:I

.field public m:[B


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lf7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lf7/h;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lf7/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lf7/h;->c:Lf7/f;

    new-instance v0, Lf7/c;

    invoke-direct {v0}, Lf7/c;-><init>()V

    iput-object v0, p0, Lf7/h;->d:Lf7/c;

    new-instance v0, Ld7/f0;

    invoke-direct {v0}, Ld7/f0;-><init>()V

    iput-object v0, p0, Lf7/h;->e:Ld7/f0;

    new-instance v0, Ld7/f0;

    invoke-direct {v0}, Ld7/f0;-><init>()V

    iput-object v0, p0, Lf7/h;->f:Ld7/f0;

    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lf7/h;->g:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lf7/h;->h:[F

    const/4 v0, 0x0

    iput v0, p0, Lf7/h;->k:I

    const/4 v0, -0x1

    iput v0, p0, Lf7/h;->l:I

    return-void
.end method


# virtual methods
.method public final a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .registers 42

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    move-object/from16 v3, p5

    iget-object v4, v0, Lf7/h;->e:Ld7/f0;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, v1, v2}, Ld7/f0;->a(Ljava/lang/Object;J)V

    iget-object v4, v3, Lcom/google/android/exoplayer2/Format;->v:[B

    iget v3, v3, Lcom/google/android/exoplayer2/Format;->w:I

    iget-object v5, v0, Lf7/h;->m:[B

    iget v6, v0, Lf7/h;->l:I

    iput-object v4, v0, Lf7/h;->m:[B

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1e

    iget v3, v0, Lf7/h;->k:I

    :cond_1e
    iput v3, v0, Lf7/h;->l:I

    if-ne v6, v3, :cond_2b

    iget-object v3, v0, Lf7/h;->m:[B

    invoke-static {v5, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2b

    return-void

    :cond_2b
    iget-object v3, v0, Lf7/h;->m:[B

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_ab

    iget v8, v0, Lf7/h;->l:I

    new-instance v9, Ld7/x;

    invoke-direct {v9, v3}, Ld7/x;-><init>([B)V

    const/4 v3, 0x4

    :try_start_3b
    invoke-virtual {v9, v3}, Ld7/x;->B(I)V

    invoke-virtual {v9}, Ld7/x;->d()I

    move-result v3

    invoke-virtual {v9, v5}, Ld7/x;->A(I)V

    const v10, 0x70726f6a

    if-ne v3, v10, :cond_7b

    const/16 v3, 0x8

    invoke-virtual {v9, v3}, Ld7/x;->B(I)V

    iget v3, v9, Ld7/x;->b:I

    iget v10, v9, Ld7/x;->c:I

    :goto_53
    if-ge v3, v10, :cond_81

    invoke-virtual {v9}, Ld7/x;->d()I

    move-result v11

    add-int/2addr v11, v3

    if-le v11, v3, :cond_81

    if-le v11, v10, :cond_5f

    goto :goto_81

    :cond_5f
    invoke-virtual {v9}, Ld7/x;->d()I

    move-result v3

    const v12, 0x79746d70

    if-eq v3, v12, :cond_73

    const v12, 0x6d736870

    if-ne v3, v12, :cond_6e

    goto :goto_73

    :cond_6e
    invoke-virtual {v9, v11}, Ld7/x;->A(I)V

    move v3, v11

    goto :goto_53

    :cond_73
    :goto_73
    invoke-virtual {v9, v11}, Ld7/x;->z(I)V

    invoke-static {v9}, Lf7/e;->a(Ld7/x;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_82

    :cond_7b
    invoke-static {v9}, Lf7/e;->a(Ld7/x;)Ljava/util/ArrayList;

    move-result-object v3
    :try_end_7f
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3b .. :try_end_7f} :catch_80

    goto :goto_82

    :catch_80
    nop

    :cond_81
    :goto_81
    move-object v3, v7

    :goto_82
    if-nez v3, :cond_85

    goto :goto_ab

    :cond_85
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-eq v9, v6, :cond_a0

    if-eq v9, v4, :cond_8e

    goto :goto_ab

    :cond_8e
    new-instance v7, Lf7/d;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf7/d$a;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf7/d$a;

    invoke-direct {v7, v9, v3, v8}, Lf7/d;-><init>(Lf7/d$a;Lf7/d$a;I)V

    goto :goto_ab

    :cond_a0
    new-instance v7, Lf7/d;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf7/d$a;

    invoke-direct {v7, v3, v3, v8}, Lf7/d;-><init>(Lf7/d$a;Lf7/d$a;I)V

    :cond_ab
    :goto_ab
    if-eqz v7, :cond_b5

    invoke-static {v7}, Lf7/f;->a(Lf7/d;)Z

    move-result v3

    if-eqz v3, :cond_b5

    goto/16 :goto_1cf

    :cond_b5
    iget v3, v0, Lf7/h;->l:I

    const/high16 v7, 0x43340000    # 180.0f

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    double-to-float v7, v7

    const/high16 v8, 0x43b40000    # 360.0f

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    double-to-float v8, v8

    const/16 v9, 0x24

    int-to-float v10, v9

    div-float v10, v7, v10

    const/16 v11, 0x48

    int-to-float v12, v11

    div-float v12, v8, v12

    const/16 v13, 0x3e70

    new-array v13, v13, [F

    const/16 v14, 0x29a0

    new-array v14, v14, [F

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_de
    if-ge v15, v9, :cond_1ba

    int-to-float v9, v15

    mul-float v9, v9, v10

    const/high16 v18, 0x40000000    # 2.0f

    div-float v19, v7, v18

    sub-float v9, v9, v19

    add-int/lit8 v5, v15, 0x1

    int-to-float v6, v5

    mul-float v6, v6, v10

    sub-float v6, v6, v19

    const/4 v11, 0x0

    :goto_f1
    const/16 v4, 0x49

    if-ge v11, v4, :cond_1ad

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v22, v7

    move/from16 v4, v16

    move/from16 v5, v17

    const/4 v6, 0x0

    :goto_100
    const/4 v7, 0x2

    if-ge v6, v7, :cond_192

    if-nez v6, :cond_109

    move v7, v9

    :goto_106
    move/from16 v23, v8

    goto :goto_10c

    :cond_109
    move/from16 v7, v21

    goto :goto_106

    :goto_10c
    int-to-float v8, v11

    mul-float v8, v8, v12

    const v16, 0x40490fdb    # (float)Math.PI

    add-float v16, v8, v16

    div-float v17, v23, v18

    move/from16 v24, v8

    sub-float v8, v16, v17

    add-int/lit8 v16, v4, 0x1

    move/from16 v25, v9

    const/high16 v9, 0x42480000    # 50.0f

    move/from16 v26, v10

    float-to-double v9, v9

    move-wide/from16 v27, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v29

    mul-double v29, v29, v27

    move-wide/from16 v31, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double v9, v9, v29

    double-to-float v9, v9

    neg-float v9, v9

    aput v9, v13, v4

    add-int/lit8 v9, v4, 0x2

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v29

    move-wide/from16 v33, v7

    mul-double v7, v29, v27

    double-to-float v7, v7

    aput v7, v13, v16

    add-int/lit8 v7, v4, 0x3

    invoke-static/range {v31 .. v32}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v27

    invoke-static/range {v33 .. v34}, Ljava/lang/Math;->cos(D)D

    move-result-wide v27

    move v10, v9

    mul-double v8, v27, v16

    double-to-float v8, v8

    aput v8, v13, v10

    add-int/lit8 v8, v5, 0x1

    div-float v9, v24, v23

    aput v9, v14, v5

    add-int/lit8 v9, v5, 0x2

    add-int v10, v15, v6

    int-to-float v10, v10

    mul-float v10, v10, v26

    div-float v10, v10, v22

    aput v10, v14, v8

    if-nez v11, :cond_16d

    if-eqz v6, :cond_170

    :cond_16d
    const/16 v8, 0x48

    goto :goto_173

    :cond_170
    const/16 v8, 0x48

    goto :goto_178

    :goto_173
    if-ne v11, v8, :cond_185

    const/4 v10, 0x1

    if-ne v6, v10, :cond_185

    :goto_178
    const/4 v10, 0x3

    invoke-static {v13, v4, v13, v7, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v4, v4, 0x6

    const/4 v10, 0x2

    invoke-static {v14, v5, v14, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x4

    goto :goto_188

    :cond_185
    const/4 v10, 0x2

    move v4, v7

    move v5, v9

    :goto_188
    add-int/lit8 v6, v6, 0x1

    move/from16 v8, v23

    move/from16 v9, v25

    move/from16 v10, v26

    goto/16 :goto_100

    :cond_192
    move/from16 v23, v8

    move/from16 v25, v9

    move/from16 v26, v10

    const/16 v8, 0x48

    const/4 v10, 0x2

    add-int/lit8 v11, v11, 0x1

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v5, v20

    move/from16 v6, v21

    move/from16 v7, v22

    move/from16 v8, v23

    move/from16 v10, v26

    goto/16 :goto_f1

    :cond_1ad
    move/from16 v20, v5

    move/from16 v15, v20

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v9, 0x24

    const/16 v11, 0x48

    goto/16 :goto_de

    :cond_1ba
    new-instance v4, Lf7/d$b;

    const/4 v5, 0x0

    const/4 v10, 0x1

    invoke-direct {v4, v5, v13, v14, v10}, Lf7/d$b;-><init>(I[F[FI)V

    new-instance v7, Lf7/d;

    new-instance v6, Lf7/d$a;

    new-array v8, v10, [Lf7/d$b;

    aput-object v4, v8, v5

    invoke-direct {v6, v8}, Lf7/d$a;-><init>([Lf7/d$b;)V

    invoke-direct {v7, v6, v6, v3}, Lf7/d;-><init>(Lf7/d$a;Lf7/d$a;I)V

    :goto_1cf
    iget-object v3, v0, Lf7/h;->f:Ld7/f0;

    invoke-virtual {v3, v7, v1, v2}, Ld7/f0;->a(Ljava/lang/Object;J)V

    return-void
.end method

.method public final b(J[F)V
    .registers 5

    iget-object v0, p0, Lf7/h;->d:Lf7/c;

    iget-object v0, v0, Lf7/c;->c:Ld7/f0;

    invoke-virtual {v0, p3, p1, p2}, Ld7/f0;->a(Ljava/lang/Object;J)V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lf7/h;->e:Ld7/f0;

    invoke-virtual {v0}, Ld7/f0;->b()V

    iget-object v0, p0, Lf7/h;->d:Lf7/c;

    iget-object v1, v0, Lf7/c;->c:Ld7/f0;

    invoke-virtual {v1}, Ld7/f0;->b()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lf7/c;->d:Z

    iget-object v0, p0, Lf7/h;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public final d([F)V
    .registers 23

    move-object/from16 v1, p0

    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    invoke-static {}, Ld7/j;->c()V

    iget-object v0, v1, Lf7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_cf

    iget-object v0, v1, Lf7/h;->j:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    invoke-static {}, Ld7/j;->c()V

    iget-object v0, v1, Lf7/h;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, v1, Lf7/h;->g:[F

    invoke-static {v0, v3}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    :cond_2d
    iget-object v0, v1, Lf7/h;->j:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v5

    iget-object v7, v1, Lf7/h;->e:Ld7/f0;

    monitor-enter v7

    :try_start_36
    invoke-virtual {v7, v5, v6, v3}, Ld7/f0;->d(JZ)Ljava/lang/Object;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_cc

    monitor-exit v7

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_94

    iget-object v7, v1, Lf7/h;->d:Lf7/c;

    iget-object v8, v1, Lf7/h;->g:[F

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iget-object v0, v7, Lf7/c;->c:Ld7/f0;

    invoke-virtual {v0, v9, v10}, Ld7/f0;->e(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    if-nez v0, :cond_52

    goto :goto_94

    :cond_52
    iget-object v9, v7, Lf7/c;->b:[F

    aget v10, v0, v3

    aget v11, v0, v2

    neg-float v11, v11

    aget v0, v0, v4

    neg-float v0, v0

    invoke-static {v10, v11, v0}, Landroid/opengl/Matrix;->length(FFF)F

    move-result v12

    const/4 v13, 0x0

    cmpl-float v13, v12, v13

    if-eqz v13, :cond_7a

    float-to-double v13, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v13

    double-to-float v13, v13

    div-float/2addr v10, v12

    div-float/2addr v11, v12

    div-float v14, v0, v12

    move v12, v10

    const/4 v10, 0x0

    move/from16 v20, v13

    move v13, v11

    move/from16 v11, v20

    invoke-static/range {v9 .. v14}, Landroid/opengl/Matrix;->setRotateM([FIFFFF)V

    goto :goto_7d

    :cond_7a
    invoke-static {v9, v3}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    :goto_7d
    iget-boolean v0, v7, Lf7/c;->d:Z

    if-nez v0, :cond_8a

    iget-object v0, v7, Lf7/c;->a:[F

    iget-object v9, v7, Lf7/c;->b:[F

    invoke-static {v0, v9}, Lf7/c;->a([F[F)V

    iput-boolean v2, v7, Lf7/c;->d:Z

    :cond_8a
    iget-object v10, v7, Lf7/c;->a:[F

    iget-object v12, v7, Lf7/c;->b:[F

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    :cond_94
    :goto_94
    iget-object v0, v1, Lf7/h;->f:Ld7/f0;

    invoke-virtual {v0, v5, v6}, Ld7/f0;->e(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf7/d;

    if-eqz v0, :cond_cf

    iget-object v5, v1, Lf7/h;->c:Lf7/f;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lf7/f;->a(Lf7/d;)Z

    move-result v6

    if-nez v6, :cond_aa

    goto :goto_cf

    :cond_aa
    iget v6, v0, Lf7/d;->c:I

    iput v6, v5, Lf7/f;->a:I

    new-instance v6, Lf7/f$a;

    iget-object v7, v0, Lf7/d;->a:Lf7/d$a;

    iget-object v7, v7, Lf7/d$a;->a:[Lf7/d$b;

    aget-object v7, v7, v3

    invoke-direct {v6, v7}, Lf7/f$a;-><init>(Lf7/d$b;)V

    iput-object v6, v5, Lf7/f;->b:Lf7/f$a;

    iget-boolean v5, v0, Lf7/d;->d:Z

    if-eqz v5, :cond_c0

    goto :goto_cf

    :cond_c0
    new-instance v5, Lf7/f$a;

    iget-object v0, v0, Lf7/d;->b:Lf7/d$a;

    iget-object v0, v0, Lf7/d$a;->a:[Lf7/d$b;

    aget-object v0, v0, v3

    invoke-direct {v5, v0}, Lf7/f$a;-><init>(Lf7/d$b;)V

    goto :goto_cf

    :catchall_cc
    move-exception v0

    :try_start_cd
    monitor-exit v7
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_cc

    throw v0

    :cond_cf
    :goto_cf
    iget-object v8, v1, Lf7/h;->h:[F

    iget-object v12, v1, Lf7/h;->g:[F

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v8 .. v13}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    iget-object v0, v1, Lf7/h;->c:Lf7/f;

    iget v5, v1, Lf7/h;->i:I

    iget-object v6, v1, Lf7/h;->h:[F

    iget-object v7, v0, Lf7/f;->b:Lf7/f$a;

    if-nez v7, :cond_e6

    return-void

    :cond_e6
    iget v8, v0, Lf7/f;->c:I

    invoke-static {v8}, Landroid/opengl/GLES20;->glUseProgram(I)V

    invoke-static {}, Ld7/j;->c()V

    iget v8, v0, Lf7/f;->f:I

    invoke-static {v8}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v8, v0, Lf7/f;->g:I

    invoke-static {v8}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    invoke-static {}, Ld7/j;->c()V

    iget v8, v0, Lf7/f;->a:I

    if-ne v8, v2, :cond_102

    sget-object v4, Lf7/f;->l:[F

    goto :goto_109

    :cond_102
    if-ne v8, v4, :cond_107

    sget-object v4, Lf7/f;->m:[F

    goto :goto_109

    :cond_107
    sget-object v4, Lf7/f;->k:[F

    :goto_109
    iget v8, v0, Lf7/f;->e:I

    invoke-static {v8, v2, v3, v4, v3}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    iget v4, v0, Lf7/f;->d:I

    invoke-static {v4, v2, v3, v6, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const v2, 0x84c0

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const v2, 0x8d65

    invoke-static {v2, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v2, v0, Lf7/f;->h:I

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    invoke-static {}, Ld7/j;->c()V

    iget v8, v0, Lf7/f;->f:I

    const/16 v12, 0xc

    iget-object v13, v7, Lf7/f$a;->b:Ljava/nio/FloatBuffer;

    const/4 v9, 0x3

    const/16 v10, 0x1406

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    invoke-static {}, Ld7/j;->c()V

    iget v14, v0, Lf7/f;->g:I

    const/16 v18, 0x8

    iget-object v2, v7, Lf7/f$a;->c:Ljava/nio/FloatBuffer;

    const/4 v15, 0x2

    const/16 v16, 0x1406

    const/16 v17, 0x0

    move-object/from16 v19, v2

    invoke-static/range {v14 .. v19}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    invoke-static {}, Ld7/j;->c()V

    iget v2, v7, Lf7/f$a;->d:I

    iget v4, v7, Lf7/f$a;->a:I

    invoke-static {v2, v3, v4}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    invoke-static {}, Ld7/j;->c()V

    iget v2, v0, Lf7/f;->f:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    iget v0, v0, Lf7/f;->g:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    return-void
.end method

.method public final e()Landroid/graphics/SurfaceTexture;
    .registers 6

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v0, v0, v1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    invoke-static {}, Ld7/j;->c()V

    iget-object v0, p0, Lf7/h;->c:Lf7/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "\n"

    sget-object v2, Lf7/f;->i:[Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lf7/f;->j:[Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ld7/j;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->c:I

    const-string v2, "uMvpMatrix"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->d:I

    iget v1, v0, Lf7/f;->c:I

    const-string v2, "uTexMatrix"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->e:I

    iget v1, v0, Lf7/f;->c:I

    const-string v2, "aPosition"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->f:I

    iget v1, v0, Lf7/f;->c:I

    const-string v2, "aTexCoords"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->g:I

    iget v1, v0, Lf7/f;->c:I

    const-string v2, "uTexture"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lf7/f;->h:I

    invoke-static {}, Ld7/j;->c()V

    const/4 v0, 0x1

    new-array v1, v0, [I

    invoke-static {v1}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGenTextures(ILjava/nio/IntBuffer;)V

    const/4 v0, 0x0

    aget v2, v1, v0

    const v3, 0x8d65

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v2, 0x2801

    const/16 v4, 0x2601

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2800

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2802

    const v4, 0x812f

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2803

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    invoke-static {}, Ld7/j;->c()V

    aget v0, v1, v0

    iput v0, p0, Lf7/h;->i:I

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lf7/h;->i:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lf7/h;->j:Landroid/graphics/SurfaceTexture;

    new-instance v1, Lf7/g;

    invoke-direct {v1, p0}, Lf7/g;-><init>(Lf7/h;)V

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    iget-object v0, p0, Lf7/h;->j:Landroid/graphics/SurfaceTexture;

    return-object v0
.end method

###### Class f7.g (f7.g)
.class public final synthetic Lf7/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic a:Lf7/h;


# direct methods
.method public synthetic constructor <init>(Lf7/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf7/g;->a:Lf7/h;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .registers 3

    iget-object p1, p0, Lf7/g;->a:Lf7/h;

    iget-object p1, p1, Lf7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
