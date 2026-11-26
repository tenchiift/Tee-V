###### Class n4.h (n4.h)
.class public final Ln4/h;
.super Ln4/e;


# instance fields
.field public b:Z

.field public final c:Lcom/google/android/gms/common/api/internal/z;

.field public final d:[Z

.field public final e:Ln4/k;

.field public final f:Ln4/k;

.field public final g:Ln4/k;

.field public final h:Ln4/k;

.field public final i:Ln4/k;

.field public final j:Ln4/h$a;

.field public k:J

.field public l:J

.field public final m:Lb5/m;


# direct methods
.method public constructor <init>(Li4/m;Lcom/google/android/gms/common/api/internal/z;)V
    .registers 4

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    iput-object p2, p0, Ln4/h;->c:Lcom/google/android/gms/common/api/internal/z;

    const/4 p2, 0x3

    new-array p2, p2, [Z

    iput-object p2, p0, Ln4/h;->d:[Z

    new-instance p2, Ln4/k;

    const/16 v0, 0x20

    invoke-direct {p2, v0}, Ln4/k;-><init>(I)V

    iput-object p2, p0, Ln4/h;->e:Ln4/k;

    new-instance p2, Ln4/k;

    const/16 v0, 0x21

    invoke-direct {p2, v0}, Ln4/k;-><init>(I)V

    iput-object p2, p0, Ln4/h;->f:Ln4/k;

    new-instance p2, Ln4/k;

    const/16 v0, 0x22

    invoke-direct {p2, v0}, Ln4/k;-><init>(I)V

    iput-object p2, p0, Ln4/h;->g:Ln4/k;

    new-instance p2, Ln4/k;

    const/16 v0, 0x27

    invoke-direct {p2, v0}, Ln4/k;-><init>(I)V

    iput-object p2, p0, Ln4/h;->h:Ln4/k;

    new-instance p2, Ln4/k;

    const/16 v0, 0x28

    invoke-direct {p2, v0}, Ln4/k;-><init>(I)V

    iput-object p2, p0, Ln4/h;->i:Ln4/k;

    new-instance p2, Ln4/h$a;

    invoke-direct {p2, p1}, Ln4/h$a;-><init>(Li4/m;)V

    iput-object p2, p0, Ln4/h;->j:Ln4/h$a;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/h;->m:Lb5/m;

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 43

    move-object/from16 v0, p0

    :cond_2
    move-object/from16 v1, p1

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_3d4

    iget v2, v1, Lb5/m;->b:I

    iget v3, v1, Lb5/m;->c:I

    iget-object v4, v1, Lb5/m;->a:[B

    iget-wide v5, v0, Ln4/h;->k:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Ln4/h;->k:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v5

    iget-object v6, v0, Ln4/e;->a:Li4/m;

    invoke-interface {v6, v5, v1}, Li4/m;->i(ILb5/m;)V

    :goto_23
    if-ge v2, v3, :cond_2

    iget-object v5, v0, Ln4/h;->d:[Z

    invoke-static {v4, v2, v3, v5}, Lb5/k;->b([BII[Z)I

    move-result v5

    if-ne v5, v3, :cond_31

    invoke-virtual {v0, v2, v4, v3}, Ln4/h;->e(I[BI)V

    return-void

    :cond_31
    add-int/lit8 v7, v5, 0x3

    aget-byte v8, v4, v7

    and-int/lit8 v8, v8, 0x7e

    const/4 v9, 0x1

    shr-int/2addr v8, v9

    sub-int v10, v5, v2

    if-lez v10, :cond_40

    invoke-virtual {v0, v2, v4, v5}, Ln4/h;->e(I[BI)V

    :cond_40
    sub-int v2, v3, v5

    iget-wide v11, v0, Ln4/h;->k:J

    int-to-long v13, v2

    sub-long/2addr v11, v13

    if-gez v10, :cond_4a

    neg-int v10, v10

    goto :goto_4b

    :cond_4a
    const/4 v10, 0x0

    :goto_4b
    iget-wide v13, v0, Ln4/h;->l:J

    iget-boolean v15, v0, Ln4/h;->b:Z

    iget-object v9, v0, Ln4/h;->j:Ln4/h$a;

    iget-object v5, v0, Ln4/h;->e:Ln4/k;

    iget-object v1, v0, Ln4/h;->f:Ln4/k;

    move/from16 v16, v2

    iget-object v2, v0, Ln4/h;->g:Ln4/k;

    move/from16 v19, v3

    if-eqz v15, :cond_b9

    iget-boolean v15, v9, Ln4/h$a;->j:Z

    if-eqz v15, :cond_70

    iget-boolean v15, v9, Ln4/h$a;->g:Z

    if-eqz v15, :cond_70

    iget-boolean v15, v9, Ln4/h$a;->c:Z

    iput-boolean v15, v9, Ln4/h$a;->m:Z

    const/4 v15, 0x0

    iput-boolean v15, v9, Ln4/h$a;->j:Z

    :cond_6c
    move-object/from16 v20, v4

    const/4 v15, 0x5

    goto :goto_b1

    :cond_70
    iget-boolean v15, v9, Ln4/h$a;->h:Z

    if-nez v15, :cond_78

    iget-boolean v15, v9, Ln4/h$a;->g:Z

    if-eqz v15, :cond_6c

    :cond_78
    iget-boolean v15, v9, Ln4/h$a;->i:Z

    move-object/from16 v20, v4

    if-eqz v15, :cond_a1

    const/4 v15, 0x5

    iget-wide v3, v9, Ln4/h$a;->b:J

    move-wide/from16 v21, v3

    sub-long v3, v11, v21

    long-to-int v4, v3

    add-int v28, v16, v4

    iget-boolean v3, v9, Ln4/h$a;->m:Z

    move/from16 v26, v3

    iget-wide v3, v9, Ln4/h$a;->k:J

    sub-long v3, v21, v3

    long-to-int v4, v3

    iget-object v3, v9, Ln4/h$a;->a:Li4/m;

    move-object/from16 v23, v3

    move/from16 v27, v4

    iget-wide v3, v9, Ln4/h$a;->l:J

    const/16 v29, 0x0

    move-wide/from16 v24, v3

    invoke-interface/range {v23 .. v29}, Li4/m;->g(JIII[B)V

    goto :goto_a2

    :cond_a1
    const/4 v15, 0x5

    :goto_a2
    iget-wide v3, v9, Ln4/h$a;->b:J

    iput-wide v3, v9, Ln4/h$a;->k:J

    iget-wide v3, v9, Ln4/h$a;->e:J

    iput-wide v3, v9, Ln4/h$a;->l:J

    const/4 v3, 0x1

    iput-boolean v3, v9, Ln4/h$a;->i:Z

    iget-boolean v3, v9, Ln4/h$a;->c:Z

    iput-boolean v3, v9, Ln4/h$a;->m:Z

    :cond_b1
    :goto_b1
    move/from16 v21, v7

    move/from16 v22, v8

    const/16 v17, 0x5

    goto/16 :goto_321

    :cond_b9
    move-object/from16 v20, v4

    const/4 v15, 0x5

    invoke-virtual {v5, v10}, Ln4/k;->b(I)Z

    invoke-virtual {v1, v10}, Ln4/k;->b(I)Z

    invoke-virtual {v2, v10}, Ln4/k;->b(I)Z

    iget-boolean v3, v5, Ln4/k;->c:Z

    if-eqz v3, :cond_b1

    iget-boolean v3, v1, Ln4/k;->c:Z

    if-eqz v3, :cond_b1

    iget-boolean v3, v2, Ln4/k;->c:Z

    if-eqz v3, :cond_b1

    iget v3, v5, Ln4/k;->e:I

    iget v4, v1, Ln4/k;->e:I

    add-int/2addr v4, v3

    const/16 v17, 0x5

    iget v15, v2, Ln4/k;->e:I

    add-int/2addr v4, v15

    new-array v4, v4, [B

    iget-object v15, v5, Ln4/k;->d:[B

    move/from16 v21, v7

    const/4 v7, 0x0

    invoke-static {v15, v7, v4, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v1, Ln4/k;->d:[B

    iget v15, v5, Ln4/k;->e:I

    move/from16 v22, v8

    iget v8, v1, Ln4/k;->e:I

    invoke-static {v3, v7, v4, v15, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v2, Ln4/k;->d:[B

    iget v8, v5, Ln4/k;->e:I

    iget v15, v1, Ln4/k;->e:I

    add-int/2addr v8, v15

    iget v15, v2, Ln4/k;->e:I

    invoke-static {v3, v7, v4, v8, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v1, Ln4/k;->d:[B

    iget v7, v1, Ln4/k;->e:I

    invoke-static {v7, v3}, Lb5/k;->e(I[B)I

    new-instance v3, Lb5/l;

    iget-object v7, v1, Ln4/k;->d:[B

    array-length v8, v7

    invoke-direct {v3, v7, v8}, Lb5/l;-><init>([BI)V

    const/16 v7, 0x2c

    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    const/4 v7, 0x3

    invoke-virtual {v3, v7}, Lb5/l;->f(I)I

    move-result v8

    const/4 v15, 0x1

    invoke-virtual {v3, v15}, Lb5/l;->l(I)V

    const/16 v15, 0x58

    invoke-virtual {v3, v15}, Lb5/l;->l(I)V

    const/16 v15, 0x8

    invoke-virtual {v3, v15}, Lb5/l;->l(I)V

    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_125
    if-ge v15, v8, :cond_13a

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v25

    if-eqz v25, :cond_12f

    add-int/lit8 v7, v7, 0x59

    :cond_12f
    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v25

    if-eqz v25, :cond_137

    add-int/lit8 v7, v7, 0x8

    :cond_137
    add-int/lit8 v15, v15, 0x1

    goto :goto_125

    :cond_13a
    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    const/4 v7, 0x2

    if-lez v8, :cond_147

    rsub-int/lit8 v15, v8, 0x8

    mul-int/lit8 v15, v15, 0x2

    invoke-virtual {v3, v15}, Lb5/l;->l(I)V

    :cond_147
    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v15

    const/4 v7, 0x3

    if-ne v15, v7, :cond_156

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    goto :goto_157

    :cond_156
    const/4 v7, 0x1

    :goto_157
    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v26

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v27

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v18

    if-eqz v18, :cond_198

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v28

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v29

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v30

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v31

    if-eq v15, v7, :cond_180

    const/4 v7, 0x2

    if-ne v15, v7, :cond_17b

    goto :goto_180

    :cond_17b
    const/4 v7, 0x1

    :goto_17c
    move-object/from16 v32, v4

    const/4 v4, 0x1

    goto :goto_182

    :cond_180
    :goto_180
    const/4 v7, 0x2

    goto :goto_17c

    :goto_182
    if-ne v15, v4, :cond_186

    const/4 v4, 0x2

    goto :goto_187

    :cond_186
    const/4 v4, 0x1

    :goto_187
    add-int v28, v28, v29

    mul-int v28, v28, v7

    sub-int v26, v26, v28

    add-int v30, v30, v31

    mul-int v30, v30, v4

    sub-int v27, v27, v30

    :goto_193
    move/from16 v36, v26

    move/from16 v37, v27

    goto :goto_19b

    :cond_198
    move-object/from16 v32, v4

    goto :goto_193

    :goto_19b
    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v4

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v7

    if-eqz v7, :cond_1ad

    const/4 v7, 0x0

    goto :goto_1ae

    :cond_1ad
    move v7, v8

    :goto_1ae
    if-gt v7, v8, :cond_1bc

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    add-int/lit8 v7, v7, 0x1

    goto :goto_1ae

    :cond_1bc
    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v7

    if-eqz v7, :cond_224

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v7

    if-eqz v7, :cond_224

    const/4 v7, 0x0

    :goto_1db
    const/4 v8, 0x4

    if-ge v7, v8, :cond_224

    const/4 v15, 0x0

    const/16 v26, 0x4

    :goto_1e1
    const/4 v8, 0x6

    if-ge v15, v8, :cond_21c

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v8

    if-nez v8, :cond_1f3

    invoke-virtual {v3}, Lb5/l;->g()I

    move/from16 v27, v4

    move/from16 v28, v15

    :cond_1f1
    const/4 v4, 0x3

    goto :goto_212

    :cond_1f3
    shl-int/lit8 v8, v7, 0x1

    add-int/lit8 v8, v8, 0x4

    move/from16 v27, v4

    const/4 v4, 0x1

    shl-int v8, v4, v8

    move/from16 v28, v15

    const/16 v15, 0x40

    invoke-static {v15, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-le v7, v4, :cond_209

    invoke-virtual {v3}, Lb5/l;->h()I

    :cond_209
    const/4 v4, 0x0

    :goto_20a
    if-ge v4, v8, :cond_1f1

    invoke-virtual {v3}, Lb5/l;->h()I

    add-int/lit8 v4, v4, 0x1

    goto :goto_20a

    :goto_212
    if-ne v7, v4, :cond_216

    const/4 v8, 0x3

    goto :goto_217

    :cond_216
    const/4 v8, 0x1

    :goto_217
    add-int v15, v28, v8

    move/from16 v4, v27

    goto :goto_1e1

    :cond_21c
    move/from16 v27, v4

    const/4 v4, 0x3

    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v27

    goto :goto_1db

    :cond_224
    move/from16 v27, v4

    const/4 v7, 0x2

    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v4

    if-eqz v4, :cond_240

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3}, Lb5/l;->g()I

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    goto :goto_241

    :cond_240
    const/4 v4, 0x1

    :goto_241
    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v7

    const/4 v8, 0x0

    const/4 v15, 0x0

    const/16 v40, 0x0

    :goto_249
    if-ge v8, v7, :cond_2ab

    if-eqz v8, :cond_251

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v15

    :cond_251
    if-eqz v15, :cond_277

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->g()I

    move/from16 v24, v7

    move/from16 v7, v40

    const/4 v4, 0x0

    :goto_25e
    if-gt v4, v7, :cond_272

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v26

    if-eqz v26, :cond_26d

    move/from16 v26, v4

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    goto :goto_26f

    :cond_26d
    move/from16 v26, v4

    :goto_26f
    add-int/lit8 v4, v26, 0x1

    goto :goto_25e

    :cond_272
    move/from16 v40, v7

    move/from16 v28, v8

    goto :goto_2a5

    :cond_277
    move/from16 v24, v7

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v4

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v7

    add-int v26, v4, v7

    move/from16 v28, v8

    const/4 v8, 0x0

    :goto_286
    if-ge v8, v4, :cond_296

    invoke-virtual {v3}, Lb5/l;->g()I

    move/from16 v29, v4

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v29

    goto :goto_286

    :cond_296
    const/4 v8, 0x0

    :goto_297
    const/4 v4, 0x1

    if-ge v8, v7, :cond_2a3

    invoke-virtual {v3}, Lb5/l;->g()I

    invoke-virtual {v3, v4}, Lb5/l;->l(I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_297

    :cond_2a3
    move/from16 v40, v26

    :goto_2a5
    add-int/lit8 v8, v28, 0x1

    move/from16 v7, v24

    const/4 v4, 0x1

    goto :goto_249

    :cond_2ab
    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v4

    if-eqz v4, :cond_2c0

    const/4 v4, 0x0

    :goto_2b2
    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v7

    if-ge v4, v7, :cond_2c0

    add-int/lit8 v7, v27, 0x5

    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2b2

    :cond_2c0
    const/4 v7, 0x2

    invoke-virtual {v3, v7}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v4

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v4, :cond_30d

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v4

    if-eqz v4, :cond_30d

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lb5/l;->f(I)I

    move-result v4

    const/16 v8, 0xff

    if-ne v4, v8, :cond_2f1

    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Lb5/l;->f(I)I

    move-result v4

    invoke-virtual {v3, v8}, Lb5/l;->f(I)I

    move-result v3

    if-eqz v4, :cond_2ee

    if-eqz v3, :cond_2ee

    int-to-float v4, v4

    int-to-float v3, v3

    div-float v7, v4, v3

    :cond_2ee
    :goto_2ee
    move/from16 v39, v7

    goto :goto_30f

    :cond_2f1
    const/16 v3, 0x11

    if-ge v4, v3, :cond_2fa

    sget-object v3, Lb5/k;->b:[F

    aget v7, v3, v4

    goto :goto_2ee

    :cond_2fa
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "Unexpected aspect_ratio_idc value: "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "H265Reader"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30d
    const/high16 v39, 0x3f800000    # 1.0f

    :goto_30f
    const-wide/16 v34, -0x1

    invoke-static/range {v32 .. v32}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v38

    const-string v33, "video/hevc"

    invoke-static/range {v33 .. v39}, Lcom/google/android/exoplayer/MediaFormat;->h(Ljava/lang/String;JIILjava/util/List;F)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v3

    invoke-interface {v6, v3}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    const/4 v4, 0x1

    iput-boolean v4, v0, Ln4/h;->b:Z

    :goto_321
    iget-object v3, v0, Ln4/h;->h:Ln4/k;

    invoke-virtual {v3, v10}, Ln4/k;->b(I)Z

    move-result v4

    iget-object v7, v0, Ln4/h;->c:Lcom/google/android/gms/common/api/internal/z;

    iget-object v8, v0, Ln4/h;->m:Lb5/m;

    if-eqz v4, :cond_341

    iget-object v4, v3, Ln4/k;->d:[B

    iget v15, v3, Ln4/k;->e:I

    invoke-static {v15, v4}, Lb5/k;->e(I[B)I

    move-result v4

    iget-object v15, v3, Ln4/k;->d:[B

    invoke-virtual {v8, v4, v15}, Lb5/m;->u(I[B)V

    const/4 v15, 0x5

    invoke-virtual {v8, v15}, Lb5/m;->x(I)V

    invoke-virtual {v7, v13, v14, v8}, Lcom/google/android/gms/common/api/internal/z;->b(JLb5/m;)V

    :cond_341
    iget-object v4, v0, Ln4/h;->i:Ln4/k;

    invoke-virtual {v4, v10}, Ln4/k;->b(I)Z

    move-result v10

    if-eqz v10, :cond_35d

    iget-object v10, v4, Ln4/k;->d:[B

    iget v15, v4, Ln4/k;->e:I

    invoke-static {v15, v10}, Lb5/k;->e(I[B)I

    move-result v10

    iget-object v15, v4, Ln4/k;->d:[B

    invoke-virtual {v8, v10, v15}, Lb5/m;->u(I[B)V

    const/4 v15, 0x5

    invoke-virtual {v8, v15}, Lb5/m;->x(I)V

    invoke-virtual {v7, v13, v14, v8}, Lcom/google/android/gms/common/api/internal/z;->b(JLb5/m;)V

    :cond_35d
    iget-wide v7, v0, Ln4/h;->l:J

    iget-boolean v10, v0, Ln4/h;->b:Z

    if-eqz v10, :cond_3b9

    const/4 v15, 0x0

    iput-boolean v15, v9, Ln4/h$a;->g:Z

    iput-boolean v15, v9, Ln4/h$a;->h:Z

    iput-wide v7, v9, Ln4/h$a;->e:J

    iput v15, v9, Ln4/h$a;->d:I

    iput-wide v11, v9, Ln4/h$a;->b:J

    const/16 v1, 0x20

    move/from16 v7, v22

    if-lt v7, v1, :cond_3a1

    iget-boolean v1, v9, Ln4/h$a;->j:Z

    if-nez v1, :cond_38f

    iget-boolean v1, v9, Ln4/h$a;->i:Z

    if-eqz v1, :cond_38f

    iget-boolean v14, v9, Ln4/h$a;->m:Z

    iget-wide v1, v9, Ln4/h$a;->k:J

    sub-long/2addr v11, v1

    long-to-int v15, v11

    iget-object v11, v9, Ln4/h$a;->a:Li4/m;

    iget-wide v12, v9, Ln4/h$a;->l:J

    const/16 v17, 0x0

    invoke-interface/range {v11 .. v17}, Li4/m;->g(JIII[B)V

    const/4 v15, 0x0

    iput-boolean v15, v9, Ln4/h$a;->i:Z

    goto :goto_390

    :cond_38f
    const/4 v15, 0x0

    :goto_390
    const/16 v1, 0x22

    if-gt v7, v1, :cond_39f

    iget-boolean v1, v9, Ln4/h$a;->j:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iput-boolean v1, v9, Ln4/h$a;->h:Z

    iput-boolean v2, v9, Ln4/h$a;->j:Z

    :goto_39c
    const/16 v8, 0x10

    goto :goto_3a4

    :cond_39f
    const/4 v2, 0x1

    goto :goto_39c

    :cond_3a1
    const/4 v2, 0x1

    const/4 v15, 0x0

    goto :goto_39c

    :goto_3a4
    if-lt v7, v8, :cond_3ac

    const/16 v1, 0x15

    if-gt v7, v1, :cond_3ac

    const/4 v1, 0x1

    goto :goto_3ad

    :cond_3ac
    const/4 v1, 0x0

    :goto_3ad
    iput-boolean v1, v9, Ln4/h$a;->c:Z

    if-nez v1, :cond_3b5

    const/16 v1, 0x9

    if-gt v7, v1, :cond_3b6

    :cond_3b5
    const/4 v15, 0x1

    :cond_3b6
    iput-boolean v15, v9, Ln4/h$a;->f:Z

    goto :goto_3c4

    :cond_3b9
    move/from16 v7, v22

    invoke-virtual {v5, v7}, Ln4/k;->d(I)V

    invoke-virtual {v1, v7}, Ln4/k;->d(I)V

    invoke-virtual {v2, v7}, Ln4/k;->d(I)V

    :goto_3c4
    invoke-virtual {v3, v7}, Ln4/k;->d(I)V

    invoke-virtual {v4, v7}, Ln4/k;->d(I)V

    move-object/from16 v1, p1

    move/from16 v3, v19

    move-object/from16 v4, v20

    move/from16 v2, v21

    goto/16 :goto_23

    :cond_3d4
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/h;->l:J

    return-void
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Ln4/h;->d:[Z

    invoke-static {v0}, Lb5/k;->a([Z)V

    iget-object v0, p0, Ln4/h;->e:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/h;->f:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/h;->g:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/h;->h:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/h;->i:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/h;->j:Ln4/h$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ln4/h$a;->f:Z

    iput-boolean v1, v0, Ln4/h$a;->g:Z

    iput-boolean v1, v0, Ln4/h$a;->h:Z

    iput-boolean v1, v0, Ln4/h$a;->i:Z

    iput-boolean v1, v0, Ln4/h$a;->j:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ln4/h;->k:J

    return-void
.end method

.method public final e(I[BI)V
    .registers 7

    iget-boolean v0, p0, Ln4/h;->b:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Ln4/h;->j:Ln4/h$a;

    iget-boolean v1, v0, Ln4/h$a;->f:Z

    if-eqz v1, :cond_35

    add-int/lit8 v1, p1, 0x2

    iget v2, v0, Ln4/h$a;->d:I

    sub-int/2addr v1, v2

    if-ge v1, p3, :cond_20

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0x80

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    iput-boolean v1, v0, Ln4/h$a;->g:Z

    iput-boolean v2, v0, Ln4/h$a;->f:Z

    goto :goto_35

    :cond_20
    sub-int v1, p3, p1

    add-int/2addr v1, v2

    iput v1, v0, Ln4/h$a;->d:I

    goto :goto_35

    :cond_26
    iget-object v0, p0, Ln4/h;->e:Ln4/k;

    invoke-virtual {v0, p1, p2, p3}, Ln4/k;->a(I[BI)V

    iget-object v0, p0, Ln4/h;->f:Ln4/k;

    invoke-virtual {v0, p1, p2, p3}, Ln4/k;->a(I[BI)V

    iget-object v0, p0, Ln4/h;->g:Ln4/k;

    invoke-virtual {v0, p1, p2, p3}, Ln4/k;->a(I[BI)V

    :cond_35
    :goto_35
    iget-object v0, p0, Ln4/h;->h:Ln4/k;

    invoke-virtual {v0, p1, p2, p3}, Ln4/k;->a(I[BI)V

    iget-object v0, p0, Ln4/h;->i:Ln4/k;

    invoke-virtual {v0, p1, p2, p3}, Ln4/k;->a(I[BI)V

    return-void
.end method

###### Class n4.h.a (n4.h$a)
.class public final Ln4/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Li4/m;

.field public b:J

.field public c:Z

.field public d:I

.field public e:J

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:J

.field public l:J

.field public m:Z


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/h$a;->a:Li4/m;

    return-void
.end method
