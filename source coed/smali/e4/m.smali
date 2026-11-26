###### Class e4.m (e4.m)
.class public final Le4/m;
.super Le4/b;

# interfaces
.implements Le4/d$a;


# instance fields
.field public final m:Le4/d;

.field public final n:J

.field public final o:I

.field public final p:I

.field public q:Lcom/google/android/exoplayer/MediaFormat;

.field public r:Lh4/a;

.field public volatile s:I

.field public volatile t:Z


# direct methods
.method public constructor <init>(La5/l;La5/g;ILe4/o;JJIJLe4/d;Lcom/google/android/exoplayer/MediaFormat;IILh4/a;ZI)V
    .registers 35

    move-wide/from16 v12, p10

    move/from16 v14, p14

    move/from16 v15, p15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move/from16 v9, p9

    move/from16 v10, p17

    move/from16 v11, p18

    invoke-direct/range {v0 .. v11}, Le4/b;-><init>(La5/e;La5/g;ILe4/o;JJIZI)V

    move-object/from16 v1, p12

    iput-object v1, v0, Le4/m;->m:Le4/d;

    iput-wide v12, v0, Le4/m;->n:J

    iput v14, v0, Le4/m;->o:I

    iput v15, v0, Le4/m;->p:I

    move-object/from16 v1, p13

    invoke-static {v1, v12, v13, v14, v15}, Le4/m;->m(Lcom/google/android/exoplayer/MediaFormat;JII)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v1

    iput-object v1, v0, Le4/m;->q:Lcom/google/android/exoplayer/MediaFormat;

    move-object/from16 v1, p16

    iput-object v1, v0, Le4/m;->r:Lh4/a;

    return-void
.end method

