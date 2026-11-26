###### Class j4.b (j4.b)
.class public final Lj4/b;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;
.implements Li4/l;


# static fields
.field public static final o:I


# instance fields
.field public final b:Lb5/m;

.field public final c:Lb5/m;

.field public final d:Lb5/m;

.field public final e:Lb5/m;

.field public f:Li4/f;

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:J

.field public l:Lj4/a;

.field public m:Lj4/e;

.field public n:Lj4/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "FLV"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lj4/b;->o:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lj4/b;->b:Lb5/m;

    new-instance v0, Lb5/m;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lj4/b;->c:Lb5/m;

    new-instance v0, Lb5/m;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lj4/b;->d:Lb5/m;

    new-instance v0, Lb5/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lj4/b;->e:Lb5/m;

    const/4 v0, 0x1

    iput v0, p0, Lj4/b;->g:I

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput v0, p0, Lj4/b;->g:I

    const/4 v0, 0x0

    iput v0, p0, Lj4/b;->h:I

    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final e(Li4/b;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lj4/b;->b:Lb5/m;

    iget-object v1, v0, Lb5/m;->a:[B

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->p()I

    move-result v1

    sget v2, Lj4/b;->o:I

    if-eq v1, v2, :cond_15

    goto :goto_49

    :cond_15
    iget-object v1, v0, Lb5/m;->a:[B

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v3, v2, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v1

    and-int/lit16 v1, v1, 0xfa

    if-eqz v1, :cond_27

    goto :goto_49

    :cond_27
    iget-object v1, v0, Lb5/m;->a:[B

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v3, v2, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v1

    iput v3, p1, Li4/b;->e:I

    invoke-virtual {p1, v1, v3}, Li4/b;->a(IZ)Z

    iget-object v1, v0, Lb5/m;->a:[B

    invoke-virtual {p1, v1, v3, v2, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result p1

    if-nez p1, :cond_49

    const/4 p1, 0x1

    return p1

    :cond_49
    :goto_49
    return v3
.end method

.method public final f(Li4/f;)V
    .registers 2

    iput-object p1, p0, Lj4/b;->f:Li4/f;

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :cond_4
    :goto_4
    iget v2, v0, Lj4/b;->g:I

    const/16 v3, 0x9

    const/16 v4, 0x8

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-eq v2, v7, :cond_2bb

    const/4 v9, 0x3

    if-eq v2, v5, :cond_2af

    if-eq v2, v9, :cond_271

    if-eq v2, v6, :cond_17

    goto :goto_4

    :cond_17
    iget v2, v0, Lj4/b;->i:I

    if-ne v2, v4, :cond_b9

    iget-object v4, v0, Lj4/b;->l:Lj4/a;

    if-eqz v4, :cond_b9

    invoke-virtual/range {p0 .. p1}, Lj4/b;->i(Li4/b;)Lb5/m;

    move-result-object v2

    iget-wide v10, v0, Lj4/b;->k:J

    iget-boolean v3, v4, Lj4/a;->c:Z

    const/4 v9, 0x1

    if-nez v3, :cond_5a

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    shr-int/lit8 v12, v3, 0x4

    and-int/lit8 v12, v12, 0xf

    shr-int/lit8 v3, v3, 0x2

    and-int/lit8 v3, v3, 0x3

    if-ltz v3, :cond_4e

    const/4 v13, 0x4

    if-ge v3, v13, :cond_4e

    const/16 v3, 0xa

    if-ne v12, v3, :cond_42

    iput-boolean v9, v4, Lj4/a;->c:Z

    goto :goto_5d

    :cond_42
    new-instance v1, Lj4/d$a;

    const-string v2, "Audio format not supported: "

    invoke-static {v12, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4e
    new-instance v1, Lj4/d$a;

    const-string v2, "Invalid sample rate index: "

    invoke-static {v3, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5a
    invoke-virtual {v2, v9}, Lb5/m;->x(I)V

    :goto_5d
    iget-object v3, v4, Lj4/d;->a:Li4/m;

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v9

    const/4 v12, 0x1

    if-nez v9, :cond_a4

    iget-boolean v13, v4, Lj4/a;->d:Z

    if-nez v13, :cond_a4

    invoke-virtual {v2}, Lb5/m;->a()I

    move-result v9

    new-array v10, v9, [B

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v10, v9}, Lb5/m;->c(I[BI)V

    invoke-static {v10}, Lb5/b;->a([B)Landroid/util/Pair;

    move-result-object v2

    iget-wide v13, v4, Lj4/d;->b:J

    iget-object v9, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v19

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v20

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, -0x1

    move-wide/from16 v17, v13

    const/4 v13, 0x0

    const-string v14, "audio/mp4a-latm"

    const/4 v15, -0x1

    const/16 v16, -0x1

    invoke-static/range {v13 .. v23}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    invoke-interface {v3, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iput-boolean v12, v4, Lj4/a;->d:Z

    goto :goto_b5

    :cond_a4
    if-ne v9, v12, :cond_b5

    invoke-virtual {v2}, Lb5/m;->a()I

    move-result v13

    invoke-interface {v3, v13, v2}, Li4/m;->i(ILb5/m;)V

    iget-object v9, v4, Lj4/d;->a:Li4/m;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x1

    invoke-interface/range {v9 .. v15}, Li4/m;->g(JIII[B)V

    :cond_b5
    :goto_b5
    const/16 v23, 0x0

    goto/16 :goto_256

    :cond_b9
    if-ne v2, v3, :cond_1eb

    iget-object v3, v0, Lj4/b;->m:Lj4/e;

    if-eqz v3, :cond_1eb

    invoke-virtual/range {p0 .. p1}, Lj4/b;->i(Li4/b;)Lb5/m;

    move-result-object v2

    iget-wide v9, v0, Lj4/b;->k:J

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    shr-int/lit8 v11, v4, 0x4

    and-int/lit8 v11, v11, 0xf

    and-int/lit8 v4, v4, 0xf

    const/4 v12, 0x7

    if-ne v4, v12, :cond_1df

    iput v11, v3, Lj4/e;->g:I

    const/4 v4, 0x5

    if-eq v11, v4, :cond_dc

    const/4 v4, 0x1

    goto :goto_dd

    :cond_dc
    const/4 v4, 0x0

    :goto_dd
    if-eqz v4, :cond_b5

    iget-object v4, v3, Lj4/e;->c:Lb5/m;

    iget-object v11, v3, Lj4/d;->a:Li4/m;

    iget-object v12, v3, Lj4/e;->d:Lb5/m;

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v13

    invoke-virtual {v2}, Lb5/m;->p()I

    move-result v14

    int-to-long v14, v14

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    add-long v17, v14, v9

    const/4 v9, 0x4

    const/4 v10, 0x1

    const/4 v14, 0x0

    if-nez v13, :cond_194

    iget-boolean v15, v3, Lj4/e;->f:Z

    if-nez v15, :cond_194

    new-instance v4, Lb5/m;

    invoke-virtual {v2}, Lb5/m;->a()I

    move-result v12

    new-array v12, v12, [B

    invoke-direct {v4, v12}, Lb5/m;-><init>([B)V

    invoke-virtual {v2}, Lb5/m;->a()I

    move-result v13

    invoke-virtual {v2, v14, v12, v13}, Lb5/m;->c(I[BI)V

    invoke-virtual {v4, v9}, Lb5/m;->w(I)V

    invoke-virtual {v4}, Lb5/m;->n()I

    move-result v2

    const/4 v9, 0x3

    and-int/2addr v2, v9

    add-int/lit8 v12, v2, 0x1

    if-eq v12, v9, :cond_11e

    const/4 v9, 0x1

    goto :goto_11f

    :cond_11e
    const/4 v9, 0x0

    :goto_11f
    invoke-static {v9}, La1/h;->f(Z)V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Lb5/m;->n()I

    move-result v13

    and-int/lit8 v13, v13, 0x1f

    const/4 v15, 0x0

    :goto_12e
    if-ge v15, v13, :cond_13b

    invoke-static {v4}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    const/4 v7, 0x1

    goto :goto_12e

    :cond_13b
    invoke-virtual {v4}, Lb5/m;->n()I

    move-result v7

    const/4 v15, 0x0

    :goto_140
    if-ge v15, v7, :cond_14e

    const/16 v23, 0x0

    invoke-static {v4}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_140

    :cond_14e
    const/16 v23, 0x0

    if-lez v13, :cond_176

    new-instance v4, Lb5/l;

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    array-length v8, v7

    invoke-direct {v4, v7, v8}, Lb5/l;-><init>([BI)V

    add-int/lit8 v2, v2, 0x2

    mul-int/lit8 v2, v2, 0x8

    invoke-virtual {v4, v2}, Lb5/l;->i(I)V

    invoke-static {v4}, Lb5/k;->d(Lb5/l;)Lb5/k$b;

    move-result-object v2

    iget v4, v2, Lb5/k$b;->b:I

    iget v7, v2, Lb5/k$b;->c:I

    iget v2, v2, Lb5/k$b;->d:F

    move/from16 v21, v2

    move/from16 v18, v4

    move/from16 v19, v7

    goto :goto_17f

    :cond_176
    const/4 v4, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/high16 v21, 0x3f800000    # 1.0f

    :goto_17f
    iput v12, v3, Lj4/e;->e:I

    const-string v15, "video/avc"

    iget-wide v7, v3, Lj4/d;->b:J

    move-wide/from16 v16, v7

    move-object/from16 v20, v9

    invoke-static/range {v15 .. v21}, Lcom/google/android/exoplayer/MediaFormat;->h(Ljava/lang/String;JIILjava/util/List;F)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    invoke-interface {v11, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iput-boolean v10, v3, Lj4/e;->f:Z

    goto/16 :goto_256

    :cond_194
    const/16 v23, 0x0

    if-ne v13, v10, :cond_256

    iget-object v7, v12, Lb5/m;->a:[B

    aput-byte v14, v7, v14

    aput-byte v14, v7, v10

    const/4 v8, 0x2

    aput-byte v14, v7, v8

    iget v7, v3, Lj4/e;->e:I

    rsub-int/lit8 v7, v7, 0x4

    const/16 v20, 0x0

    :goto_1a7
    invoke-virtual {v2}, Lb5/m;->a()I

    move-result v8

    if-lez v8, :cond_1c9

    iget-object v8, v12, Lb5/m;->a:[B

    iget v13, v3, Lj4/e;->e:I

    invoke-virtual {v2, v7, v8, v13}, Lb5/m;->c(I[BI)V

    invoke-virtual {v12, v14}, Lb5/m;->w(I)V

    invoke-virtual {v12}, Lb5/m;->q()I

    move-result v8

    invoke-virtual {v4, v14}, Lb5/m;->w(I)V

    invoke-interface {v11, v9, v4}, Li4/m;->i(ILb5/m;)V

    add-int/lit8 v20, v20, 0x4

    invoke-interface {v11, v8, v2}, Li4/m;->i(ILb5/m;)V

    add-int v20, v20, v8

    goto :goto_1a7

    :cond_1c9
    iget-object v2, v3, Lj4/d;->a:Li4/m;

    iget v3, v3, Lj4/e;->g:I

    if-ne v3, v10, :cond_1d2

    const/16 v19, 0x1

    goto :goto_1d4

    :cond_1d2
    const/16 v19, 0x0

    :goto_1d4
    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v2

    invoke-interface/range {v16 .. v22}, Li4/m;->g(JIII[B)V

    goto/16 :goto_256

    :cond_1df
    new-instance v1, Lj4/d$a;

    const-string v2, "Video format not supported: "

    invoke-static {v4, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1eb
    const/16 v23, 0x0

    const/16 v3, 0x12

    if-ne v2, v3, :cond_264

    iget-object v2, v0, Lj4/b;->n:Lj4/c;

    if-eqz v2, :cond_264

    invoke-virtual/range {p0 .. p1}, Lj4/b;->i(Li4/b;)Lb5/m;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v4

    const/4 v7, 0x2

    if-ne v4, v7, :cond_25e

    invoke-static {v3}, Lj4/c;->c(Lb5/m;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "onMetaData"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_210

    goto :goto_23e

    :cond_210
    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v4

    const/16 v7, 0x8

    if-ne v4, v7, :cond_258

    invoke-static {v3}, Lj4/c;->b(Lb5/m;)Ljava/util/HashMap;

    move-result-object v3

    const-string v4, "duration"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_23e

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    const-wide/16 v7, 0x0

    cmpl-double v9, v3, v7

    if-lez v9, :cond_23e

    const-wide v7, 0x412e848000000000L    # 1000000.0

    mul-double v3, v3, v7

    double-to-long v3, v3

    iput-wide v3, v2, Lj4/d;->b:J

    :cond_23e
    :goto_23e
    iget-object v2, v0, Lj4/b;->n:Lj4/c;

    iget-wide v3, v2, Lj4/d;->b:J

    const-wide/16 v7, -0x1

    cmp-long v9, v3, v7

    if-eqz v9, :cond_256

    iget-object v7, v0, Lj4/b;->l:Lj4/a;

    if-eqz v7, :cond_24e

    iput-wide v3, v7, Lj4/d;->b:J

    :cond_24e
    iget-object v3, v0, Lj4/b;->m:Lj4/e;

    if-eqz v3, :cond_256

    iget-wide v7, v2, Lj4/d;->b:J

    iput-wide v7, v3, Lj4/d;->b:J

    :cond_256
    :goto_256
    const/4 v7, 0x1

    goto :goto_26a

    :cond_258
    new-instance v1, Lc4/b0;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    :cond_25e
    new-instance v1, Lc4/b0;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    :cond_264
    iget v2, v0, Lj4/b;->j:I

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    const/4 v7, 0x0

    :goto_26a
    iput v6, v0, Lj4/b;->h:I

    iput v5, v0, Lj4/b;->g:I

    if-eqz v7, :cond_4

    return v23

    :cond_271
    const/16 v23, 0x0

    iget-object v2, v0, Lj4/b;->d:Lb5/m;

    iget-object v3, v2, Lb5/m;->a:[B

    const/16 v4, 0xb

    const/4 v5, 0x1

    const/4 v7, 0x0

    invoke-virtual {v1, v3, v7, v4, v5}, Li4/b;->e([BIIZ)Z

    move-result v3

    if-nez v3, :cond_282

    goto :goto_2c7

    :cond_282
    invoke-virtual {v2, v7}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    iput v3, v0, Lj4/b;->i:I

    invoke-virtual {v2}, Lb5/m;->p()I

    move-result v3

    iput v3, v0, Lj4/b;->j:I

    invoke-virtual {v2}, Lb5/m;->p()I

    move-result v3

    int-to-long v3, v3

    iput-wide v3, v0, Lj4/b;->k:J

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    int-to-long v3, v3

    iget-wide v7, v0, Lj4/b;->k:J

    or-long/2addr v3, v7

    const-wide/16 v7, 0x3e8

    mul-long v3, v3, v7

    iput-wide v3, v0, Lj4/b;->k:J

    invoke-virtual {v2, v9}, Lb5/m;->x(I)V

    iput v6, v0, Lj4/b;->g:I

    goto/16 :goto_4

    :cond_2af
    iget v2, v0, Lj4/b;->h:I

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    const/4 v7, 0x0

    iput v7, v0, Lj4/b;->h:I

    iput v9, v0, Lj4/b;->g:I

    goto/16 :goto_4

    :cond_2bb
    const/4 v7, 0x0

    iget-object v2, v0, Lj4/b;->c:Lb5/m;

    iget-object v8, v2, Lb5/m;->a:[B

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v7, v3, v9}, Li4/b;->e([BIIZ)Z

    move-result v8

    if-nez v8, :cond_2c9

    :goto_2c7
    const/4 v1, -0x1

    return v1

    :cond_2c9
    invoke-virtual {v2, v7}, Lb5/m;->w(I)V

    invoke-virtual {v2, v6}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v6

    and-int/lit8 v8, v6, 0x4

    if-eqz v8, :cond_2d9

    const/4 v8, 0x1

    goto :goto_2da

    :cond_2d9
    const/4 v8, 0x0

    :goto_2da
    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_2df

    const/4 v7, 0x1

    :cond_2df
    if-eqz v8, :cond_2f2

    iget-object v6, v0, Lj4/b;->l:Lj4/a;

    if-nez v6, :cond_2f2

    new-instance v6, Lj4/a;

    iget-object v8, v0, Lj4/b;->f:Li4/f;

    invoke-interface {v8, v4}, Li4/f;->k(I)Li4/m;

    move-result-object v4

    invoke-direct {v6, v4}, Lj4/d;-><init>(Li4/m;)V

    iput-object v6, v0, Lj4/b;->l:Lj4/a;

    :cond_2f2
    if-eqz v7, :cond_305

    iget-object v4, v0, Lj4/b;->m:Lj4/e;

    if-nez v4, :cond_305

    new-instance v4, Lj4/e;

    iget-object v6, v0, Lj4/b;->f:Li4/f;

    invoke-interface {v6, v3}, Li4/f;->k(I)Li4/m;

    move-result-object v3

    invoke-direct {v4, v3}, Lj4/e;-><init>(Li4/m;)V

    iput-object v4, v0, Lj4/b;->m:Lj4/e;

    :cond_305
    iget-object v3, v0, Lj4/b;->n:Lj4/c;

    if-nez v3, :cond_311

    new-instance v3, Lj4/c;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lj4/d;-><init>(Li4/m;)V

    iput-object v3, v0, Lj4/b;->n:Lj4/c;

    :cond_311
    iget-object v3, v0, Lj4/b;->f:Li4/f;

    invoke-interface {v3}, Li4/f;->e()V

    iget-object v3, v0, Lj4/b;->f:Li4/f;

    invoke-interface {v3, v0}, Li4/f;->d(Li4/l;)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    iput v2, v0, Lj4/b;->h:I

    iput v5, v0, Lj4/b;->g:I

    goto/16 :goto_4
.end method

.method public final h(J)J
    .registers 3

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public final i(Li4/b;)Lb5/m;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Lj4/b;->j:I

    iget-object v1, p0, Lj4/b;->e:Lb5/m;

    invoke-virtual {v1}, Lb5/m;->b()I

    move-result v2

    const/4 v3, 0x0

    if-le v0, v2, :cond_1d

    invoke-virtual {v1}, Lb5/m;->b()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    iget v2, p0, Lj4/b;->j:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {v1, v3, v0}, Lb5/m;->u(I[B)V

    goto :goto_20

    :cond_1d
    invoke-virtual {v1, v3}, Lb5/m;->w(I)V

    :goto_20
    iget v0, p0, Lj4/b;->j:I

    invoke-virtual {v1, v0}, Lb5/m;->v(I)V

    iget-object v0, v1, Lb5/m;->a:[B

    iget v2, p0, Lj4/b;->j:I

    invoke-virtual {p1, v0, v3, v2, v3}, Li4/b;->e([BIIZ)Z

    return-object v1
.end method
