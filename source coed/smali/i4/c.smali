###### Class i4.c (i4.c)
.class public Li4/c;
.super Ljava/lang/Object;

# interfaces
.implements Li4/m;


# instance fields
.field public final a:Li4/k;

.field public final b:Lc4/c0;

.field public c:Z

.field public d:J

.field public e:J

.field public volatile f:J

.field public volatile g:Lcom/google/android/exoplayer/MediaFormat;


# direct methods
.method public constructor <init>(La5/h;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Li4/k;

    invoke-direct {v0, p1}, Li4/k;-><init>(La5/h;)V

    iput-object v0, p0, Li4/c;->a:Li4/k;

    new-instance p1, Lc4/c0;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lc4/c0;-><init>(I)V

    iput-object p1, p0, Li4/c;->b:Lc4/c0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Li4/c;->c:Z

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Li4/c;->d:J

    iput-wide v0, p0, Li4/c;->e:J

    iput-wide v0, p0, Li4/c;->f:J

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 8

    iget-object v0, p0, Li4/c;->a:Li4/k;

    iget-object v1, p0, Li4/c;->b:Lc4/c0;

    invoke-virtual {v0, v1}, Li4/k;->b(Lc4/c0;)Z

    move-result v2

    iget-boolean v3, p0, Li4/c;->c:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_23

    :goto_d
    if-eqz v2, :cond_23

    iget v3, v1, Lc4/c0;->d:I

    and-int/2addr v3, v4

    if-eqz v3, :cond_15

    goto :goto_23

    :cond_15
    iget-object v2, v0, Li4/k;->c:Li4/k$a;

    invoke-virtual {v2}, Li4/k$a;->a()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Li4/k;->a(J)V

    invoke-virtual {v0, v1}, Li4/k;->b(Lc4/c0;)Z

    move-result v2

    goto :goto_d

    :cond_23
    :goto_23
    if-nez v2, :cond_26

    goto :goto_34

    :cond_26
    iget-wide v2, p0, Li4/c;->e:J

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long v0, v2, v5

    if-eqz v0, :cond_36

    iget-wide v0, v1, Lc4/c0;->e:J

    cmp-long v5, v0, v2

    if-ltz v5, :cond_36

    :goto_34
    const/4 v0, 0x0

    return v0

    :cond_36
    return v4
.end method

.method public final b()V
    .registers 12

    iget-object v0, p0, Li4/c;->a:Li4/k;

    iget-object v1, v0, Li4/k;->c:Li4/k$a;

    const/4 v2, 0x0

    iput v2, v1, Li4/k$a;->h:I

    iput v2, v1, Li4/k$a;->i:I

    iput v2, v1, Li4/k$a;->j:I

    iput v2, v1, Li4/k$a;->g:I

    iget-object v1, v0, Li4/k;->a:La5/h;

    iget-object v2, v0, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingDeque;->size()I

    move-result v3

    new-array v3, v3, [La5/a;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/LinkedBlockingDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [La5/a;

    monitor-enter v1

    :try_start_1e
    iget v4, v1, La5/h;->c:I

    array-length v5, v3

    add-int/2addr v5, v4

    iget-object v6, v1, La5/h;->d:Ljava/lang/Object;

    check-cast v6, [La5/a;

    array-length v7, v6

    if-lt v5, v7, :cond_3d

    array-length v5, v6

    mul-int/lit8 v5, v5, 0x2

    array-length v7, v3

    add-int/2addr v4, v7

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [La5/a;

    iput-object v4, v1, La5/h;->d:Ljava/lang/Object;

    goto :goto_3d

    :catchall_3b
    move-exception v0

    goto :goto_89

    :cond_3d
    :goto_3d
    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_40
    if-ge v6, v4, :cond_63

    aget-object v7, v3, v6

    iget-object v8, v7, La5/a;->a:[B

    if-eqz v8, :cond_50

    array-length v8, v8

    iget v9, v1, La5/h;->a:I

    if-ne v8, v9, :cond_4e

    goto :goto_50

    :cond_4e
    const/4 v8, 0x0

    goto :goto_51

    :cond_50
    :goto_50
    const/4 v8, 0x1

    :goto_51
    invoke-static {v8}, La1/h;->d(Z)V

    iget-object v8, v1, La5/h;->d:Ljava/lang/Object;

    check-cast v8, [La5/a;

    iget v9, v1, La5/h;->c:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v1, La5/h;->c:I

    aput-object v7, v8, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_40

    :cond_63
    iget v4, v1, La5/h;->b:I

    array-length v3, v3

    sub-int/2addr v4, v3

    iput v4, v1, La5/h;->b:I

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_6c
    .catchall {:try_start_1e .. :try_end_6c} :catchall_3b

    monitor-exit v1

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingDeque;->clear()V

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Li4/k;->g:J

    iput-wide v1, v0, Li4/k;->h:J

    const/4 v1, 0x0

    iput-object v1, v0, Li4/k;->i:La5/a;

    iget v1, v0, Li4/k;->b:I

    iput v1, v0, Li4/k;->j:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Li4/c;->c:Z

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Li4/c;->d:J

    iput-wide v0, p0, Li4/c;->e:J

    iput-wide v0, p0, Li4/c;->f:J

    return-void

    :goto_89
    :try_start_89
    monitor-exit v1
    :try_end_8a
    .catchall {:try_start_89 .. :try_end_8a} :catchall_3b

    throw v0
.end method

.method public final c(Lc4/c0;)Z
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Li4/c;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_c

    return v3

    :cond_c
    iget-object v2, v0, Li4/c;->a:Li4/k;

    iget-object v4, v2, Li4/k;->c:Li4/k$a;

    iget-object v5, v2, Li4/k;->e:Li4/k$b;

    invoke-virtual {v4, v1, v5}, Li4/k$a;->b(Lc4/c0;Li4/k$b;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_1c

    :goto_19
    const/4 v14, 0x0

    goto/16 :goto_145

    :cond_1c
    iget v6, v1, Lc4/c0;->d:I

    const/4 v8, 0x2

    and-int/2addr v6, v8

    if-eqz v6, :cond_dc

    iget-wide v9, v5, Li4/k$b;->a:J

    iget-object v6, v2, Li4/k;->f:Lb5/m;

    iget-object v11, v6, Lb5/m;->a:[B

    invoke-virtual {v2, v9, v10, v11, v7}, Li4/k;->d(J[BI)V

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    iget-object v11, v6, Lb5/m;->a:[B

    aget-byte v11, v11, v3

    and-int/lit16 v12, v11, 0x80

    if-eqz v12, :cond_38

    const/4 v12, 0x1

    goto :goto_39

    :cond_38
    const/4 v12, 0x0

    :goto_39
    and-int/lit8 v11, v11, 0x7f

    iget-object v13, v1, Lc4/c0;->a:Lc4/d;

    iget-object v14, v13, Lc4/d;->a:[B

    const/16 v15, 0x10

    if-nez v14, :cond_47

    new-array v14, v15, [B

    iput-object v14, v13, Lc4/d;->a:[B

    :cond_47
    iget-object v14, v13, Lc4/d;->a:[B

    invoke-virtual {v2, v9, v10, v14, v11}, Li4/k;->d(J[BI)V

    move-object/from16 v16, v4

    int-to-long v3, v11

    add-long/2addr v9, v3

    if-eqz v12, :cond_63

    iget-object v3, v6, Lb5/m;->a:[B

    invoke-virtual {v2, v9, v10, v3, v8}, Li4/k;->d(J[BI)V

    const-wide/16 v3, 0x2

    add-long/2addr v9, v3

    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Lb5/m;->w(I)V

    invoke-virtual {v6}, Lb5/m;->s()I

    move-result v3

    goto :goto_64

    :cond_63
    const/4 v3, 0x1

    :goto_64
    iget-object v4, v13, Lc4/d;->b:[I

    if-eqz v4, :cond_6b

    array-length v8, v4

    if-ge v8, v3, :cond_6d

    :cond_6b
    new-array v4, v3, [I

    :cond_6d
    iget-object v8, v13, Lc4/d;->c:[I

    if-eqz v8, :cond_74

    array-length v11, v8

    if-ge v11, v3, :cond_76

    :cond_74
    new-array v8, v3, [I

    :cond_76
    if-eqz v12, :cond_a0

    mul-int/lit8 v11, v3, 0x6

    iget v12, v6, Lb5/m;->c:I

    if-ge v12, v11, :cond_83

    new-array v12, v11, [B

    invoke-virtual {v6, v11, v12}, Lb5/m;->u(I[B)V

    :cond_83
    iget-object v12, v6, Lb5/m;->a:[B

    invoke-virtual {v2, v9, v10, v12, v11}, Li4/k;->d(J[BI)V

    int-to-long v11, v11

    add-long/2addr v9, v11

    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Lb5/m;->w(I)V

    const/4 v11, 0x0

    :goto_8f
    if-ge v11, v3, :cond_ad

    invoke-virtual {v6}, Lb5/m;->s()I

    move-result v12

    aput v12, v4, v11

    invoke-virtual {v6}, Lb5/m;->q()I

    move-result v12

    aput v12, v8, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_8f

    :cond_a0
    const/4 v14, 0x0

    aput v14, v4, v14

    iget v6, v1, Lc4/c0;->c:I

    iget-wide v11, v5, Li4/k$b;->a:J

    sub-long v11, v9, v11

    long-to-int v12, v11

    sub-int/2addr v6, v12

    aput v6, v8, v14

    :cond_ad
    iget-object v6, v5, Li4/k$b;->b:[B

    iget-object v11, v13, Lc4/d;->a:[B

    iput-object v4, v13, Lc4/d;->b:[I

    iput-object v8, v13, Lc4/d;->c:[I

    iput-object v11, v13, Lc4/d;->a:[B

    sget v12, Lb5/r;->a:I

    if-lt v12, v15, :cond_ce

    iget-object v12, v13, Lc4/d;->d:Landroid/media/MediaCodec$CryptoInfo;

    const/16 v23, 0x1

    move/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v21, v6

    move-object/from16 v20, v8

    move-object/from16 v22, v11

    move-object/from16 v17, v12

    invoke-virtual/range {v17 .. v23}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    :cond_ce
    iget-wide v3, v5, Li4/k$b;->a:J

    sub-long/2addr v9, v3

    long-to-int v6, v9

    int-to-long v8, v6

    add-long/2addr v3, v8

    iput-wide v3, v5, Li4/k$b;->a:J

    iget v3, v1, Lc4/c0;->c:I

    sub-int/2addr v3, v6

    iput v3, v1, Lc4/c0;->c:I

    goto :goto_de

    :cond_dc
    move-object/from16 v16, v4

    :goto_de
    iget v3, v1, Lc4/c0;->c:I

    iget-object v4, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    if-nez v4, :cond_eb

    invoke-virtual {v1, v3}, Lc4/c0;->b(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    goto :goto_111

    :cond_eb
    invoke-virtual {v4}, Ljava/nio/Buffer;->capacity()I

    move-result v4

    iget-object v6, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    move-result v6

    add-int/2addr v3, v6

    if-lt v4, v3, :cond_f9

    goto :goto_111

    :cond_f9
    invoke-virtual {v1, v3}, Lc4/c0;->b(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-lez v6, :cond_10f

    iget-object v4, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    const/4 v14, 0x0

    invoke-virtual {v4, v14}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v4, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :cond_10f
    iput-object v3, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    :goto_111
    iget-wide v3, v5, Li4/k$b;->a:J

    iget-object v5, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    iget v6, v1, Lc4/c0;->c:I

    :goto_117
    if-lez v6, :cond_13c

    invoke-virtual {v2, v3, v4}, Li4/k;->a(J)V

    iget-wide v8, v2, Li4/k;->g:J

    sub-long v8, v3, v8

    long-to-int v9, v8

    iget v8, v2, Li4/k;->b:I

    sub-int/2addr v8, v9

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    iget-object v10, v2, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v10}, Ljava/util/concurrent/LinkedBlockingDeque;->peek()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La5/a;

    iget-object v11, v10, La5/a;->a:[B

    iget v10, v10, La5/a;->b:I

    add-int/2addr v10, v9

    invoke-virtual {v5, v11, v10, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    int-to-long v9, v8

    add-long/2addr v3, v9

    sub-int/2addr v6, v8

    goto :goto_117

    :cond_13c
    invoke-virtual/range {v16 .. v16}, Li4/k$a;->a()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Li4/k;->a(J)V

    goto/16 :goto_19

    :goto_145
    iput-boolean v14, v0, Li4/c;->c:Z

    iget-wide v1, v1, Lc4/c0;->e:J

    iput-wide v1, v0, Li4/c;->d:J

    return v7
.end method

.method public final e(J)Z
    .registers 16

    iget-object v0, p0, Li4/c;->a:Li4/k;

    iget-object v1, v0, Li4/k;->c:Li4/k$a;

    monitor-enter v1

    :try_start_5
    iget v2, v1, Li4/k$a;->g:I

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x1

    if-eqz v2, :cond_67

    iget-object v2, v1, Li4/k$a;->e:[J

    iget v7, v1, Li4/k$a;->i:I

    aget-wide v8, v2, v7

    cmp-long v10, p1, v8

    if-gez v10, :cond_18

    goto :goto_67

    :cond_18
    iget v8, v1, Li4/k$a;->j:I

    if-nez v8, :cond_21

    iget v8, v1, Li4/k$a;->a:I

    goto :goto_21

    :catchall_1f
    move-exception p1

    goto :goto_72

    :cond_21
    :goto_21
    sub-int/2addr v8, v6

    aget-wide v8, v2, v8
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_1f

    cmp-long v2, p1, v8

    if-lez v2, :cond_2b

    monitor-exit v1

    :goto_29
    move-wide p1, v4

    goto :goto_69

    :cond_2b
    const/4 v2, -0x1

    const/4 v8, -0x1

    const/4 v9, 0x0

    :goto_2e
    :try_start_2e
    iget v10, v1, Li4/k$a;->j:I

    if-eq v7, v10, :cond_4b

    iget-object v10, v1, Li4/k$a;->e:[J

    aget-wide v11, v10, v7

    cmp-long v10, v11, p1

    if-lez v10, :cond_3b

    goto :goto_4b

    :cond_3b
    iget-object v10, v1, Li4/k$a;->d:[I

    aget v10, v10, v7

    and-int/2addr v10, v6

    if-eqz v10, :cond_43

    move v8, v9

    :cond_43
    add-int/lit8 v7, v7, 0x1

    iget v10, v1, Li4/k$a;->a:I

    rem-int/2addr v7, v10
    :try_end_48
    .catchall {:try_start_2e .. :try_end_48} :catchall_1f

    add-int/lit8 v9, v9, 0x1

    goto :goto_2e

    :cond_4b
    :goto_4b
    if-ne v8, v2, :cond_4f

    monitor-exit v1

    goto :goto_29

    :cond_4f
    :try_start_4f
    iget p1, v1, Li4/k$a;->g:I

    sub-int/2addr p1, v8

    iput p1, v1, Li4/k$a;->g:I

    iget p1, v1, Li4/k$a;->i:I

    add-int/2addr p1, v8

    iget p2, v1, Li4/k$a;->a:I

    rem-int/2addr p1, p2

    iput p1, v1, Li4/k$a;->i:I

    iget p2, v1, Li4/k$a;->h:I

    add-int/2addr p2, v8

    iput p2, v1, Li4/k$a;->h:I

    iget-object p2, v1, Li4/k$a;->b:[J

    aget-wide p1, p2, p1
    :try_end_65
    .catchall {:try_start_4f .. :try_end_65} :catchall_1f

    monitor-exit v1

    goto :goto_69

    :cond_67
    :goto_67
    monitor-exit v1

    goto :goto_29

    :goto_69
    cmp-long v1, p1, v4

    if-nez v1, :cond_6e

    return v3

    :cond_6e
    invoke-virtual {v0, p1, p2}, Li4/k;->a(J)V

    return v6

    :goto_72
    :try_start_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_1f

    throw p1
.end method

.method public g(JIII[B)V
    .registers 12

    iget-wide v0, p0, Li4/c;->f:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Li4/c;->f:J

    iget-object v0, p0, Li4/c;->a:Li4/k;

    iget-wide v1, v0, Li4/k;->h:J

    int-to-long v3, p4

    sub-long/2addr v1, v3

    int-to-long v3, p5

    sub-long/2addr v1, v3

    iget-object p5, v0, Li4/k;->c:Li4/k$a;

    monitor-enter p5

    :try_start_13
    iget-object v0, p5, Li4/k$a;->e:[J

    iget v3, p5, Li4/k$a;->j:I

    aput-wide p1, v0, v3

    iget-object p1, p5, Li4/k$a;->b:[J

    aput-wide v1, p1, v3

    iget-object p2, p5, Li4/k$a;->c:[I

    aput p4, p2, v3

    iget-object p2, p5, Li4/k$a;->d:[I

    aput p3, p2, v3

    iget-object p2, p5, Li4/k$a;->f:[[B

    aput-object p6, p2, v3

    iget p2, p5, Li4/k$a;->g:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p5, Li4/k$a;->g:I

    iget p3, p5, Li4/k$a;->a:I

    const/4 p4, 0x0

    if-ne p2, p3, :cond_94

    add-int/lit16 p2, p3, 0x3e8

    new-array p6, p2, [J

    new-array v0, p2, [J

    new-array v1, p2, [I

    new-array v2, p2, [I

    new-array v3, p2, [[B

    iget v4, p5, Li4/k$a;->i:I

    sub-int/2addr p3, v4

    invoke-static {p1, v4, p6, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p5, Li4/k$a;->e:[J

    iget v4, p5, Li4/k$a;->i:I

    invoke-static {p1, v4, v0, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p5, Li4/k$a;->d:[I

    iget v4, p5, Li4/k$a;->i:I

    invoke-static {p1, v4, v1, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p5, Li4/k$a;->c:[I

    iget v4, p5, Li4/k$a;->i:I

    invoke-static {p1, v4, v2, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p5, Li4/k$a;->f:[[B

    iget v4, p5, Li4/k$a;->i:I

    invoke-static {p1, v4, v3, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p5, Li4/k$a;->i:I

    iget-object v4, p5, Li4/k$a;->b:[J

    invoke-static {v4, p4, p6, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p5, Li4/k$a;->e:[J

    invoke-static {v4, p4, v0, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p5, Li4/k$a;->d:[I

    invoke-static {v4, p4, v1, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p5, Li4/k$a;->c:[I

    invoke-static {v4, p4, v2, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p5, Li4/k$a;->f:[[B

    invoke-static {v4, p4, v3, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p6, p5, Li4/k$a;->b:[J

    iput-object v0, p5, Li4/k$a;->e:[J

    iput-object v1, p5, Li4/k$a;->d:[I

    iput-object v2, p5, Li4/k$a;->c:[I

    iput-object v3, p5, Li4/k$a;->f:[[B

    iput p4, p5, Li4/k$a;->i:I

    iget p1, p5, Li4/k$a;->a:I

    iput p1, p5, Li4/k$a;->j:I

    iput p1, p5, Li4/k$a;->g:I

    iput p2, p5, Li4/k$a;->a:I

    goto :goto_9c

    :catchall_92
    move-exception p1

    goto :goto_9e

    :cond_94
    add-int/lit8 v3, v3, 0x1

    iput v3, p5, Li4/k$a;->j:I

    if-ne v3, p3, :cond_9c

    iput p4, p5, Li4/k$a;->j:I
    :try_end_9c
    .catchall {:try_start_13 .. :try_end_9c} :catchall_92

    :cond_9c
    :goto_9c
    monitor-exit p5

    return-void

    :goto_9e
    :try_start_9e
    monitor-exit p5
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_92

    throw p1
.end method

.method public final h(Lcom/google/android/exoplayer/MediaFormat;)V
    .registers 2

    iput-object p1, p0, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    return-void
.end method

.method public final i(ILb5/m;)V
    .registers 9

    :goto_0
    iget-object v0, p0, Li4/c;->a:Li4/k;

    if-lez p1, :cond_21

    invoke-virtual {v0, p1}, Li4/k;->c(I)I

    move-result v1

    iget-object v2, v0, Li4/k;->i:La5/a;

    iget-object v3, v2, La5/a;->a:[B

    iget v4, v0, Li4/k;->j:I

    iget v2, v2, La5/a;->b:I

    add-int/2addr v2, v4

    invoke-virtual {p2, v2, v3, v1}, Lb5/m;->c(I[BI)V

    iget v2, v0, Li4/k;->j:I

    add-int/2addr v2, v1

    iput v2, v0, Li4/k;->j:I

    iget-wide v2, v0, Li4/k;->h:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, v0, Li4/k;->h:J

    sub-int/2addr p1, v1

    goto :goto_0

    :cond_21
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final j(Li4/b;IZ)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Li4/c;->a:Li4/k;

    invoke-virtual {v0, p2}, Li4/k;->c(I)I

    move-result p2

    iget-object v1, v0, Li4/k;->i:La5/a;

    iget-object v2, v1, La5/a;->a:[B

    iget v3, v0, Li4/k;->j:I

    iget v1, v1, La5/a;->b:I

    add-int/2addr v1, v3

    invoke-virtual {p1, v2, v1, p2}, Li4/b;->c([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_1f

    if-eqz p3, :cond_19

    return p2

    :cond_19
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1f
    iget p2, v0, Li4/k;->j:I

    add-int/2addr p2, p1

    iput p2, v0, Li4/k;->j:I

    iget-wide p2, v0, Li4/k;->h:J

    int-to-long v1, p1

    add-long/2addr p2, v1

    iput-wide p2, v0, Li4/k;->h:J

    return p1
.end method
