###### Class n5.b (n5.b)
.class public final Ln5/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:[B

.field public final b:Ld7/x;

.field public final c:Z

.field public final d:Ll5/m$a;

.field public e:Ll5/j;

.field public f:Ll5/w;

.field public g:I

.field public h:Lcom/google/android/exoplayer2/metadata/Metadata;

.field public i:Ll5/p;

.field public j:I

.field public k:I

.field public l:Ln5/a;

.field public m:I

.field public n:J


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2a

    new-array v0, v0, [B

    iput-object v0, p0, Ln5/b;->a:[B

    new-instance v0, Ld7/x;

    const v1, 0x8000

    new-array v1, v1, [B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ld7/x;-><init>([BI)V

    iput-object v0, p0, Ln5/b;->b:Ld7/x;

    iput-boolean v2, p0, Ln5/b;->c:Z

    new-instance v0, Ll5/m$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ln5/b;->d:Ll5/m$a;

    iput v2, p0, Ln5/b;->g:I

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 9

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-nez v3, :cond_a

    iput v0, p0, Ln5/b;->g:I

    goto :goto_11

    :cond_a
    iget-object p1, p0, Ln5/b;->l:Ln5/a;

    if-eqz p1, :cond_11

    invoke-virtual {p1, p3, p4}, Ll5/a;->c(J)V

    :cond_11
    :goto_11
    cmp-long p1, p3, v1

    if-nez p1, :cond_16

    goto :goto_18

    :cond_16
    const-wide/16 v1, -0x1

    :goto_18
    iput-wide v1, p0, Ln5/b;->n:J

    iput v0, p0, Ln5/b;->m:I

    iget-object p1, p0, Ln5/b;->b:Ld7/x;

    invoke-virtual {p1, v0}, Ld7/x;->x(I)V

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 4

    iput-object p1, p0, Ln5/b;->e:Ll5/j;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Ln5/b;->f:Ll5/w;

    invoke-interface {p1}, Ll5/j;->e()V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ll5/n;->a(Ll5/i;Z)Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v1, 0x4

    new-array v2, v1, [B

    check-cast p1, Ll5/e;

    invoke-virtual {p1, v2, v0, v1, v0}, Ll5/e;->b([BIIZ)Z

    aget-byte p1, v2, v0

    int-to-long v3, p1

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 p1, 0x18

    shl-long/2addr v3, p1

    const/4 p1, 0x1

    aget-byte v1, v2, p1

    int-to-long v7, v1

    and-long/2addr v7, v5

    const/16 v1, 0x10

    shl-long/2addr v7, v1

    or-long/2addr v3, v7

    const/4 v1, 0x2

    aget-byte v1, v2, v1

    int-to-long v7, v1

    and-long/2addr v7, v5

    const/16 v1, 0x8

    shl-long/2addr v7, v1

    or-long/2addr v3, v7

    const/4 v1, 0x3

    aget-byte v1, v2, v1

    int-to-long v1, v1

    and-long/2addr v1, v5

    or-long/2addr v1, v3

    const-wide/32 v3, 0x664c6143

    cmp-long v5, v1, v3

    if-nez v5, :cond_35

    return p1

    :cond_35
    return v0
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Ln5/b;->g:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_46b

    iget-object v5, v0, Ln5/b;->a:[B

    const/4 v6, 0x2

    if-eq v2, v3, :cond_460

    const/16 v7, 0x18

    const/16 v8, 0x8

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x3

    if-eq v2, v6, :cond_427

    const/4 v13, 0x7

    if-eq v2, v12, :cond_253

    const-wide/16 v15, 0x0

    const-wide/16 v17, -0x1

    const/4 v5, 0x5

    if-eq v2, v11, :cond_190

    if-ne v2, v5, :cond_18a

    iget-object v2, v0, Ln5/b;->f:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Ln5/b;->i:Ll5/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Ln5/b;->l:Ln5/a;

    if-eqz v2, :cond_3f

    iget-object v5, v2, Ll5/a;->c:Ll5/a$c;

    if-eqz v5, :cond_3f

    move-object/from16 v5, p2

    invoke-virtual {v2, v1, v5}, Ll5/a;->a(Ll5/i;Ll5/t;)I

    move-result v1

    return v1

    :cond_3f
    iget-wide v7, v0, Ln5/b;->n:J

    const/4 v2, -0x1

    cmp-long v5, v7, v17

    if-nez v5, :cond_9b

    iget-object v5, v0, Ln5/b;->i:Ll5/p;

    invoke-interface {v1}, Ll5/i;->d()V

    invoke-interface {v1, v3}, Ll5/i;->k(I)V

    new-array v7, v3, [B

    invoke-interface {v1, v4, v7, v3}, Ll5/i;->f(I[BI)V

    aget-byte v7, v7, v4

    and-int/2addr v7, v3

    if-ne v7, v3, :cond_5a

    const/4 v7, 0x1

    goto :goto_5b

    :cond_5a
    const/4 v7, 0x0

    :goto_5b
    invoke-interface {v1, v6}, Ll5/i;->k(I)V

    if-eqz v7, :cond_61

    goto :goto_62

    :cond_61
    const/4 v13, 0x6

    :goto_62
    new-instance v6, Ld7/x;

    invoke-direct {v6, v13}, Ld7/x;-><init>(I)V

    iget-object v8, v6, Ld7/x;->a:[B

    const/4 v9, 0x0

    :goto_6a
    if-ge v9, v13, :cond_77

    sub-int v11, v13, v9

    invoke-interface {v1, v9, v8, v11}, Ll5/i;->l(I[BI)I

    move-result v11

    if-ne v11, v2, :cond_75

    goto :goto_77

    :cond_75
    add-int/2addr v9, v11

    goto :goto_6a

    :cond_77
    :goto_77
    invoke-virtual {v6, v9}, Ld7/x;->z(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    :try_start_7d
    invoke-virtual {v6}, Ld7/x;->w()J

    move-result-wide v1
    :try_end_81
    .catch Ljava/lang/NumberFormatException; {:try_start_7d .. :try_end_81} :catch_8d

    if-eqz v7, :cond_85

    :goto_83
    move-wide v15, v1

    goto :goto_8b

    :cond_85
    iget v5, v5, Ll5/p;->b:I

    int-to-long v5, v5

    mul-long v1, v1, v5

    goto :goto_83

    :goto_8b
    move-wide v1, v15

    goto :goto_90

    :catch_8d
    nop

    const/4 v3, 0x0

    goto :goto_8b

    :goto_90
    if-eqz v3, :cond_96

    iput-wide v1, v0, Ln5/b;->n:J

    goto/16 :goto_189

    :cond_96
    invoke-static {v10, v10}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_9b
    iget-object v5, v0, Ln5/b;->b:Ld7/x;

    iget v6, v5, Ld7/x;->c:I

    const-wide/32 v7, 0xf4240

    const v10, 0x8000

    if-ge v6, v10, :cond_d7

    iget-object v11, v5, Ld7/x;->a:[B

    sub-int/2addr v10, v6

    invoke-interface {v1, v11, v6, v10}, Lc7/g;->read([BII)I

    move-result v1

    if-ne v1, v2, :cond_b1

    goto :goto_b2

    :cond_b1
    const/4 v3, 0x0

    :goto_b2
    if-nez v3, :cond_b9

    add-int/2addr v6, v1

    invoke-virtual {v5, v6}, Ld7/x;->z(I)V

    goto :goto_d8

    :cond_b9
    invoke-virtual {v5}, Ld7/x;->a()I

    move-result v1

    if-nez v1, :cond_d8

    iget-wide v3, v0, Ln5/b;->n:J

    mul-long v3, v3, v7

    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    sget v5, Ld7/j0;->a:I

    iget v1, v1, Ll5/p;->e:I

    int-to-long v5, v1

    div-long v8, v3, v5

    iget-object v7, v0, Ln5/b;->f:Ll5/w;

    iget v11, v0, Ln5/b;->m:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v7 .. v13}, Ll5/w;->d(JIIILl5/w$a;)V

    return v2

    :cond_d7
    const/4 v3, 0x0

    :cond_d8
    :goto_d8
    iget v1, v5, Ld7/x;->b:I

    iget v2, v0, Ln5/b;->m:I

    iget v6, v0, Ln5/b;->j:I

    if-ge v2, v6, :cond_ec

    sub-int/2addr v6, v2

    invoke-virtual {v5}, Ld7/x;->a()I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v5, v2}, Ld7/x;->B(I)V

    :cond_ec
    iget-object v2, v0, Ln5/b;->i:Ll5/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, v5, Ld7/x;->b:I

    :goto_f3
    iget v6, v5, Ld7/x;->c:I

    sub-int/2addr v6, v9

    iget-object v10, v0, Ln5/b;->d:Ll5/m$a;

    if-gt v2, v6, :cond_110

    invoke-virtual {v5, v2}, Ld7/x;->A(I)V

    iget-object v6, v0, Ln5/b;->i:Ll5/p;

    iget v11, v0, Ln5/b;->k:I

    invoke-static {v5, v6, v11, v10}, Ll5/m;->a(Ld7/x;Ll5/p;ILl5/m$a;)Z

    move-result v6

    if-eqz v6, :cond_10d

    invoke-virtual {v5, v2}, Ld7/x;->A(I)V

    iget-wide v2, v10, Ll5/m$a;->a:J

    goto :goto_143

    :cond_10d
    add-int/lit8 v2, v2, 0x1

    goto :goto_f3

    :cond_110
    if-eqz v3, :cond_13e

    :goto_112
    iget v3, v5, Ld7/x;->c:I

    iget v6, v0, Ln5/b;->j:I

    sub-int v6, v3, v6

    if-gt v2, v6, :cond_13a

    invoke-virtual {v5, v2}, Ld7/x;->A(I)V

    :try_start_11d
    iget-object v3, v0, Ln5/b;->i:Ll5/p;

    iget v6, v0, Ln5/b;->k:I

    invoke-static {v5, v3, v6, v10}, Ll5/m;->a(Ld7/x;Ll5/p;ILl5/m$a;)Z

    move-result v3
    :try_end_125
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_11d .. :try_end_125} :catch_126

    goto :goto_128

    :catch_126
    nop

    const/4 v3, 0x0

    :goto_128
    iget v6, v5, Ld7/x;->b:I

    iget v11, v5, Ld7/x;->c:I

    if-le v6, v11, :cond_12f

    const/4 v3, 0x0

    :cond_12f
    if-eqz v3, :cond_137

    invoke-virtual {v5, v2}, Ld7/x;->A(I)V

    iget-wide v2, v10, Ll5/m$a;->a:J

    goto :goto_143

    :cond_137
    add-int/lit8 v2, v2, 0x1

    goto :goto_112

    :cond_13a
    invoke-virtual {v5, v3}, Ld7/x;->A(I)V

    goto :goto_141

    :cond_13e
    invoke-virtual {v5, v2}, Ld7/x;->A(I)V

    :goto_141
    move-wide/from16 v2, v17

    :goto_143
    iget v6, v5, Ld7/x;->b:I

    sub-int/2addr v6, v1

    invoke-virtual {v5, v1}, Ld7/x;->A(I)V

    iget-object v1, v0, Ln5/b;->f:Ll5/w;

    invoke-interface {v1, v6, v5}, Ll5/w;->a(ILd7/x;)V

    iget v1, v0, Ln5/b;->m:I

    add-int v14, v1, v6

    iput v14, v0, Ln5/b;->m:I

    cmp-long v1, v2, v17

    if-eqz v1, :cond_172

    iget-wide v10, v0, Ln5/b;->n:J

    mul-long v10, v10, v7

    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    sget v6, Ld7/j0;->a:I

    iget v1, v1, Ll5/p;->e:I

    int-to-long v6, v1

    div-long v11, v10, v6

    iget-object v10, v0, Ln5/b;->f:Ll5/w;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x1

    invoke-interface/range {v10 .. v16}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v4, v0, Ln5/b;->m:I

    iput-wide v2, v0, Ln5/b;->n:J

    :cond_172
    invoke-virtual {v5}, Ld7/x;->a()I

    move-result v1

    if-ge v1, v9, :cond_189

    invoke-virtual {v5}, Ld7/x;->a()I

    move-result v1

    iget-object v2, v5, Ld7/x;->a:[B

    iget v3, v5, Ld7/x;->b:I

    invoke-static {v2, v3, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v5, v4}, Ld7/x;->A(I)V

    invoke-virtual {v5, v1}, Ld7/x;->z(I)V

    :cond_189
    :goto_189
    return v4

    :cond_18a
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_190
    invoke-interface {v1}, Ll5/i;->d()V

    new-array v2, v6, [B

    invoke-interface {v1, v4, v2, v6}, Ll5/i;->f(I[BI)V

    aget-byte v6, v2, v4

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v8

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v6

    shr-int/lit8 v3, v2, 0x2

    const/16 v6, 0x3ffe

    if-ne v3, v6, :cond_249

    invoke-interface {v1}, Ll5/i;->d()V

    iput v2, v0, Ln5/b;->k:I

    iget-object v2, v0, Ln5/b;->e:Ll5/j;

    sget v3, Ld7/j0;->a:I

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v6

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v28

    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    iget-object v3, v1, Ll5/p;->k:Ll5/p$a;

    if-eqz v3, :cond_1cd

    new-instance v3, Ll5/o;

    invoke-direct {v3, v1, v6, v7}, Ll5/o;-><init>(Ll5/p;J)V

    const/16 v16, 0x0

    goto/16 :goto_242

    :cond_1cd
    cmp-long v3, v28, v17

    if-eqz v3, :cond_237

    iget-wide v8, v1, Ll5/p;->j:J

    cmp-long v3, v8, v15

    if-lez v3, :cond_237

    new-instance v19, Ln5/a;

    iget v3, v0, Ln5/b;->k:I

    iget v8, v1, Ll5/p;->c:I

    new-instance v9, Lc5/b0;

    invoke-direct {v9, v1}, Lc5/b0;-><init>(Ljava/lang/Object;)V

    new-instance v10, Ln5/a$a;

    invoke-direct {v10, v1, v3}, Ln5/a$a;-><init>(Ll5/p;I)V

    invoke-virtual {v1}, Ll5/p;->c()J

    move-result-wide v22

    iget-wide v11, v1, Ll5/p;->j:J

    iget v3, v1, Ll5/p;->d:I

    if-lez v3, :cond_200

    const/16 v16, 0x0

    int-to-long v4, v3

    int-to-long v14, v8

    add-long/2addr v4, v14

    const-wide/16 v13, 0x2

    div-long/2addr v4, v13

    const-wide/16 v13, 0x1

    add-long/2addr v4, v13

    move-wide/from16 v30, v4

    :goto_1fe
    const/4 v1, 0x6

    goto :goto_221

    :cond_200
    const/16 v16, 0x0

    iget v3, v1, Ll5/p;->a:I

    iget v4, v1, Ll5/p;->b:I

    if-ne v3, v4, :cond_20c

    if-lez v3, :cond_20c

    int-to-long v3, v3

    goto :goto_20e

    :cond_20c
    const-wide/16 v3, 0x1000

    :goto_20e
    iget v5, v1, Ll5/p;->g:I

    int-to-long v13, v5

    mul-long v3, v3, v13

    iget v1, v1, Ll5/p;->h:I

    int-to-long v13, v1

    mul-long v3, v3, v13

    const-wide/16 v13, 0x8

    div-long/2addr v3, v13

    const-wide/16 v13, 0x40

    add-long/2addr v3, v13

    move-wide/from16 v30, v3

    goto :goto_1fe

    :goto_221
    invoke-static {v1, v8}, Ljava/lang/Math;->max(II)I

    move-result v32

    move-wide/from16 v26, v6

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    move-wide/from16 v24, v11

    invoke-direct/range {v19 .. v32}, Ll5/a;-><init>(Ll5/a$d;Ll5/a$f;JJJJJI)V

    move-object/from16 v1, v19

    iput-object v1, v0, Ln5/b;->l:Ln5/a;

    iget-object v3, v1, Ll5/a;->a:Ll5/a$a;

    goto :goto_242

    :cond_237
    const/16 v16, 0x0

    new-instance v3, Ll5/u$b;

    invoke-virtual {v1}, Ll5/p;->c()J

    move-result-wide v4

    invoke-direct {v3, v4, v5}, Ll5/u$b;-><init>(J)V

    :goto_242
    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    const/4 v15, 0x5

    iput v15, v0, Ln5/b;->g:I

    return v16

    :cond_249
    invoke-interface {v1}, Ll5/i;->d()V

    const-string v1, "First frame does not start with sync code."

    invoke-static {v10, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_253
    const/16 v16, 0x0

    iget-object v2, v0, Ln5/b;->i:Ll5/p;

    const/4 v3, 0x0

    :goto_258
    if-nez v3, :cond_404

    invoke-interface {v1}, Ll5/i;->d()V

    new-instance v3, Ld7/w;

    new-array v4, v11, [B

    invoke-direct {v3, v4, v11}, Ld7/w;-><init>([BI)V

    const/4 v6, 0x0

    invoke-interface {v1, v6, v4, v11}, Ll5/i;->f(I[BI)V

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v4

    invoke-virtual {v3, v13}, Ld7/w;->f(I)I

    move-result v8

    invoke-virtual {v3, v7}, Ld7/w;->f(I)I

    move-result v3

    add-int/2addr v3, v11

    if-nez v8, :cond_288

    const/16 v2, 0x26

    new-array v3, v2, [B

    invoke-interface {v1, v3, v6, v2}, Ll5/i;->readFully([BII)V

    new-instance v2, Ll5/p;

    invoke-direct {v2, v3, v11}, Ll5/p;-><init>([BI)V

    const/4 v14, 0x3

    const/16 v30, 0x18

    goto/16 :goto_3f1

    :cond_288
    if-eqz v2, :cond_3fe

    iget-object v9, v2, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-ne v8, v12, :cond_2cc

    new-instance v8, Ld7/x;

    invoke-direct {v8, v3}, Ld7/x;-><init>(I)V

    iget-object v9, v8, Ld7/x;->a:[B

    invoke-interface {v1, v9, v6, v3}, Ll5/i;->readFully([BII)V

    invoke-static {v8}, Ll5/n;->b(Ld7/x;)Ll5/p$a;

    move-result-object v28

    new-instance v18, Ll5/p;

    iget v3, v2, Ll5/p;->a:I

    iget v6, v2, Ll5/p;->b:I

    iget v8, v2, Ll5/p;->c:I

    iget v9, v2, Ll5/p;->d:I

    iget v10, v2, Ll5/p;->e:I

    iget v14, v2, Ll5/p;->g:I

    iget v15, v2, Ll5/p;->h:I

    move/from16 v21, v8

    const/16 v30, 0x18

    iget-wide v7, v2, Ll5/p;->j:J

    iget-object v2, v2, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    move-object/from16 v29, v2

    move/from16 v19, v3

    move/from16 v20, v6

    move-wide/from16 v26, v7

    move/from16 v22, v9

    move/from16 v23, v10

    move/from16 v24, v14

    move/from16 v25, v15

    invoke-direct/range {v18 .. v29}, Ll5/p;-><init>(IIIIIIIJLl5/p$a;Lcom/google/android/exoplayer2/metadata/Metadata;)V

    :goto_2c7
    move-object/from16 v2, v18

    const/4 v14, 0x3

    goto/16 :goto_3f1

    :cond_2cc
    const/16 v30, 0x18

    if-ne v8, v11, :cond_342

    new-instance v6, Ld7/x;

    invoke-direct {v6, v3}, Ld7/x;-><init>(I)V

    iget-object v7, v6, Ld7/x;->a:[B

    const/4 v8, 0x0

    invoke-interface {v1, v7, v8, v3}, Ll5/i;->readFully([BII)V

    invoke-virtual {v6, v11}, Ld7/x;->B(I)V

    invoke-static {v6, v8, v8}, Ll5/x;->a(Ld7/x;ZZ)Ll5/x$a;

    move-result-object v3

    iget-object v3, v3, Ll5/x$a;->a:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v3, v6}, Ll5/p;->a(Ljava/util/List;Ljava/util/List;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v3

    if-nez v9, :cond_2f3

    move-object/from16 v29, v3

    goto :goto_318

    :cond_2f3
    if-nez v3, :cond_2f6

    goto :goto_2fb

    :cond_2f6
    iget-object v3, v3, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v6, v3

    if-nez v6, :cond_2fe

    :goto_2fb
    move-object/from16 v29, v9

    goto :goto_318

    :cond_2fe
    new-instance v6, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v7, v9, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    sget v8, Ld7/j0;->a:I

    array-length v8, v7

    array-length v9, v3

    add-int/2addr v8, v9

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    array-length v7, v7

    array-length v9, v3

    const/4 v10, 0x0

    invoke-static {v3, v10, v8, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v8, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v6, v8}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object/from16 v29, v6

    :goto_318
    new-instance v18, Ll5/p;

    iget v3, v2, Ll5/p;->a:I

    iget v6, v2, Ll5/p;->b:I

    iget v7, v2, Ll5/p;->c:I

    iget v8, v2, Ll5/p;->d:I

    iget v9, v2, Ll5/p;->e:I

    iget v10, v2, Ll5/p;->g:I

    iget v14, v2, Ll5/p;->h:I

    move/from16 v25, v14

    iget-wide v13, v2, Ll5/p;->j:J

    iget-object v2, v2, Ll5/p;->k:Ll5/p$a;

    move-object/from16 v28, v2

    move/from16 v19, v3

    move/from16 v20, v6

    move/from16 v21, v7

    move/from16 v22, v8

    move/from16 v23, v9

    move/from16 v24, v10

    move-wide/from16 v26, v13

    invoke-direct/range {v18 .. v29}, Ll5/p;-><init>(IIIIIIIJLl5/p$a;Lcom/google/android/exoplayer2/metadata/Metadata;)V

    goto :goto_2c7

    :cond_342
    const/4 v6, 0x6

    if-ne v8, v6, :cond_3ed

    new-instance v6, Ld7/x;

    invoke-direct {v6, v3}, Ld7/x;-><init>(I)V

    iget-object v7, v6, Ld7/x;->a:[B

    const/4 v8, 0x0

    invoke-interface {v1, v7, v8, v3}, Ll5/i;->readFully([BII)V

    invoke-virtual {v6, v11}, Ld7/x;->B(I)V

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v19

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v3

    sget-object v7, Lp9/c;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v3, v7}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v3

    sget-object v7, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v3, v7}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v22

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v23

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v24

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v25

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v3

    new-array v7, v3, [B

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7, v3}, Ld7/x;->c(I[BI)V

    new-instance v18, Lcom/google/android/exoplayer2/metadata/flac/PictureFrame;

    move-object/from16 v26, v7

    invoke-direct/range {v18 .. v26}, Lcom/google/android/exoplayer2/metadata/flac/PictureFrame;-><init>(ILjava/lang/String;Ljava/lang/String;IIII[B)V

    invoke-static/range {v18 .. v18}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v6, v3}, Ll5/p;->a(Ljava/util/List;Ljava/util/List;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v3

    if-nez v9, :cond_39b

    move-object/from16 v29, v3

    goto :goto_3c0

    :cond_39b
    if-nez v3, :cond_39e

    goto :goto_3a3

    :cond_39e
    iget-object v3, v3, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v6, v3

    if-nez v6, :cond_3a6

    :goto_3a3
    move-object/from16 v29, v9

    goto :goto_3c0

    :cond_3a6
    new-instance v6, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v7, v9, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    sget v8, Ld7/j0;->a:I

    array-length v8, v7

    array-length v9, v3

    add-int/2addr v8, v9

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    array-length v7, v7

    array-length v9, v3

    const/4 v10, 0x0

    invoke-static {v3, v10, v8, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v8, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v6, v8}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object/from16 v29, v6

    :goto_3c0
    new-instance v18, Ll5/p;

    iget v3, v2, Ll5/p;->a:I

    iget v6, v2, Ll5/p;->b:I

    iget v7, v2, Ll5/p;->c:I

    iget v8, v2, Ll5/p;->d:I

    iget v9, v2, Ll5/p;->e:I

    iget v10, v2, Ll5/p;->g:I

    iget v13, v2, Ll5/p;->h:I

    move/from16 v25, v13

    const/4 v14, 0x3

    iget-wide v12, v2, Ll5/p;->j:J

    iget-object v2, v2, Ll5/p;->k:Ll5/p$a;

    move-object/from16 v28, v2

    move/from16 v19, v3

    move/from16 v20, v6

    move/from16 v21, v7

    move/from16 v22, v8

    move/from16 v23, v9

    move/from16 v24, v10

    move-wide/from16 v26, v12

    invoke-direct/range {v18 .. v29}, Ll5/p;-><init>(IIIIIIIJLl5/p$a;Lcom/google/android/exoplayer2/metadata/Metadata;)V

    move-object/from16 v2, v18

    goto :goto_3f1

    :cond_3ed
    const/4 v14, 0x3

    invoke-interface {v1, v3}, Ll5/i;->n(I)V

    :goto_3f1
    sget v3, Ld7/j0;->a:I

    iput-object v2, v0, Ln5/b;->i:Ll5/p;

    move v3, v4

    const/16 v7, 0x18

    const/4 v12, 0x3

    const/4 v13, 0x7

    const/16 v16, 0x0

    goto/16 :goto_258

    :cond_3fe
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    :cond_404
    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Ln5/b;->i:Ll5/p;

    iget v1, v1, Ll5/p;->c:I

    const/4 v6, 0x6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Ln5/b;->j:I

    iget-object v1, v0, Ln5/b;->f:Ll5/w;

    sget v2, Ld7/j0;->a:I

    iget-object v2, v0, Ln5/b;->i:Ll5/p;

    iget-object v3, v0, Ln5/b;->h:Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v2, v5, v3}, Ll5/p;->d([BLcom/google/android/exoplayer2/metadata/Metadata;)Lcom/google/android/exoplayer2/Format;

    move-result-object v2

    invoke-interface {v1, v2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput v11, v0, Ln5/b;->g:I

    const/4 v2, 0x0

    return v2

    :cond_427
    const/4 v2, 0x0

    const/4 v14, 0x3

    const/16 v30, 0x18

    new-array v4, v11, [B

    invoke-interface {v1, v4, v2, v11}, Ll5/i;->readFully([BII)V

    aget-byte v1, v4, v2

    int-to-long v1, v1

    const-wide/16 v11, 0xff

    and-long/2addr v1, v11

    shl-long v1, v1, v30

    aget-byte v3, v4, v3

    const/16 v7, 0x10

    const/16 v13, 0x8

    int-to-long v8, v3

    and-long/2addr v8, v11

    shl-long v7, v8, v7

    or-long/2addr v1, v7

    aget-byte v3, v4, v6

    int-to-long v5, v3

    and-long/2addr v5, v11

    shl-long/2addr v5, v13

    or-long/2addr v1, v5

    aget-byte v3, v4, v14

    int-to-long v3, v3

    and-long/2addr v3, v11

    or-long/2addr v1, v3

    const-wide/32 v3, 0x664c6143

    cmp-long v5, v1, v3

    if-nez v5, :cond_459

    iput v14, v0, Ln5/b;->g:I

    const/4 v8, 0x0

    return v8

    :cond_459
    const-string v1, "Failed to read FLAC stream marker."

    invoke-static {v10, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_460
    const/4 v8, 0x0

    array-length v2, v5

    invoke-interface {v1, v8, v5, v2}, Ll5/i;->f(I[BI)V

    invoke-interface {v1}, Ll5/i;->d()V

    iput v6, v0, Ln5/b;->g:I

    return v8

    :cond_46b
    iget-boolean v2, v0, Ln5/b;->c:Z

    xor-int/2addr v2, v3

    invoke-interface {v1}, Ll5/i;->d()V

    invoke-interface {v1}, Ll5/i;->i()J

    move-result-wide v4

    invoke-static {v1, v2}, Ll5/n;->a(Ll5/i;Z)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v2

    invoke-interface {v1}, Ll5/i;->i()J

    move-result-wide v6

    sub-long/2addr v6, v4

    long-to-int v4, v6

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    iput-object v2, v0, Ln5/b;->h:Lcom/google/android/exoplayer2/metadata/Metadata;

    iput v3, v0, Ln5/b;->g:I

    const/16 v16, 0x0

    return v16
.end method

.method public final release()V
    .registers 1

    return-void
.end method
