###### Class n4.d (n4.d)
.class public final Ln4/d;
.super Ln4/e;


# instance fields
.field public final b:Lb5/m;

.field public c:I

.field public d:I

.field public e:I

.field public f:J

.field public g:Lcom/google/android/exoplayer/MediaFormat;

.field public h:I

.field public i:J


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 6

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    new-instance p1, Lb5/m;

    const/16 v0, 0xf

    new-array v0, v0, [B

    invoke-direct {p1, v0}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Ln4/d;->b:Lb5/m;

    const/16 p1, 0x7f

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, -0x2

    const/4 v2, 0x1

    aput-byte p1, v0, v2

    const/4 p1, 0x2

    const/16 v3, -0x80

    aput-byte v3, v0, p1

    const/4 p1, 0x3

    aput-byte v2, v0, p1

    iput v1, p0, Ln4/d;->c:I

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

    if-lez v2, :cond_123

    iget v2, v0, Ln4/d;->c:I

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_103

    iget-object v6, v0, Ln4/e;->a:Li4/m;

    const/4 v7, 0x2

    if-eq v2, v4, :cond_46

    if-eq v2, v7, :cond_19

    goto :goto_4

    :cond_19
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    iget v3, v0, Ln4/d;->h:I

    iget v4, v0, Ln4/d;->d:I

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-interface {v6, v2, v1}, Li4/m;->i(ILb5/m;)V

    iget v3, v0, Ln4/d;->d:I

    add-int/2addr v3, v2

    iput v3, v0, Ln4/d;->d:I

    iget v10, v0, Ln4/d;->h:I

    if-ne v3, v10, :cond_4

    iget-wide v7, v0, Ln4/d;->i:J

    const/4 v11, 0x0

    const/4 v12, 0x0

    iget-object v6, v0, Ln4/e;->a:Li4/m;

    const/4 v9, 0x1

    invoke-interface/range {v6 .. v12}, Li4/m;->g(JIII[B)V

    iget-wide v2, v0, Ln4/d;->i:J

    iget-wide v6, v0, Ln4/d;->f:J

    add-long/2addr v2, v6

    iput-wide v2, v0, Ln4/d;->i:J

    iput v5, v0, Ln4/d;->c:I

    goto :goto_4

    :cond_46
    iget-object v2, v0, Ln4/d;->b:Lb5/m;

    iget-object v8, v2, Lb5/m;->a:[B

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v9

    iget v10, v0, Ln4/d;->d:I

    const/16 v11, 0xf

    rsub-int/lit8 v10, v10, 0xf

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget v10, v0, Ln4/d;->d:I

    invoke-virtual {v1, v10, v8, v9}, Lb5/m;->c(I[BI)V

    iget v8, v0, Ln4/d;->d:I

    add-int/2addr v8, v9

    iput v8, v0, Ln4/d;->d:I

    if-ne v8, v11, :cond_4

    iget-object v8, v2, Lb5/m;->a:[B

    iget-object v9, v0, Ln4/d;->g:Lcom/google/android/exoplayer/MediaFormat;

    const/4 v10, 0x5

    const/4 v12, 0x6

    if-nez v9, :cond_c8

    array-length v9, v8

    sget-object v13, Lb5/c;->d:Lb5/l;

    iput-object v8, v13, Lb5/l;->b:[B

    iput v5, v13, Lb5/l;->c:I

    iput v5, v13, Lb5/l;->d:I

    iput v9, v13, Lb5/l;->e:I

    const/16 v9, 0x3c

    invoke-virtual {v13, v9}, Lb5/l;->l(I)V

    invoke-virtual {v13, v12}, Lb5/l;->f(I)I

    move-result v9

    sget-object v14, Lb5/c;->a:[I

    aget v9, v14, v9

    invoke-virtual {v13, v3}, Lb5/l;->f(I)I

    move-result v14

    sget-object v15, Lb5/c;->b:[I

    aget v23, v15, v14

    invoke-virtual {v13, v10}, Lb5/l;->f(I)I

    move-result v14

    const/16 v15, 0x1d

    if-lt v14, v15, :cond_98

    const/4 v14, -0x1

    const/16 v18, -0x1

    goto :goto_a1

    :cond_98
    sget-object v15, Lb5/c;->c:[I

    aget v14, v15, v14

    mul-int/lit16 v14, v14, 0x3e8

    div-int/2addr v14, v7

    move/from16 v18, v14

    :goto_a1
    const/16 v14, 0xa

    invoke-virtual {v13, v14}, Lb5/l;->l(I)V

    invoke-virtual {v13, v7}, Lb5/l;->f(I)I

    move-result v13

    if-lez v13, :cond_ae

    const/4 v13, 0x1

    goto :goto_af

    :cond_ae
    const/4 v13, 0x0

    :goto_af
    add-int v22, v9, v13

    const/16 v24, 0x0

    const/16 v26, -0x1

    const/16 v16, 0x0

    const-string v17, "audio/vnd.dts"

    const/16 v19, -0x1

    const-wide/16 v20, -0x1

    const/16 v25, 0x0

    invoke-static/range {v16 .. v26}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v9

    iput-object v9, v0, Ln4/d;->g:Lcom/google/android/exoplayer/MediaFormat;

    invoke-interface {v6, v9}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    :cond_c8
    aget-byte v9, v8, v10

    and-int/lit8 v10, v9, 0x2

    shl-int/lit8 v10, v10, 0xc

    aget-byte v13, v8, v12

    and-int/lit16 v13, v13, 0xff

    shl-int/2addr v13, v3

    or-int/2addr v10, v13

    const/4 v13, 0x7

    aget-byte v13, v8, v13

    and-int/lit16 v13, v13, 0xf0

    shr-int/2addr v13, v3

    or-int/2addr v10, v13

    add-int/2addr v10, v4

    iput v10, v0, Ln4/d;->h:I

    aget-byte v3, v8, v3

    and-int/2addr v3, v4

    shl-int/2addr v3, v12

    and-int/lit16 v8, v9, 0xfc

    shr-int/2addr v8, v7

    or-int/2addr v3, v8

    add-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x20

    int-to-long v3, v3

    const-wide/32 v8, 0xf4240

    mul-long v3, v3, v8

    iget-object v8, v0, Ln4/d;->g:Lcom/google/android/exoplayer/MediaFormat;

    iget v8, v8, Lcom/google/android/exoplayer/MediaFormat;->r:I

    int-to-long v8, v8

    div-long/2addr v3, v8

    long-to-int v4, v3

    int-to-long v3, v4

    iput-wide v3, v0, Ln4/d;->f:J

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-interface {v6, v11, v2}, Li4/m;->i(ILb5/m;)V

    iput v7, v0, Ln4/d;->c:I

    goto/16 :goto_4

    :cond_103
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_4

    iget v2, v0, Ln4/d;->e:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, v0, Ln4/d;->e:I

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v6

    or-int/2addr v2, v6

    iput v2, v0, Ln4/d;->e:I

    const v6, 0x7ffe8001

    if-ne v2, v6, :cond_103

    iput v5, v0, Ln4/d;->e:I

    iput v3, v0, Ln4/d;->d:I

    iput v4, v0, Ln4/d;->c:I

    goto/16 :goto_4

    :cond_123
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/d;->i:J

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ln4/d;->c:I

    iput v0, p0, Ln4/d;->d:I

    iput v0, p0, Ln4/d;->e:I

    return-void
.end method