.method public static m(Lcom/google/android/exoplayer/MediaFormat;JII)Lcom/google/android/exoplayer/MediaFormat;
    .registers 39

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    const-wide/16 v3, 0x0

    cmp-long v5, p1, v3

    if-eqz v5, :cond_6f

    iget-wide v3, v0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v7, v3, v5

    if-eqz v7, :cond_6f

    add-long v22, v3, p1

    new-instance v8, Lcom/google/android/exoplayer/MediaFormat;

    iget-object v9, v0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    iget-object v10, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v11, v0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget v12, v0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    iget-wide v13, v0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iget v15, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iget v5, v0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iget v6, v0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iget v7, v0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    move/from16 v16, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    move-object/from16 v21, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move-object/from16 v24, v3

    iget-boolean v3, v0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move/from16 v25, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 v26, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 v27, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v28, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v29, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move/from16 v30, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move-object/from16 v31, v3

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v0, v0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move-object/from16 v33, v0

    move/from16 v32, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v7

    invoke-direct/range {v8 .. v33}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object v0, v8

    :cond_6f
    const/4 v3, -0x1

    if-ne v1, v3, :cond_76

    if-eq v2, v3, :cond_75

    goto :goto_76

    :cond_75
    return-object v0

    :cond_76
    :goto_76
    invoke-virtual {v0, v1, v2}, Lcom/google/android/exoplayer/MediaFormat;->e(II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Le4/c;->d:La5/g;

    iget v1, p0, Le4/m;->s:I

    invoke-static {v0, v1}, Lb5/r;->j(La5/g;I)La5/g;

    move-result-object v0

    :try_start_8
    new-instance v1, Li4/b;

    iget-object v2, p0, Le4/c;->f:La5/e;

    iget-wide v3, v0, La5/g;->b:J

    invoke-interface {v2, v0}, La5/e;->a(La5/g;)J

    move-result-wide v5

    invoke-direct/range {v1 .. v6}, Li4/b;-><init>(La5/e;JJ)V

    iget v0, p0, Le4/m;->s:I

    const/4 v2, 0x1

    if-nez v0, :cond_30

    iget-object v0, p0, Le4/m;->m:Le4/d;

    iget-object v3, v0, Le4/d;->a:Li4/e;

    iput-object p0, v0, Le4/d;->c:Le4/c;

    iget-boolean v4, v0, Le4/d;->b:Z

    if-nez v4, :cond_2a

    invoke-interface {v3, v0}, Li4/e;->f(Li4/f;)V

    iput-boolean v2, v0, Le4/d;->b:Z

    goto :goto_30

    :cond_2a
    invoke-interface {v3}, Li4/e;->b()V
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_2e

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_66

    :cond_30
    :goto_30
    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_32
    if-nez v3, :cond_56

    :try_start_34
    iget-boolean v3, p0, Le4/m;->t:Z

    if-nez v3, :cond_56

    iget-object v3, p0, Le4/m;->m:Le4/d;

    iget-object v3, v3, Le4/d;->a:Li4/e;

    const/4 v4, 0x0

    invoke-interface {v3, v1, v4}, Li4/e;->g(Li4/b;Li4/j;)I

    move-result v3

    if-eq v3, v2, :cond_45

    const/4 v4, 0x1

    goto :goto_46

    :cond_45
    const/4 v4, 0x0

    :goto_46
    invoke-static {v4}, La1/h;->f(Z)V
    :try_end_49
    .catchall {:try_start_34 .. :try_end_49} :catchall_4a

    goto :goto_32

    :catchall_4a
    move-exception v0

    :try_start_4b
    iget-wide v1, v1, Li4/b;->c:J

    iget-object v3, p0, Le4/c;->d:La5/g;

    iget-wide v3, v3, La5/g;->b:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, p0, Le4/m;->s:I

    throw v0

    :cond_56
    iget-wide v0, v1, Li4/b;->c:J

    iget-object v2, p0, Le4/c;->d:La5/g;

    iget-wide v2, v2, La5/g;->b:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Le4/m;->s:I
    :try_end_60
    .catchall {:try_start_4b .. :try_end_60} :catchall_2e

    iget-object v0, p0, Le4/c;->f:La5/e;

    invoke-static {v0}, Lb5/r;->d(La5/e;)V

    return-void

    :goto_66
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le4/m;->t:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Le4/m;->t:Z

    return v0
.end method

.method public final d(Li4/l;)V
    .registers 2

    return-void
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Le4/m;->s:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final f(Lh4/a;)V
    .registers 2

    iput-object p1, p0, Le4/m;->r:Lh4/a;

    return-void
.end method

.method public final g(JIII[B)V
    .registers 14

    iget-object v0, p0, Le4/b;->k:Li4/c;

    iget-wide v1, p0, Le4/m;->n:J

    add-long/2addr v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Li4/c;->g(JIII[B)V

    return-void
.end method

.method public final h(Lcom/google/android/exoplayer/MediaFormat;)V
    .registers 6

    iget v0, p0, Le4/m;->o:I

    iget v1, p0, Le4/m;->p:I

    iget-wide v2, p0, Le4/m;->n:J

    invoke-static {p1, v2, v3, v0, v1}, Le4/m;->m(Lcom/google/android/exoplayer/MediaFormat;JII)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    iput-object p1, p0, Le4/m;->q:Lcom/google/android/exoplayer/MediaFormat;

    return-void
.end method

.method public final i(ILb5/m;)V
    .registers 4

    iget-object v0, p0, Le4/b;->k:Li4/c;

    invoke-virtual {v0, p1, p2}, Li4/c;->i(ILb5/m;)V

    return-void
.end method

.method public final j(Li4/b;IZ)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Le4/b;->k:Li4/c;

    invoke-virtual {v0, p1, p2, p3}, Li4/c;->j(Li4/b;IZ)I

    move-result p1

    return p1
.end method

.method public final k()Lh4/a;
    .registers 2

    iget-object v0, p0, Le4/m;->r:Lh4/a;

    return-object v0
.end method

.method public final l()Lcom/google/android/exoplayer/MediaFormat;
    .registers 2

    iget-object v0, p0, Le4/m;->q:Lcom/google/android/exoplayer/MediaFormat;

    return-object v0
.end method
