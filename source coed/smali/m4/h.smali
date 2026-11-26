###### Class m4.h (m4.h)
.class public final Lm4/h;
.super Lm4/f;

# interfaces
.implements Li4/l;


# instance fields
.field public f:Lm4/h$a;

.field public g:I

.field public h:J

.field public i:Z

.field public final j:Lm4/d;

.field public k:J

.field public l:Lm4/i$c;

.field public m:Lm4/i$a;

.field public n:J

.field public o:J

.field public p:J

.field public q:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lm4/f;-><init>()V

    new-instance v0, Lm4/d;

    invoke-direct {v0}, Lm4/d;-><init>()V

    iput-object v0, p0, Lm4/h;->j:Lm4/d;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lm4/h;->k:J

    return-void
.end method


# virtual methods
.method public final b(Li4/b;Li4/j;)I
    .registers 48
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-wide v3, v1, Li4/b;->b:J

    iget-wide v5, v0, Lm4/h;->p:J

    iget-object v7, v0, Lm4/h;->j:Lm4/d;

    iget-object v15, v0, Lm4/f;->c:Lm4/c;

    const-wide/32 v16, 0xf4240

    const/4 v8, 0x4

    iget-object v9, v0, Lm4/f;->b:Lb5/m;

    const/4 v12, 0x0

    const/16 v19, 0x8

    const-wide/16 v21, -0x1

    const/4 v13, 0x1

    const-wide/16 v10, 0x0

    cmp-long v24, v5, v10

    if-nez v24, :cond_536

    iget-object v5, v0, Lm4/h;->f:Lm4/h$a;

    if-nez v5, :cond_470

    iput-wide v3, v0, Lm4/h;->n:J

    iget-object v5, v0, Lm4/h;->l:Lm4/i$c;

    if-nez v5, :cond_7e

    invoke-virtual {v15, v1, v9}, Lm4/c;->a(Li4/b;Lb5/m;)Z

    invoke-static {v13, v9, v12}, Lm4/i;->a(ILb5/m;Z)Z

    invoke-virtual {v9}, Lb5/m;->h()J

    invoke-virtual {v9}, Lb5/m;->n()I

    move-result v25

    invoke-virtual {v9}, Lb5/m;->h()J

    move-result-wide v26

    invoke-virtual {v9}, Lb5/m;->g()I

    invoke-virtual {v9}, Lb5/m;->g()I

    move-result v28

    invoke-virtual {v9}, Lb5/m;->g()I

    invoke-virtual {v9}, Lb5/m;->n()I

    move-result v5

    and-int/lit8 v6, v5, 0xf

    move-wide/from16 v32, v10

    int-to-double v10, v6

    const/4 v6, 0x1

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-int v10, v10

    and-int/lit16 v5, v5, 0xf0

    shr-int/2addr v5, v8

    move-object v11, v7

    const/16 v35, 0x1

    int-to-double v6, v5

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-virtual {v9}, Lb5/m;->n()I

    iget-object v6, v9, Lb5/m;->a:[B

    iget v7, v9, Lb5/m;->c:I

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v31

    new-instance v24, Lm4/i$c;

    move/from16 v30, v5

    move/from16 v29, v10

    invoke-direct/range {v24 .. v31}, Lm4/i$c;-><init>(IJIII[B)V

    move-object/from16 v5, v24

    iput-object v5, v0, Lm4/h;->l:Lm4/i$c;

    invoke-virtual {v9}, Lb5/m;->t()V

    goto :goto_83

    :cond_7e
    move-wide/from16 v32, v10

    const/16 v35, 0x1

    move-object v11, v7

    :goto_83
    iget-object v5, v0, Lm4/h;->m:Lm4/i$a;

    const/4 v7, 0x3

    if-nez v5, :cond_cc

    invoke-virtual {v15, v1, v9}, Lm4/c;->a(Li4/b;Lb5/m;)Z

    invoke-static {v7, v9, v12}, Lm4/i;->a(ILb5/m;Z)Z

    invoke-virtual {v9}, Lb5/m;->h()J

    move-result-wide v5

    long-to-int v6, v5

    invoke-virtual {v9, v6}, Lb5/m;->k(I)Ljava/lang/String;

    invoke-virtual {v9}, Lb5/m;->h()J

    move-result-wide v5

    long-to-int v10, v5

    new-array v10, v10, [Ljava/lang/String;

    const/4 v13, 0x0

    :goto_9e
    int-to-long v7, v13

    cmp-long v14, v7, v5

    if-gez v14, :cond_b1

    invoke-virtual {v9}, Lb5/m;->h()J

    move-result-wide v7

    long-to-int v8, v7

    invoke-virtual {v9, v8}, Lb5/m;->k(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v10, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_9e

    :cond_b1
    invoke-virtual {v9}, Lb5/m;->n()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_c4

    new-instance v5, Lm4/i$a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v5, v0, Lm4/h;->m:Lm4/i$a;

    invoke-virtual {v9}, Lb5/m;->t()V

    goto :goto_cc

    :cond_c4
    new-instance v1, Lc4/b0;

    const-string v2, "framing bit expected to be set"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_cc
    :goto_cc
    invoke-virtual {v15, v1, v9}, Lm4/c;->a(Li4/b;Lb5/m;)Z

    iget v5, v9, Lb5/m;->c:I

    new-array v7, v5, [B

    iget-object v6, v9, Lb5/m;->a:[B

    invoke-static {v6, v12, v7, v12, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, v0, Lm4/h;->l:Lm4/i$c;

    iget v5, v5, Lm4/i$c;->a:I

    const/4 v8, 0x5

    invoke-static {v8, v9, v12}, Lm4/i;->a(ILb5/m;Z)Z

    invoke-virtual {v9}, Lb5/m;->n()I

    move-result v6

    add-int/lit8 v10, v6, 0x1

    new-instance v13, Lm4/g;

    iget-object v6, v9, Lb5/m;->a:[B

    invoke-direct {v13, v6}, Lm4/g;-><init>([B)V

    iget v6, v9, Lb5/m;->b:I

    mul-int/lit8 v6, v6, 0x8

    invoke-virtual {v13, v6}, Lm4/g;->c(I)V

    const/4 v6, 0x0

    :goto_f5
    if-ge v6, v10, :cond_210

    const/16 v14, 0x18

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v12

    const v14, 0x564342

    if-ne v12, v14, :cond_1f5

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v12

    const/16 v14, 0x18

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v8

    new-array v14, v8, [J

    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v28

    if-nez v28, :cond_154

    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v28

    move-wide/from16 v29, v3

    const/4 v3, 0x0

    :goto_11d
    if-ge v3, v8, :cond_14e

    if-eqz v28, :cond_13b

    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v4

    if-eqz v4, :cond_136

    const/4 v4, 0x5

    invoke-virtual {v13, v4}, Lm4/g;->b(I)I

    move-result v27

    add-int/lit8 v4, v27, 0x1

    move/from16 v27, v3

    int-to-long v3, v4

    aput-wide v3, v14, v27

    :goto_133
    move/from16 v31, v5

    goto :goto_149

    :cond_136
    move/from16 v27, v3

    aput-wide v32, v14, v27

    goto :goto_133

    :cond_13b
    move/from16 v27, v3

    const/4 v4, 0x5

    invoke-virtual {v13, v4}, Lm4/g;->b(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    move/from16 v31, v5

    int-to-long v4, v3

    aput-wide v4, v14, v27

    :goto_149
    add-int/lit8 v3, v27, 0x1

    move/from16 v5, v31

    goto :goto_11d

    :cond_14e
    move/from16 v31, v5

    :cond_150
    move/from16 v28, v6

    const/4 v3, 0x4

    goto :goto_192

    :cond_154
    move-wide/from16 v29, v3

    move/from16 v31, v5

    const/4 v4, 0x5

    invoke-virtual {v13, v4}, Lm4/g;->b(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x0

    :goto_160
    if-ge v4, v8, :cond_150

    sub-int v5, v8, v4

    move/from16 v28, v4

    const/4 v4, 0x0

    :goto_167
    if-lez v5, :cond_16e

    add-int/lit8 v4, v4, 0x1

    ushr-int/lit8 v5, v5, 0x1

    goto :goto_167

    :cond_16e
    invoke-virtual {v13, v4}, Lm4/g;->b(I)I

    move-result v4

    move/from16 v5, v28

    move/from16 v28, v6

    const/4 v6, 0x0

    :goto_177
    if-ge v6, v4, :cond_189

    if-ge v5, v8, :cond_189

    move/from16 v36, v4

    move/from16 v37, v5

    int-to-long v4, v3

    aput-wide v4, v14, v37

    add-int/lit8 v5, v37, 0x1

    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v36

    goto :goto_177

    :cond_189
    move/from16 v37, v5

    add-int/lit8 v3, v3, 0x1

    move/from16 v6, v28

    move/from16 v4, v37

    goto :goto_160

    :goto_192
    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v5, 0x2

    if-gt v4, v5, :cond_1e9

    const/4 v6, 0x1

    if-eq v4, v6, :cond_1a2

    if-ne v4, v5, :cond_19f

    goto :goto_1a2

    :cond_19f
    move-object/from16 v35, v7

    goto :goto_1db

    :cond_1a2
    :goto_1a2
    const/16 v5, 0x20

    invoke-virtual {v13, v5}, Lm4/g;->c(I)V

    invoke-virtual {v13, v5}, Lm4/g;->c(I)V

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v5

    add-int/2addr v5, v6

    invoke-virtual {v13, v6}, Lm4/g;->c(I)V

    if-ne v4, v6, :cond_1cf

    if-eqz v12, :cond_1ca

    int-to-long v3, v8

    move-object/from16 v35, v7

    int-to-long v6, v12

    long-to-double v3, v3

    const-wide/high16 v36, 0x3ff0000000000000L    # 1.0

    long-to-double v6, v6

    div-double v6, v36, v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-long v3, v3

    goto :goto_1d4

    :cond_1ca
    move-object/from16 v35, v7

    move-wide/from16 v3, v32

    goto :goto_1d4

    :cond_1cf
    move-object/from16 v35, v7

    mul-int v8, v8, v12

    int-to-long v3, v8

    :goto_1d4
    int-to-long v5, v5

    mul-long v3, v3, v5

    long-to-int v4, v3

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    :goto_1db
    add-int/lit8 v6, v28, 0x1

    move-wide/from16 v3, v29

    move/from16 v5, v31

    move-object/from16 v7, v35

    const/4 v8, 0x5

    const/4 v12, 0x0

    const/16 v35, 0x1

    goto/16 :goto_f5

    :cond_1e9
    new-instance v1, Lc4/b0;

    const-string v2, "lookup type greater than 2 not decodable: "

    invoke-static {v4, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1f5
    new-instance v1, Lc4/b0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "expected code book to start with [0x56, 0x43, 0x42] at "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v13, Lm4/g;->c:I

    mul-int/lit8 v3, v3, 0x8

    iget v4, v13, Lm4/g;->d:I

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_210
    move-wide/from16 v29, v3

    move/from16 v31, v5

    move-object/from16 v35, v7

    const/4 v3, 0x6

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    const/4 v5, 0x0

    :goto_21e
    if-ge v5, v4, :cond_233

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v7

    if-nez v7, :cond_22b

    add-int/lit8 v5, v5, 0x1

    goto :goto_21e

    :cond_22b
    new-instance v1, Lc4/b0;

    const-string v2, "placeholder of time domain transforms not zeroed out"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_233
    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    const/4 v5, 0x0

    :goto_23a
    if-ge v5, v4, :cond_2f8

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v7

    if-eqz v7, :cond_2c4

    if-ne v7, v6, :cond_2b8

    const/4 v8, 0x5

    invoke-virtual {v13, v8}, Lm4/g;->b(I)I

    move-result v7

    new-array v8, v7, [I

    const/4 v10, -0x1

    const/4 v12, 0x0

    :goto_24f
    if-ge v12, v7, :cond_25e

    const/4 v6, 0x4

    invoke-virtual {v13, v6}, Lm4/g;->b(I)I

    move-result v14

    aput v14, v8, v12

    if-le v14, v10, :cond_25b

    move v10, v14

    :cond_25b
    add-int/lit8 v12, v12, 0x1

    goto :goto_24f

    :cond_25e
    add-int/lit8 v10, v10, 0x1

    new-array v12, v10, [I

    const/4 v14, 0x0

    :goto_263
    if-ge v14, v10, :cond_298

    const/4 v6, 0x3

    invoke-virtual {v13, v6}, Lm4/g;->b(I)I

    move-result v36

    const/4 v6, 0x1

    add-int/lit8 v36, v36, 0x1

    aput v36, v12, v14

    const/4 v6, 0x2

    const/16 v28, 0x1

    invoke-virtual {v13, v6}, Lm4/g;->b(I)I

    move-result v36

    const/16 v6, 0x8

    if-lez v36, :cond_27d

    invoke-virtual {v13, v6}, Lm4/g;->c(I)V

    :cond_27d
    const/4 v6, 0x0

    :goto_27e
    shl-int v3, v28, v36

    move/from16 v38, v4

    const/16 v4, 0x8

    if-ge v6, v3, :cond_290

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v38

    const/16 v28, 0x1

    goto :goto_27e

    :cond_290
    add-int/lit8 v14, v14, 0x1

    move/from16 v4, v38

    const/4 v3, 0x6

    const/16 v19, 0x8

    goto :goto_263

    :cond_298
    move/from16 v38, v4

    const/4 v6, 0x2

    invoke-virtual {v13, v6}, Lm4/g;->c(I)V

    const/4 v3, 0x4

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_2a6
    if-ge v3, v7, :cond_2ee

    aget v14, v8, v3

    aget v14, v12, v14

    add-int/2addr v6, v14

    :goto_2ad
    if-ge v10, v6, :cond_2b5

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_2ad

    :cond_2b5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a6

    :cond_2b8
    new-instance v1, Lc4/b0;

    const-string v2, "floor type greater than 1 not decodable: "

    invoke-static {v7, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2c4
    move/from16 v38, v4

    const/16 v4, 0x8

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->c(I)V

    invoke-virtual {v13, v14}, Lm4/g;->c(I)V

    const/4 v3, 0x6

    invoke-virtual {v13, v3}, Lm4/g;->c(I)V

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    const/4 v3, 0x4

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v6

    const/16 v28, 0x1

    add-int/lit8 v3, v6, 0x1

    const/4 v7, 0x0

    :goto_2e4
    if-ge v7, v3, :cond_2ee

    invoke-virtual {v13, v4}, Lm4/g;->c(I)V

    add-int/lit8 v7, v7, 0x1

    const/16 v4, 0x8

    goto :goto_2e4

    :cond_2ee
    add-int/lit8 v5, v5, 0x1

    move/from16 v4, v38

    const/4 v3, 0x6

    const/4 v6, 0x1

    const/16 v19, 0x8

    goto/16 :goto_23a

    :cond_2f8
    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    const/4 v5, 0x0

    :goto_2ff
    if-ge v5, v4, :cond_36c

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v7

    const/4 v8, 0x2

    if-gt v7, v8, :cond_364

    const/16 v7, 0x18

    invoke-virtual {v13, v7}, Lm4/g;->c(I)V

    invoke-virtual {v13, v7}, Lm4/g;->c(I)V

    invoke-virtual {v13, v7}, Lm4/g;->c(I)V

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v7

    add-int/2addr v7, v6

    const/16 v3, 0x8

    invoke-virtual {v13, v3}, Lm4/g;->c(I)V

    new-array v8, v7, [I

    const/4 v10, 0x0

    :goto_322
    if-ge v10, v7, :cond_340

    const/4 v12, 0x3

    invoke-virtual {v13, v12}, Lm4/g;->b(I)I

    move-result v19

    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v25

    const/4 v6, 0x5

    if-eqz v25, :cond_335

    invoke-virtual {v13, v6}, Lm4/g;->b(I)I

    move-result v25

    goto :goto_337

    :cond_335
    const/16 v25, 0x0

    :goto_337
    mul-int/lit8 v25, v25, 0x8

    add-int v25, v25, v19

    aput v25, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_322

    :cond_340
    const/4 v12, 0x3

    const/4 v10, 0x0

    :goto_342
    const/4 v6, 0x5

    if-ge v10, v7, :cond_35f

    const/4 v6, 0x0

    :goto_346
    if-ge v6, v3, :cond_35a

    aget v19, v8, v10

    const/16 v28, 0x1

    shl-int v25, v28, v6

    and-int v19, v19, v25

    if-eqz v19, :cond_355

    invoke-virtual {v13, v3}, Lm4/g;->c(I)V

    :cond_355
    add-int/lit8 v6, v6, 0x1

    const/16 v3, 0x8

    goto :goto_346

    :cond_35a
    add-int/lit8 v10, v10, 0x1

    const/16 v3, 0x8

    goto :goto_342

    :cond_35f
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x6

    const/4 v6, 0x1

    goto :goto_2ff

    :cond_364
    new-instance v1, Lc4/b0;

    const-string v2, "residueType greater than 2 is not decodable"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_36c
    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    const/4 v3, 0x0

    :goto_373
    if-ge v3, v4, :cond_407

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    move-result v5

    if-eqz v5, :cond_394

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "mapping type other than 0 not supported: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "VorbisUtil"

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v10, v31

    const/4 v8, 0x2

    goto :goto_3f9

    :cond_394
    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v5

    if-eqz v5, :cond_3a3

    const/4 v5, 0x4

    invoke-virtual {v13, v5}, Lm4/g;->b(I)I

    move-result v7

    const/4 v6, 0x1

    add-int/lit8 v5, v7, 0x1

    goto :goto_3a5

    :cond_3a3
    const/4 v6, 0x1

    const/4 v5, 0x1

    :goto_3a5
    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v7

    if-eqz v7, :cond_3d2

    const/16 v7, 0x8

    invoke-virtual {v13, v7}, Lm4/g;->b(I)I

    move-result v8

    add-int/2addr v8, v6

    const/4 v7, 0x0

    :goto_3b3
    if-ge v7, v8, :cond_3d2

    add-int/lit8 v10, v31, -0x1

    move/from16 v25, v10

    const/4 v12, 0x0

    :goto_3ba
    if-lez v25, :cond_3c1

    add-int/lit8 v12, v12, 0x1

    ushr-int/lit8 v25, v25, 0x1

    goto :goto_3ba

    :cond_3c1
    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    const/4 v12, 0x0

    :goto_3c5
    if-lez v10, :cond_3cc

    add-int/lit8 v12, v12, 0x1

    ushr-int/lit8 v10, v10, 0x1

    goto :goto_3c5

    :cond_3cc
    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3b3

    :cond_3d2
    const/4 v8, 0x2

    invoke-virtual {v13, v8}, Lm4/g;->b(I)I

    move-result v7

    if-nez v7, :cond_3ff

    const/4 v6, 0x1

    move/from16 v10, v31

    if-le v5, v6, :cond_3e8

    const/4 v7, 0x0

    :goto_3df
    if-ge v7, v10, :cond_3e8

    const/4 v12, 0x4

    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3df

    :cond_3e8
    const/4 v7, 0x0

    :goto_3e9
    if-ge v7, v5, :cond_3f9

    const/16 v12, 0x8

    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    invoke-virtual {v13, v12}, Lm4/g;->c(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3e9

    :cond_3f9
    :goto_3f9
    add-int/lit8 v3, v3, 0x1

    move/from16 v31, v10

    goto/16 :goto_373

    :cond_3ff
    new-instance v1, Lc4/b0;

    const-string v2, "to reserved bits must be zero after mapping coupling steps"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_407
    const/4 v3, 0x6

    const/4 v8, 0x2

    invoke-virtual {v13, v3}, Lm4/g;->b(I)I

    move-result v3

    add-int/lit8 v4, v3, 0x1

    new-array v5, v4, [Lm4/i$b;

    const/4 v7, 0x0

    :goto_412
    if-ge v7, v4, :cond_42f

    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v10

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    invoke-virtual {v13, v14}, Lm4/g;->b(I)I

    const/16 v12, 0x8

    invoke-virtual {v13, v12}, Lm4/g;->b(I)I

    new-instance v12, Lm4/i$b;

    invoke-direct {v12, v10}, Lm4/i$b;-><init>(Z)V

    aput-object v12, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_412

    :cond_42f
    invoke-virtual {v13}, Lm4/g;->a()Z

    move-result v4

    if-eqz v4, :cond_468

    const/4 v4, 0x0

    :goto_436
    if-lez v3, :cond_43d

    add-int/lit8 v4, v4, 0x1

    ushr-int/lit8 v3, v3, 0x1

    goto :goto_436

    :cond_43d
    invoke-virtual {v9}, Lb5/m;->t()V

    new-instance v3, Lm4/h$a;

    iget-object v7, v0, Lm4/h;->l:Lm4/i$c;

    move-object/from16 v10, v35

    invoke-direct {v3, v7, v10, v5, v4}, Lm4/h$a;-><init>(Lm4/i$c;[B[Lm4/i$b;I)V

    iput-object v3, v0, Lm4/h;->f:Lm4/h$a;

    iget-wide v3, v1, Li4/b;->c:J

    iput-wide v3, v0, Lm4/h;->o:J

    iget-object v3, v0, Lm4/f;->e:Li4/f;

    invoke-interface {v3, v0}, Li4/f;->d(Li4/l;)V

    iget-wide v3, v0, Lm4/h;->n:J

    cmp-long v5, v3, v21

    if-eqz v5, :cond_474

    const-wide/16 v3, 0x1f40

    sub-long v3, v29, v3

    move-wide/from16 v7, v32

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Li4/j;->a:J

    :goto_466
    const/4 v6, 0x1

    return v6

    :cond_468
    new-instance v1, Lc4/b0;

    const-string v2, "framing bit after modes not set as expected"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_470
    move-wide/from16 v29, v3

    move-object v11, v7

    const/4 v8, 0x2

    :cond_474
    iget-wide v3, v0, Lm4/h;->n:J

    cmp-long v5, v3, v21

    if-nez v5, :cond_47d

    move-wide/from16 v3, v21

    goto :goto_4b6

    :cond_47d
    iget-object v3, v15, Lm4/c;->a:Lm4/e$b;

    cmp-long v4, v29, v21

    if-eqz v4, :cond_485

    const/4 v4, 0x1

    goto :goto_486

    :cond_485
    const/4 v4, 0x0

    :goto_486
    invoke-static {v4}, La1/h;->d(Z)V

    invoke-static {v1}, Lm4/e;->c(Li4/b;)V

    const/4 v4, 0x0

    iput v4, v3, Lm4/e$b;->a:I

    const-wide/16 v12, 0x0

    iput-wide v12, v3, Lm4/e$b;->b:J

    iput v4, v3, Lm4/e$b;->c:I

    iput v4, v3, Lm4/e$b;->d:I

    iput v4, v3, Lm4/e$b;->e:I

    :goto_499
    iget v5, v3, Lm4/e$b;->a:I

    const/4 v12, 0x4

    and-int/2addr v5, v12

    if-eq v5, v12, :cond_4b4

    iget-wide v12, v1, Li4/b;->c:J

    cmp-long v5, v12, v29

    if-gez v5, :cond_4b4

    iget-object v5, v15, Lm4/c;->b:Lb5/m;

    invoke-static {v1, v3, v5, v4}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    iget v4, v3, Lm4/e$b;->d:I

    iget v5, v3, Lm4/e$b;->e:I

    add-int/2addr v4, v5

    invoke-virtual {v1, v4}, Li4/b;->f(I)V

    const/4 v4, 0x0

    goto :goto_499

    :cond_4b4
    iget-wide v3, v3, Lm4/e$b;->b:J

    :goto_4b6
    iput-wide v3, v0, Lm4/h;->p:J

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lm4/h;->f:Lm4/h$a;

    iget-object v4, v4, Lm4/h$a;->a:Lm4/i$c;

    iget-object v4, v4, Lm4/i$c;->f:[B

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v0, Lm4/h;->f:Lm4/h$a;

    iget-object v4, v4, Lm4/h$a;->b:[B

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v4, v0, Lm4/h;->n:J

    cmp-long v7, v4, v21

    if-nez v7, :cond_4d6

    move-wide/from16 v4, v21

    goto :goto_4e1

    :cond_4d6
    iget-wide v4, v0, Lm4/h;->p:J

    mul-long v4, v4, v16

    iget-object v7, v0, Lm4/h;->f:Lm4/h$a;

    iget-object v7, v7, Lm4/h$a;->a:Lm4/i$c;

    iget-wide v12, v7, Lm4/i$c;->b:J

    div-long/2addr v4, v12

    :goto_4e1
    iput-wide v4, v0, Lm4/h;->q:J

    iget-object v7, v0, Lm4/f;->d:Li4/m;

    iget-object v10, v0, Lm4/h;->f:Lm4/h$a;

    iget-object v10, v10, Lm4/h$a;->a:Lm4/i$c;

    iget v12, v10, Lm4/i$c;->c:I

    iget v13, v10, Lm4/i$c;->a:I

    move-object/from16 v20, v9

    iget-wide v8, v10, Lm4/i$c;->b:J

    long-to-int v9, v8

    const/16 v43, 0x0

    const/16 v44, -0x1

    const/16 v34, 0x0

    const-string v35, "audio/vorbis"

    const v37, 0xfe01

    move-object/from16 v42, v3

    move-wide/from16 v38, v4

    move/from16 v41, v9

    move/from16 v36, v12

    move/from16 v40, v13

    invoke-static/range {v34 .. v44}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v3

    invoke-interface {v7, v3}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-wide v3, v0, Lm4/h;->n:J

    cmp-long v5, v3, v21

    if-eqz v5, :cond_539

    iget-wide v7, v0, Lm4/h;->o:J

    sub-long/2addr v3, v7

    iget-wide v7, v0, Lm4/h;->p:J

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v32, 0x0

    cmp-long v1, v3, v32

    if-lez v1, :cond_528

    cmp-long v1, v7, v32

    if-lez v1, :cond_528

    const/4 v12, 0x1

    goto :goto_529

    :cond_528
    const/4 v12, 0x0

    :goto_529
    invoke-static {v12}, La1/h;->d(Z)V

    iput-wide v3, v11, Lm4/d;->c:J

    iput-wide v7, v11, Lm4/d;->d:J

    iget-wide v3, v0, Lm4/h;->o:J

    iput-wide v3, v2, Li4/j;->a:J

    goto/16 :goto_466

    :cond_536
    move-object v11, v7

    move-object/from16 v20, v9

    :cond_539
    iget-boolean v3, v0, Lm4/h;->i:Z

    if-nez v3, :cond_5dc

    iget-wide v3, v0, Lm4/h;->k:J

    cmp-long v5, v3, v21

    if-lez v5, :cond_5dc

    invoke-static {v1}, Lm4/e;->c(Li4/b;)V

    iget-wide v3, v0, Lm4/h;->k:J

    iget-object v5, v11, Lm4/d;->a:Lm4/e$b;

    iget-wide v7, v11, Lm4/d;->c:J

    cmp-long v9, v7, v21

    if-eqz v9, :cond_55a

    iget-wide v7, v11, Lm4/d;->d:J

    const-wide/16 v32, 0x0

    cmp-long v9, v7, v32

    if-eqz v9, :cond_55c

    const/4 v7, 0x1

    goto :goto_55d

    :cond_55a
    const-wide/16 v32, 0x0

    :cond_55c
    const/4 v7, 0x0

    :goto_55d
    invoke-static {v7}, La1/h;->f(Z)V

    iget-object v7, v11, Lm4/d;->b:Lb5/m;

    const/4 v8, 0x0

    invoke-static {v1, v5, v7, v8}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    iget-wide v9, v5, Lm4/e$b;->b:J

    sub-long/2addr v3, v9

    cmp-long v7, v3, v32

    if-lez v7, :cond_57a

    const-wide/32 v9, 0x11940

    cmp-long v12, v3, v9

    if-lez v12, :cond_575

    goto :goto_57a

    :cond_575
    iput v8, v1, Li4/b;->e:I

    move-wide/from16 v3, v21

    goto :goto_594

    :cond_57a
    :goto_57a
    iget v8, v5, Lm4/e$b;->e:I

    iget v5, v5, Lm4/e$b;->d:I

    add-int/2addr v8, v5

    if-gtz v7, :cond_584

    const/16 v25, 0x2

    goto :goto_586

    :cond_584
    const/16 v25, 0x1

    :goto_586
    mul-int v8, v8, v25

    int-to-long v7, v8

    iget-wide v9, v1, Li4/b;->c:J

    sub-long/2addr v9, v7

    iget-wide v7, v11, Lm4/d;->c:J

    mul-long v3, v3, v7

    iget-wide v7, v11, Lm4/d;->d:J

    div-long/2addr v3, v7

    add-long/2addr v3, v9

    :goto_594
    cmp-long v5, v3, v21

    if-eqz v5, :cond_59c

    iput-wide v3, v2, Li4/j;->a:J

    goto/16 :goto_466

    :cond_59c
    iget-wide v2, v0, Lm4/h;->k:J

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lm4/e;->c(Li4/b;)V

    iget-object v4, v15, Lm4/c;->a:Lm4/e$b;

    iget-object v5, v15, Lm4/c;->b:Lb5/m;

    const/4 v8, 0x0

    invoke-static {v1, v4, v5, v8}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    :goto_5ac
    iget-wide v9, v4, Lm4/e$b;->b:J

    cmp-long v7, v9, v2

    if-gez v7, :cond_5c2

    iget v7, v4, Lm4/e$b;->d:I

    iget v9, v4, Lm4/e$b;->e:I

    add-int/2addr v7, v9

    invoke-virtual {v1, v7}, Li4/b;->f(I)V

    iget-wide v9, v4, Lm4/e$b;->b:J

    iput-wide v9, v15, Lm4/c;->e:J

    invoke-static {v1, v4, v5, v8}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    goto :goto_5ac

    :cond_5c2
    iget-wide v2, v15, Lm4/c;->e:J

    const-wide/16 v12, 0x0

    cmp-long v4, v2, v12

    if-eqz v4, :cond_5df

    iput v8, v1, Li4/b;->e:I

    iput-wide v12, v15, Lm4/c;->e:J

    const/4 v4, -0x1

    iput v4, v15, Lm4/c;->d:I

    iput-wide v2, v0, Lm4/h;->h:J

    iget-object v2, v0, Lm4/h;->l:Lm4/i$c;

    iget v2, v2, Lm4/i$c;->d:I

    iput v2, v0, Lm4/h;->g:I

    const/4 v6, 0x1

    iput-boolean v6, v0, Lm4/h;->i:Z

    :cond_5dc
    move-object/from16 v2, v20

    goto :goto_5e5

    :cond_5df
    new-instance v1, Lc4/b0;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    :goto_5e5
    invoke-virtual {v15, v1, v2}, Lm4/c;->a(Li4/b;Lb5/m;)Z

    move-result v1

    if-eqz v1, :cond_697

    iget-object v1, v2, Lb5/m;->a:[B

    const/16 v26, 0x0

    aget-byte v1, v1, v26

    and-int/lit8 v3, v1, 0x1

    const/4 v6, 0x1

    if-eq v3, v6, :cond_691

    iget-object v3, v0, Lm4/h;->f:Lm4/h$a;

    iget v4, v3, Lm4/h$a;->d:I

    iget-object v5, v3, Lm4/h$a;->a:Lm4/i$c;

    sget v7, Lm4/e;->a:I

    shr-int/2addr v1, v6

    const/16 v7, 0xff

    const/16 v19, 0x8

    rsub-int/lit8 v13, v4, 0x8

    ushr-int v4, v7, v13

    and-int/2addr v1, v4

    iget-object v3, v3, Lm4/h$a;->c:[Lm4/i$b;

    aget-object v1, v3, v1

    iget-boolean v1, v1, Lm4/i$b;->a:Z

    if-nez v1, :cond_613

    iget v1, v5, Lm4/i$c;->d:I

    goto :goto_615

    :cond_613
    iget v1, v5, Lm4/i$c;->e:I

    :goto_615
    iget-boolean v3, v0, Lm4/h;->i:Z

    if-eqz v3, :cond_621

    iget v3, v0, Lm4/h;->g:I

    add-int/2addr v3, v1

    const/16 v24, 0x4

    div-int/lit8 v4, v3, 0x4

    goto :goto_624

    :cond_621
    const/16 v24, 0x4

    const/4 v4, 0x0

    :goto_624
    iget-wide v7, v0, Lm4/h;->h:J

    int-to-long v3, v4

    add-long/2addr v7, v3

    iget-wide v9, v0, Lm4/h;->k:J

    cmp-long v5, v7, v9

    if-ltz v5, :cond_687

    iget v5, v2, Lb5/m;->c:I

    add-int/lit8 v5, v5, 0x4

    invoke-virtual {v2, v5}, Lb5/m;->v(I)V

    iget-object v5, v2, Lb5/m;->a:[B

    iget v7, v2, Lb5/m;->c:I

    add-int/lit8 v8, v7, -0x4

    const-wide/16 v9, 0xff

    and-long v11, v3, v9

    long-to-int v12, v11

    int-to-byte v11, v12

    aput-byte v11, v5, v8

    add-int/lit8 v8, v7, -0x3

    const/16 v19, 0x8

    ushr-long v11, v3, v19

    and-long/2addr v11, v9

    long-to-int v12, v11

    int-to-byte v11, v12

    aput-byte v11, v5, v8

    add-int/lit8 v8, v7, -0x2

    const/16 v14, 0x10

    ushr-long v11, v3, v14

    and-long/2addr v11, v9

    long-to-int v12, v11

    int-to-byte v11, v12

    aput-byte v11, v5, v8

    add-int/lit8 v8, v7, -0x1

    const/16 v23, 0x18

    ushr-long v11, v3, v23

    and-long/2addr v9, v11

    long-to-int v10, v9

    int-to-byte v9, v10

    aput-byte v9, v5, v8

    iget-wide v8, v0, Lm4/h;->h:J

    mul-long v8, v8, v16

    iget-object v5, v0, Lm4/h;->f:Lm4/h$a;

    iget-object v5, v5, Lm4/h$a;->a:Lm4/i$c;

    iget-wide v10, v5, Lm4/i$c;->b:J

    div-long v13, v8, v10

    iget-object v5, v0, Lm4/f;->d:Li4/m;

    invoke-interface {v5, v7, v2}, Li4/m;->i(ILb5/m;)V

    iget-object v12, v0, Lm4/f;->d:Li4/m;

    iget v5, v2, Lb5/m;->c:I

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    move/from16 v16, v5

    invoke-interface/range {v12 .. v18}, Li4/m;->g(JIII[B)V

    move-wide/from16 v7, v21

    iput-wide v7, v0, Lm4/h;->k:J

    :cond_687
    const/4 v6, 0x1

    iput-boolean v6, v0, Lm4/h;->i:Z

    iget-wide v5, v0, Lm4/h;->h:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lm4/h;->h:J

    iput v1, v0, Lm4/h;->g:I

    :cond_691
    invoke-virtual {v2}, Lb5/m;->t()V

    const/16 v26, 0x0

    return v26

    :cond_697
    const/16 v18, -0x1

    return v18
.end method

.method public final c()Z
    .registers 6

    iget-object v0, p0, Lm4/h;->f:Lm4/h$a;

    if-eqz v0, :cond_e

    iget-wide v0, p0, Lm4/h;->n:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .registers 4

    invoke-super {p0}, Lm4/f;->e()V

    const/4 v0, 0x0

    iput v0, p0, Lm4/h;->g:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lm4/h;->h:J

    iput-boolean v0, p0, Lm4/h;->i:Z

    return-void
.end method

.method public final h(J)J
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_d

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lm4/h;->k:J

    iget-wide p1, p0, Lm4/h;->o:J

    return-wide p1

    :cond_d
    iget-object v0, p0, Lm4/h;->f:Lm4/h$a;

    iget-object v0, v0, Lm4/h$a;->a:Lm4/i$c;

    iget-wide v0, v0, Lm4/i$c;->b:J

    mul-long v0, v0, p1

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Lm4/h;->k:J

    iget-wide v0, p0, Lm4/h;->o:J

    iget-wide v2, p0, Lm4/h;->n:J

    sub-long/2addr v2, v0

    mul-long v2, v2, p1

    iget-wide p1, p0, Lm4/h;->q:J

    div-long/2addr v2, p1

    const-wide/16 p1, 0xfa0

    sub-long/2addr v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

###### Class m4.h.a (m4.h$a)
.class public final Lm4/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lm4/i$c;

.field public final b:[B

.field public final c:[Lm4/i$b;

.field public final d:I


# direct methods
.method public constructor <init>(Lm4/i$c;[B[Lm4/i$b;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm4/h$a;->a:Lm4/i$c;

    iput-object p2, p0, Lm4/h$a;->b:[B

    iput-object p3, p0, Lm4/h$a;->c:[Lm4/i$b;

    iput p4, p0, Lm4/h$a;->d:I

    return-void
.end method
