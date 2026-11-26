###### Class n4.a (n4.a)
.class public final Ln4/a;
.super Ln4/e;


# instance fields
.field public final b:Z

.field public final c:Lb5/l;

.field public final d:Lb5/m;

.field public e:I

.field public f:I

.field public g:Z

.field public h:J

.field public i:Lcom/google/android/exoplayer/MediaFormat;

.field public j:I

.field public k:J


# direct methods
.method public constructor <init>(Li4/m;Z)V
    .registers 4

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    iput-boolean p2, p0, Ln4/a;->b:Z

    new-instance p1, Lb5/l;

    const/16 p2, 0x8

    new-array v0, p2, [B

    invoke-direct {p1, v0, p2}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/a;->c:Lb5/l;

    new-instance p1, Lb5/m;

    invoke-direct {p1, v0}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Ln4/a;->d:Lb5/m;

    const/4 p1, 0x0

    iput p1, p0, Ln4/a;->e:I

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :cond_4
    :goto_4
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_1a1

    iget v2, v0, Ln4/a;->e:I

    iget-object v3, v0, Ln4/a;->d:Lb5/m;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_16b

    iget-object v7, v0, Ln4/e;->a:Li4/m;

    if-eq v2, v6, :cond_47

    if-eq v2, v5, :cond_1a

    goto :goto_4

    :cond_1a
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    iget v3, v0, Ln4/a;->j:I

    iget v5, v0, Ln4/a;->f:I

    sub-int/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-interface {v7, v2, v1}, Li4/m;->i(ILb5/m;)V

    iget v3, v0, Ln4/a;->f:I

    add-int/2addr v3, v2

    iput v3, v0, Ln4/a;->f:I

    iget v9, v0, Ln4/a;->j:I

    if-ne v3, v9, :cond_4

    iget-wide v6, v0, Ln4/a;->k:J

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v5, v0, Ln4/e;->a:Li4/m;

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Li4/m;->g(JIII[B)V

    iget-wide v2, v0, Ln4/a;->k:J

    iget-wide v5, v0, Ln4/a;->h:J

    add-long/2addr v2, v5

    iput-wide v2, v0, Ln4/a;->k:J

    iput v4, v0, Ln4/a;->e:I

    goto :goto_4

    :cond_47
    iget-object v2, v3, Lb5/m;->a:[B

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v8

    iget v9, v0, Ln4/a;->f:I

    const/16 v10, 0x8

    rsub-int/lit8 v9, v9, 0x8

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    iget v9, v0, Ln4/a;->f:I

    invoke-virtual {v1, v9, v2, v8}, Lb5/m;->c(I[BI)V

    iget v2, v0, Ln4/a;->f:I

    add-int/2addr v2, v8

    iput v2, v0, Ln4/a;->f:I

    if-ne v2, v10, :cond_4

    iget-object v2, v0, Ln4/a;->i:Lcom/google/android/exoplayer/MediaFormat;

    iget-boolean v8, v0, Ln4/a;->b:Z

    sget-object v9, Lb5/a;->b:[I

    const/4 v11, 0x3

    iget-object v12, v0, Ln4/a;->c:Lb5/l;

    if-nez v2, :cond_f6

    sget-object v2, Lb5/a;->d:[I

    const/16 v13, 0x20

    if-eqz v8, :cond_ae

    invoke-virtual {v12, v13}, Lb5/l;->l(I)V

    invoke-virtual {v12, v5}, Lb5/l;->f(I)I

    move-result v13

    if-ne v13, v11, :cond_88

    sget-object v13, Lb5/a;->c:[I

    invoke-virtual {v12, v5}, Lb5/l;->f(I)I

    move-result v14

    aget v13, v13, v14

    :goto_85
    move/from16 v21, v13

    goto :goto_8e

    :cond_88
    invoke-virtual {v12, v5}, Lb5/l;->l(I)V

    aget v13, v9, v13

    goto :goto_85

    :goto_8e
    invoke-virtual {v12, v11}, Lb5/l;->f(I)I

    move-result v13

    invoke-virtual {v12}, Lb5/l;->e()Z

    move-result v14

    aget v2, v2, v13

    add-int v20, v2, v14

    const/16 v22, 0x0

    const/16 v24, -0x1

    const/4 v14, 0x0

    const-string v15, "audio/eac3"

    const/16 v16, -0x1

    const/16 v17, -0x1

    const-wide/16 v18, -0x1

    const/16 v23, 0x0

    invoke-static/range {v14 .. v24}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    goto :goto_f1

    :cond_ae
    invoke-virtual {v12, v13}, Lb5/l;->l(I)V

    invoke-virtual {v12, v5}, Lb5/l;->f(I)I

    move-result v13

    const/16 v14, 0xe

    invoke-virtual {v12, v14}, Lb5/l;->l(I)V

    invoke-virtual {v12, v11}, Lb5/l;->f(I)I

    move-result v14

    and-int/lit8 v15, v14, 0x1

    if-eqz v15, :cond_c7

    if-eq v14, v6, :cond_c7

    invoke-virtual {v12, v5}, Lb5/l;->l(I)V

    :cond_c7
    and-int/lit8 v15, v14, 0x4

    if-eqz v15, :cond_ce

    invoke-virtual {v12, v5}, Lb5/l;->l(I)V

    :cond_ce
    if-ne v14, v5, :cond_d3

    invoke-virtual {v12, v5}, Lb5/l;->l(I)V

    :cond_d3
    invoke-virtual {v12}, Lb5/l;->e()Z

    move-result v15

    aget v2, v2, v14

    add-int v22, v2, v15

    aget v23, v9, v13

    const/16 v24, 0x0

    const/16 v26, -0x1

    const/16 v16, 0x0

    const-string v17, "audio/ac3"

    const/16 v18, -0x1

    const/16 v19, -0x1

    const-wide/16 v20, -0x1

    const/16 v25, 0x0

    invoke-static/range {v16 .. v26}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    :goto_f1
    iput-object v2, v0, Ln4/a;->i:Lcom/google/android/exoplayer/MediaFormat;

    invoke-interface {v7, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    :cond_f6
    const/4 v2, 0x6

    const/4 v13, 0x4

    if-eqz v8, :cond_10a

    iget-object v9, v12, Lb5/l;->b:[B

    aget-byte v14, v9, v5

    and-int/lit8 v14, v14, 0x7

    shl-int/2addr v14, v10

    aget-byte v9, v9, v11

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v14, v9

    add-int/2addr v14, v6

    mul-int/lit8 v14, v14, 0x2

    goto :goto_137

    :cond_10a
    iget-object v6, v12, Lb5/l;->b:[B

    aget-byte v6, v6, v13

    and-int/lit16 v14, v6, 0xc0

    shr-int/2addr v14, v2

    and-int/lit8 v6, v6, 0x3f

    aget v9, v9, v14

    const v14, 0xac44

    if-ne v9, v14, :cond_127

    div-int/lit8 v9, v6, 0x2

    sget-object v14, Lb5/a;->f:[I

    aget v9, v14, v9

    rem-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v9

    mul-int/lit8 v6, v6, 0x2

    :goto_125
    move v14, v6

    goto :goto_137

    :cond_127
    div-int/lit8 v6, v6, 0x2

    sget-object v14, Lb5/a;->e:[I

    aget v6, v14, v6

    const/16 v14, 0x7d00

    if-ne v9, v14, :cond_134

    mul-int/lit8 v6, v6, 0x6

    goto :goto_125

    :cond_134
    mul-int/lit8 v6, v6, 0x4

    goto :goto_125

    :goto_137
    iput v14, v0, Ln4/a;->j:I

    if-eqz v8, :cond_14f

    iget-object v6, v12, Lb5/l;->b:[B

    aget-byte v6, v6, v13

    and-int/lit16 v8, v6, 0xc0

    shr-int/2addr v8, v2

    if-ne v8, v11, :cond_145

    goto :goto_14c

    :cond_145
    and-int/lit8 v2, v6, 0x30

    shr-int/2addr v2, v13

    sget-object v6, Lb5/a;->a:[I

    aget v2, v6, v2

    :goto_14c
    mul-int/lit16 v2, v2, 0x100

    goto :goto_151

    :cond_14f
    const/16 v2, 0x600

    :goto_151
    const-wide/32 v8, 0xf4240

    int-to-long v11, v2

    mul-long v11, v11, v8

    iget-object v2, v0, Ln4/a;->i:Lcom/google/android/exoplayer/MediaFormat;

    iget v2, v2, Lcom/google/android/exoplayer/MediaFormat;->r:I

    int-to-long v8, v2

    div-long/2addr v11, v8

    long-to-int v2, v11

    int-to-long v8, v2

    iput-wide v8, v0, Ln4/a;->h:J

    invoke-virtual {v3, v4}, Lb5/m;->w(I)V

    invoke-interface {v7, v10, v3}, Li4/m;->i(ILb5/m;)V

    iput v5, v0, Ln4/a;->e:I

    goto/16 :goto_4

    :cond_16b
    :goto_16b
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_4

    iget-boolean v2, v0, Ln4/a;->g:Z

    const/16 v7, 0xb

    if-nez v2, :cond_183

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    if-ne v2, v7, :cond_17f

    const/4 v2, 0x1

    goto :goto_180

    :cond_17f
    const/4 v2, 0x0

    :goto_180
    iput-boolean v2, v0, Ln4/a;->g:Z

    goto :goto_16b

    :cond_183
    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    const/16 v8, 0x77

    if-ne v2, v8, :cond_199

    iput-boolean v4, v0, Ln4/a;->g:Z

    iput v6, v0, Ln4/a;->e:I

    iget-object v2, v3, Lb5/m;->a:[B

    aput-byte v7, v2, v4

    aput-byte v8, v2, v6

    iput v5, v0, Ln4/a;->f:I

    goto/16 :goto_4

    :cond_199
    if-ne v2, v7, :cond_19d

    const/4 v2, 0x1

    goto :goto_19e

    :cond_19d
    const/4 v2, 0x0

    :goto_19e
    iput-boolean v2, v0, Ln4/a;->g:Z

    goto :goto_16b

    :cond_1a1
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/a;->k:J

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ln4/a;->e:I

    iput v0, p0, Ln4/a;->f:I

    iput-boolean v0, p0, Ln4/a;->g:Z

    return-void
.end method
