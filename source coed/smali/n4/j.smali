###### Class n4.j (n4.j)
.class public final Ln4/j;
.super Ln4/e;


# instance fields
.field public final b:Lb5/m;

.field public final c:Lb5/j;

.field public d:I

.field public e:I

.field public f:Z

.field public g:Z

.field public h:J

.field public i:I

.field public j:J


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 4

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    const/4 p1, 0x0

    iput p1, p0, Ln4/j;->d:I

    new-instance v0, Lb5/m;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Ln4/j;->b:Lb5/m;

    iget-object v0, v0, Lb5/m;->a:[B

    const/4 v1, -0x1

    aput-byte v1, v0, p1

    new-instance p1, Lb5/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/j;->c:Lb5/j;

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_4
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_f6

    iget v2, v0, Ln4/j;->d:I

    iget-object v3, v0, Ln4/j;->b:Lb5/m;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_b7

    iget-object v7, v0, Ln4/e;->a:Li4/m;

    if-eq v2, v6, :cond_4a

    if-eq v2, v5, :cond_1a

    goto :goto_4

    :cond_1a
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    iget v3, v0, Ln4/j;->i:I

    iget v5, v0, Ln4/j;->e:I

    sub-int/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-interface {v7, v2, v1}, Li4/m;->i(ILb5/m;)V

    iget v3, v0, Ln4/j;->e:I

    add-int/2addr v3, v2

    iput v3, v0, Ln4/j;->e:I

    iget v9, v0, Ln4/j;->i:I

    if-ge v3, v9, :cond_34

    goto :goto_4

    :cond_34
    iget-wide v6, v0, Ln4/j;->j:J

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v5, v0, Ln4/e;->a:Li4/m;

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Li4/m;->g(JIII[B)V

    iget-wide v2, v0, Ln4/j;->j:J

    iget-wide v5, v0, Ln4/j;->h:J

    add-long/2addr v2, v5

    iput-wide v2, v0, Ln4/j;->j:J

    iput v4, v0, Ln4/j;->e:I

    iput v4, v0, Ln4/j;->d:I

    goto :goto_4

    :cond_4a
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    iget v8, v0, Ln4/j;->e:I

    const/4 v9, 0x4

    rsub-int/lit8 v8, v8, 0x4

    invoke-static {v2, v8}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v8, v3, Lb5/m;->a:[B

    iget v10, v0, Ln4/j;->e:I

    invoke-virtual {v1, v10, v8, v2}, Lb5/m;->c(I[BI)V

    iget v8, v0, Ln4/j;->e:I

    add-int/2addr v8, v2

    iput v8, v0, Ln4/j;->e:I

    if-ge v8, v9, :cond_66

    goto :goto_4

    :cond_66
    invoke-virtual {v3, v4}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v2

    iget-object v8, v0, Ln4/j;->c:Lb5/j;

    invoke-static {v2, v8}, Lb5/j;->b(ILb5/j;)Z

    move-result v2

    if-nez v2, :cond_7a

    iput v4, v0, Ln4/j;->e:I

    iput v6, v0, Ln4/j;->d:I

    goto :goto_4

    :cond_7a
    iget v2, v8, Lb5/j;->c:I

    iput v2, v0, Ln4/j;->i:I

    iget-boolean v2, v0, Ln4/j;->f:Z

    if-nez v2, :cond_ad

    iget v2, v8, Lb5/j;->g:I

    int-to-long v10, v2

    const-wide/32 v12, 0xf4240

    mul-long v10, v10, v12

    iget v2, v8, Lb5/j;->d:I

    int-to-long v12, v2

    div-long/2addr v10, v12

    iput-wide v10, v0, Ln4/j;->h:J

    iget-object v13, v8, Lb5/j;->b:Ljava/lang/String;

    iget v8, v8, Lb5/j;->e:I

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/4 v12, 0x0

    const/4 v14, -0x1

    const/16 v15, 0x1000

    const-wide/16 v16, -0x1

    const/16 v20, 0x0

    move/from16 v19, v2

    move/from16 v18, v8

    invoke-static/range {v12 .. v22}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    invoke-interface {v7, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iput-boolean v6, v0, Ln4/j;->f:Z

    :cond_ad
    invoke-virtual {v3, v4}, Lb5/m;->w(I)V

    invoke-interface {v7, v9, v3}, Li4/m;->i(ILb5/m;)V

    iput v5, v0, Ln4/j;->d:I

    goto/16 :goto_4

    :cond_b7
    iget-object v2, v1, Lb5/m;->a:[B

    iget v7, v1, Lb5/m;->b:I

    iget v8, v1, Lb5/m;->c:I

    :goto_bd
    if-ge v7, v8, :cond_f1

    aget-byte v9, v2, v7

    and-int/lit16 v10, v9, 0xff

    const/16 v11, 0xff

    if-ne v10, v11, :cond_c9

    const/4 v10, 0x1

    goto :goto_ca

    :cond_c9
    const/4 v10, 0x0

    :goto_ca
    iget-boolean v11, v0, Ln4/j;->g:Z

    if-eqz v11, :cond_d6

    and-int/lit16 v9, v9, 0xe0

    const/16 v11, 0xe0

    if-ne v9, v11, :cond_d6

    const/4 v9, 0x1

    goto :goto_d7

    :cond_d6
    const/4 v9, 0x0

    :goto_d7
    iput-boolean v10, v0, Ln4/j;->g:Z

    if-eqz v9, :cond_ee

    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v1, v8}, Lb5/m;->w(I)V

    iput-boolean v4, v0, Ln4/j;->g:Z

    iget-object v3, v3, Lb5/m;->a:[B

    aget-byte v2, v2, v7

    aput-byte v2, v3, v6

    iput v5, v0, Ln4/j;->e:I

    iput v6, v0, Ln4/j;->d:I

    goto/16 :goto_4

    :cond_ee
    add-int/lit8 v7, v7, 0x1

    goto :goto_bd

    :cond_f1
    invoke-virtual {v1, v8}, Lb5/m;->w(I)V

    goto/16 :goto_4

    :cond_f6
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/j;->j:J

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ln4/j;->d:I

    iput v0, p0, Ln4/j;->e:I

    iput-boolean v0, p0, Ln4/j;->g:Z

    return-void
.end method
