###### Class c4.m (c4.m)
.class public final Lc4/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lb5/o;

.field public final c:Lc4/k;

.field public final d:Lc4/f0;

.field public final e:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final f:Ljava/util/ArrayList;

.field public final g:[[Lcom/google/android/exoplayer/MediaFormat;

.field public final h:[I

.field public final i:J

.field public final j:J

.field public k:[Lc4/h0;

.field public l:Lc4/h0;

.field public m:Lc4/n;

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:I

.field public r:I

.field public s:I

.field public t:J

.field public u:J

.field public volatile v:J

.field public volatile w:J

.field public volatile x:J


# direct methods
.method public constructor <init>(Lc4/k;Z[III)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lc4/m;->r:I

    iput v0, p0, Lc4/m;->s:I

    iput-object p1, p0, Lc4/m;->c:Lc4/k;

    iput-boolean p2, p0, Lc4/m;->o:Z

    int-to-long p1, p4

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    iput-wide p1, p0, Lc4/m;->i:J

    int-to-long p1, p5

    mul-long p1, p1, v0

    iput-wide p1, p0, Lc4/m;->j:J

    array-length p1, p3

    invoke-static {p3, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Lc4/m;->h:[I

    const/4 p1, 0x1

    iput p1, p0, Lc4/m;->q:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lc4/m;->v:J

    iput-wide p1, p0, Lc4/m;->x:J

    new-instance p1, Lc4/f0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/m;->d:Lc4/f0;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p1, p0, Lc4/m;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance p1, Ljava/util/ArrayList;

    array-length p2, p3

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lc4/m;->f:Ljava/util/ArrayList;

    array-length p1, p3

    new-array p1, p1, [[Lcom/google/android/exoplayer/MediaFormat;

    iput-object p1, p0, Lc4/m;->g:[[Lcom/google/android/exoplayer/MediaFormat;

    new-instance p1, Lb5/o;

    invoke-direct {p1}, Lb5/o;-><init>()V

    iput-object p1, p0, Lc4/m;->b:Lb5/o;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lc4/m;->a:Landroid/os/Handler;

    return-void
.end method

.method public static d(Lc4/h0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget v0, p0, Lc4/h0;->a:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_13

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, La1/h;->f(Z)V

    const/4 v0, 0x2

    iput v0, p0, Lc4/h0;->a:I

    invoke-virtual {p0}, Lc4/h0;->o()V

    :cond_13
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v0, Lc4/m;->v:J

    const-wide/16 v6, -0x1

    cmp-long v1, v4, v6

    if-eqz v1, :cond_11

    iget-wide v4, v0, Lc4/m;->v:J

    goto :goto_16

    :cond_11
    const-wide v4, 0x7fffffffffffffffL

    :goto_16
    invoke-virtual {v0}, Lc4/m;->q()V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    :goto_1d
    iget-object v12, v0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v9, v12, :cond_81

    iget-object v12, v0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lc4/h0;

    iget-wide v13, v0, Lc4/m;->w:J

    move-wide v15, v2

    iget-wide v1, v0, Lc4/m;->u:J

    invoke-virtual {v12, v13, v14, v1, v2}, Lc4/h0;->b(JJ)V

    if-eqz v10, :cond_3f

    invoke-virtual {v12}, Lc4/h0;->h()Z

    move-result v1

    if-eqz v1, :cond_3f

    const/4 v10, 0x1

    goto :goto_40

    :cond_3f
    const/4 v10, 0x0

    :goto_40
    invoke-virtual {v0, v12}, Lc4/m;->g(Lc4/h0;)Z

    move-result v1

    if-nez v1, :cond_49

    invoke-virtual {v12}, Lc4/h0;->j()V

    :cond_49
    if-eqz v11, :cond_4f

    if-eqz v1, :cond_4f

    const/4 v11, 0x1

    goto :goto_50

    :cond_4f
    const/4 v11, 0x0

    :goto_50
    cmp-long v1, v4, v6

    if-nez v1, :cond_55

    goto :goto_7d

    :cond_55
    invoke-virtual {v12}, Lc4/h0;->d()J

    move-result-wide v1

    invoke-virtual {v12}, Lc4/h0;->c()J

    move-result-wide v12

    cmp-long v14, v12, v6

    if-nez v14, :cond_63

    move-wide v4, v6

    goto :goto_7d

    :cond_63
    const-wide/16 v17, -0x3

    cmp-long v14, v12, v17

    if-eqz v14, :cond_7d

    cmp-long v14, v1, v6

    if-eqz v14, :cond_78

    const-wide/16 v17, -0x2

    cmp-long v14, v1, v17

    if-eqz v14, :cond_78

    cmp-long v14, v12, v1

    if-ltz v14, :cond_78

    goto :goto_7d

    :cond_78
    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    move-wide v4, v1

    :cond_7d
    :goto_7d
    add-int/lit8 v9, v9, 0x1

    move-wide v2, v15

    goto :goto_1d

    :cond_81
    move-wide v15, v2

    iput-wide v4, v0, Lc4/m;->x:J

    const/4 v1, 0x4

    const/4 v2, 0x3

    if-eqz v10, :cond_9e

    iget-wide v3, v0, Lc4/m;->v:J

    cmp-long v5, v3, v6

    if-eqz v5, :cond_96

    iget-wide v3, v0, Lc4/m;->v:J

    iget-wide v5, v0, Lc4/m;->w:J

    cmp-long v7, v3, v5

    if-gtz v7, :cond_9e

    :cond_96
    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Lc4/m;->n(I)V

    invoke-virtual {v0}, Lc4/m;->p()V

    goto :goto_bd

    :cond_9e
    iget v3, v0, Lc4/m;->q:I

    if-ne v3, v2, :cond_af

    if-eqz v11, :cond_af

    invoke-virtual {v0, v1}, Lc4/m;->n(I)V

    iget-boolean v3, v0, Lc4/m;->o:Z

    if-eqz v3, :cond_bd

    invoke-virtual {v0}, Lc4/m;->o()V

    goto :goto_bd

    :cond_af
    if-ne v3, v1, :cond_bd

    if-nez v11, :cond_bd

    iget-boolean v3, v0, Lc4/m;->o:Z

    iput-boolean v3, v0, Lc4/m;->p:Z

    invoke-virtual {v0, v2}, Lc4/m;->n(I)V

    invoke-virtual {v0}, Lc4/m;->p()V

    :cond_bd
    :goto_bd
    iget-object v3, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    iget-boolean v3, v0, Lc4/m;->o:Z

    if-eqz v3, :cond_cb

    iget v3, v0, Lc4/m;->q:I

    if-eq v3, v1, :cond_cf

    :cond_cb
    iget v1, v0, Lc4/m;->q:I

    if-ne v1, v2, :cond_d7

    :cond_cf
    const/4 v1, 0x7

    const-wide/16 v4, 0xa

    move-wide v2, v15

    invoke-virtual/range {v0 .. v5}, Lc4/m;->i(IJJ)V

    return-void

    :cond_d7
    move-wide v2, v15

    iget-object v1, v0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e6

    const/4 v1, 0x7

    const-wide/16 v4, 0x3e8

    invoke-virtual/range {v0 .. v5}, Lc4/m;->i(IJJ)V

    :cond_e6
    return-void
.end method

.method public final b(Lc4/h0;IZ)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-wide v0, p0, Lc4/m;->w:J

    iget v2, p1, Lc4/h0;->a:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_a

    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    const/4 v2, 0x0

    :goto_b
    invoke-static {v2}, La1/h;->f(Z)V

    const/4 v2, 0x2

    iput v2, p1, Lc4/h0;->a:I

    invoke-virtual {p1, p2, v0, v1, p3}, Lc4/h0;->l(IJZ)V

    iget-object p2, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lc4/h0;->f()Lc4/n;

    move-result-object p2

    if-eqz p2, :cond_2b

    iget-object p3, p0, Lc4/m;->m:Lc4/n;

    if-nez p3, :cond_24

    const/4 v3, 0x1

    :cond_24
    invoke-static {v3}, La1/h;->f(Z)V

    iput-object p2, p0, Lc4/m;->m:Lc4/n;

    iput-object p1, p0, Lc4/m;->l:Lc4/h0;

    :cond_2b
    return-void
.end method

.method public final c(Lc4/h0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-static {p1}, Lc4/m;->d(Lc4/h0;)V

    iget v0, p1, Lc4/h0;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    const/4 v2, 0x1

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, La1/h;->f(Z)V

    iput v2, p1, Lc4/h0;->a:I

    invoke-virtual {p1}, Lc4/h0;->k()V

    iget-object v0, p0, Lc4/m;->l:Lc4/h0;

    if-ne p1, v0, :cond_1f

    const/4 p1, 0x0

    iput-object p1, p0, Lc4/m;->m:Lc4/n;

    iput-object p1, p0, Lc4/m;->l:Lc4/h0;

    :cond_1f
    return-void
.end method

.method public final e()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_8
    iget-object v6, p0, Lc4/m;->k:[Lc4/h0;

    array-length v7, v6

    if-ge v4, v7, :cond_2e

    aget-object v6, v6, v4

    iget v7, v6, Lc4/h0;->a:I

    if-nez v7, :cond_2b

    iget-wide v7, p0, Lc4/m;->w:J

    iget v9, v6, Lc4/h0;->a:I

    if-nez v9, :cond_1b

    const/4 v9, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v9, 0x0

    :goto_1c
    invoke-static {v9}, La1/h;->f(Z)V

    invoke-virtual {v6, v7, v8}, Lc4/h0;->a(J)Z

    move-result v7

    iput v7, v6, Lc4/h0;->a:I

    if-nez v7, :cond_2b

    invoke-virtual {v6}, Lc4/h0;->j()V

    const/4 v5, 0x0

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_2e
    if-nez v5, :cond_39

    const/4 v1, 0x2

    const-wide/16 v4, 0xa

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lc4/m;->i(IJJ)V

    move-object v2, v0

    return-void

    :cond_39
    move-object v2, p0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    :goto_3f
    iget-object v8, v2, Lc4/m;->k:[Lc4/h0;

    array-length v9, v8

    const-wide/16 v10, -0x1

    if-ge v5, v9, :cond_9e

    aget-object v8, v8, v5

    invoke-virtual {v8}, Lc4/h0;->g()I

    move-result v9

    new-array v12, v9, [Lcom/google/android/exoplayer/MediaFormat;

    const/4 v13, 0x0

    :goto_4f
    if-ge v13, v9, :cond_5a

    invoke-virtual {v8, v13}, Lc4/h0;->e(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v14

    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_4f

    :cond_5a
    iget-object v13, v2, Lc4/m;->g:[[Lcom/google/android/exoplayer/MediaFormat;

    aput-object v12, v13, v5

    if-lez v9, :cond_9b

    cmp-long v12, v3, v10

    if-nez v12, :cond_65

    goto :goto_7a

    :cond_65
    invoke-virtual {v8}, Lc4/h0;->d()J

    move-result-wide v12

    cmp-long v14, v12, v10

    if-nez v14, :cond_6f

    move-wide v3, v10

    goto :goto_7a

    :cond_6f
    const-wide/16 v10, -0x2

    cmp-long v14, v12, v10

    if-nez v14, :cond_76

    goto :goto_7a

    :cond_76
    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :goto_7a
    iget-object v10, v2, Lc4/m;->h:[I

    aget v10, v10, v5

    if-ltz v10, :cond_9b

    if-ge v10, v9, :cond_9b

    invoke-virtual {p0, v8, v10, v1}, Lc4/m;->b(Lc4/h0;IZ)V

    if-eqz v6, :cond_8f

    invoke-virtual {v8}, Lc4/h0;->h()Z

    move-result v6

    if-eqz v6, :cond_8f

    const/4 v6, 0x1

    goto :goto_90

    :cond_8f
    const/4 v6, 0x0

    :goto_90
    if-eqz v7, :cond_9a

    invoke-virtual {p0, v8}, Lc4/m;->g(Lc4/h0;)Z

    move-result v7

    if-eqz v7, :cond_9a

    const/4 v7, 0x1

    goto :goto_9b

    :cond_9a
    const/4 v7, 0x0

    :cond_9b
    :goto_9b
    add-int/lit8 v5, v5, 0x1

    goto :goto_3f

    :cond_9e
    iput-wide v3, v2, Lc4/m;->v:J

    const/4 v5, 0x4

    if-eqz v6, :cond_b1

    cmp-long v6, v3, v10

    if-eqz v6, :cond_ad

    iget-wide v8, v2, Lc4/m;->w:J

    cmp-long v6, v3, v8

    if-gtz v6, :cond_b1

    :cond_ad
    const/4 v3, 0x5

    iput v3, v2, Lc4/m;->q:I

    goto :goto_b8

    :cond_b1
    if-eqz v7, :cond_b5

    const/4 v3, 0x4

    goto :goto_b6

    :cond_b5
    const/4 v3, 0x3

    :goto_b6
    iput v3, v2, Lc4/m;->q:I

    :goto_b8
    iget-object v3, v2, Lc4/m;->c:Lc4/k;

    iget v4, v2, Lc4/m;->q:I

    iget-object v6, v2, Lc4/m;->g:[[Lcom/google/android/exoplayer/MediaFormat;

    invoke-virtual {v3, v0, v4, v1, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    iget-boolean v0, v2, Lc4/m;->o:Z

    if-eqz v0, :cond_d0

    iget v0, v2, Lc4/m;->q:I

    if-ne v0, v5, :cond_d0

    invoke-virtual {p0}, Lc4/m;->o()V

    :cond_d0
    iget-object v0, v2, Lc4/m;->a:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public final f()V
    .registers 2

    invoke-virtual {p0}, Lc4/m;->h()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lc4/m;->n(I)V

    monitor-enter p0

    :try_start_8
    iput-boolean v0, p0, Lc4/m;->n:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_f
    move-exception v0

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public final g(Lc4/h0;)Z
    .registers 12

    invoke-virtual {p1}, Lc4/h0;->h()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4f

    :cond_7
    invoke-virtual {p1}, Lc4/h0;->i()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_4d

    :cond_e
    iget v0, p0, Lc4/m;->q:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_14

    goto :goto_4f

    :cond_14
    invoke-virtual {p1}, Lc4/h0;->d()J

    move-result-wide v0

    invoke-virtual {p1}, Lc4/h0;->c()J

    move-result-wide v2

    iget-boolean p1, p0, Lc4/m;->p:Z

    if-eqz p1, :cond_23

    iget-wide v4, p0, Lc4/m;->j:J

    goto :goto_25

    :cond_23
    iget-wide v4, p0, Lc4/m;->i:J

    :goto_25
    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-lez p1, :cond_4f

    const-wide/16 v6, -0x1

    cmp-long p1, v2, v6

    if-eqz p1, :cond_4f

    const-wide/16 v8, -0x3

    cmp-long p1, v2, v8

    if-eqz p1, :cond_4f

    iget-wide v8, p0, Lc4/m;->w:J

    add-long/2addr v8, v4

    cmp-long p1, v2, v8

    if-gez p1, :cond_4f

    cmp-long p1, v0, v6

    if-eqz p1, :cond_4d

    const-wide/16 v4, -0x2

    cmp-long p1, v0, v4

    if-eqz p1, :cond_4d

    cmp-long p1, v2, v0

    if-ltz p1, :cond_4d

    goto :goto_4f

    :cond_4d
    :goto_4d
    const/4 p1, 0x0

    return p1

    :cond_4f
    :goto_4f
    const/4 p1, 0x1

    return p1
.end method

.method public final h()V
    .registers 11

    const-string v0, "ExoPlayerImplInternal"

    const/4 v1, 0x7

    iget-object v2, p0, Lc4/m;->a:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lc4/m;->p:Z

    iget-object v3, p0, Lc4/m;->d:Lc4/f0;

    iget-boolean v4, v3, Lc4/f0;->a:Z

    if-eqz v4, :cond_24

    iget-wide v4, v3, Lc4/f0;->c:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    sub-long/2addr v6, v4

    iput-wide v6, v3, Lc4/f0;->b:J

    iput-boolean v2, v3, Lc4/f0;->a:Z

    :cond_24
    iget-object v3, p0, Lc4/m;->k:[Lc4/h0;

    if-nez v3, :cond_29

    return-void

    :cond_29
    const/4 v3, 0x0

    :goto_2a
    iget-object v4, p0, Lc4/m;->k:[Lc4/h0;

    array-length v5, v4

    if-ge v3, v5, :cond_64

    aget-object v4, v4, v3

    const-string v5, "Stop failed."

    :try_start_33
    invoke-virtual {p0, v4}, Lc4/m;->c(Lc4/h0;)V
    :try_end_36
    .catch Lc4/h; {:try_start_33 .. :try_end_36} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_36} :catch_37

    goto :goto_40

    :catch_37
    move-exception v6

    invoke-static {v0, v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_40

    :catch_3c
    move-exception v6

    invoke-static {v0, v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_40
    const-string v5, "Release failed."

    :try_start_42
    iget v6, v4, Lc4/h0;->a:I

    const/4 v7, -0x1

    if-eq v6, v1, :cond_4e

    const/4 v8, 0x3

    if-eq v6, v8, :cond_4e

    if-eq v6, v7, :cond_4e

    const/4 v6, 0x1

    goto :goto_4f

    :cond_4e
    const/4 v6, 0x0

    :goto_4f
    invoke-static {v6}, La1/h;->f(Z)V

    iput v7, v4, Lc4/h0;->a:I

    invoke-virtual {v4}, Lc4/h0;->m()V
    :try_end_57
    .catch Lc4/h; {:try_start_42 .. :try_end_57} :catch_5d
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_57} :catch_58

    goto :goto_61

    :catch_58
    move-exception v4

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_61

    :catch_5d
    move-exception v4

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_61
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    :cond_64
    const/4 v0, 0x0

    iput-object v0, p0, Lc4/m;->k:[Lc4/h0;

    iput-object v0, p0, Lc4/m;->m:Lc4/n;

    iput-object v0, p0, Lc4/m;->l:Lc4/h0;

    iget-object v0, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 12

    iget-object v0, p0, Lc4/m;->c:Lc4/k;

    const-string v1, "ExoPlayerImplInternal"

    const/4 v2, 0x4

    const/4 v3, 0x1

    :try_start_6
    iget v4, p1, Landroid/os/Message;->what:I

    const/4 v5, 0x0

    packed-switch v4, :pswitch_data_96

    return v5

    :pswitch_d
    iget v4, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v4, p1}, Lc4/m;->k(ILjava/lang/Object;)V

    return v3

    :catch_15
    move-exception p1

    goto :goto_6a

    :catch_17
    move-exception p1

    goto :goto_82

    :pswitch_19
    iget v4, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v4, p1}, Lc4/m;->m(II)V

    return v3

    :pswitch_21
    invoke-virtual {p0}, Lc4/m;->a()V

    return v3

    :pswitch_25
    iget v4, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    sget v5, Lb5/r;->a:I

    int-to-long v4, v4

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    int-to-long v6, p1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v4, v6

    invoke-virtual {p0, v4, v5}, Lc4/m;->j(J)V

    return v3

    :pswitch_3b
    invoke-virtual {p0}, Lc4/m;->f()V

    return v3

    :pswitch_3f
    invoke-virtual {p0}, Lc4/m;->h()V

    invoke-virtual {p0, v3}, Lc4/m;->n(I)V

    return v3

    :pswitch_46
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_4b

    const/4 v5, 0x1

    :cond_4b
    invoke-virtual {p0, v5}, Lc4/m;->l(Z)V

    return v3

    :pswitch_4f
    invoke-virtual {p0}, Lc4/m;->e()V

    return v3

    :pswitch_53
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Lc4/h0;

    invoke-virtual {p0}, Lc4/m;->h()V

    iput-object p1, p0, Lc4/m;->k:[Lc4/h0;

    iget-object p1, p0, Lc4/m;->g:[[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v4, 0x0

    invoke-static {p1, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lc4/m;->n(I)V

    invoke-virtual {p0}, Lc4/m;->e()V
    :try_end_69
    .catch Lc4/h; {:try_start_6 .. :try_end_69} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_69} :catch_15

    return v3

    :goto_6a
    const-string v4, "Internal runtime error."

    invoke-static {v1, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Lc4/h;

    invoke-direct {v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    invoke-virtual {p0}, Lc4/m;->h()V

    invoke-virtual {p0, v3}, Lc4/m;->n(I)V

    return v3

    :goto_82
    const-string v4, "Internal track renderer error."

    invoke-static {v1, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {v0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    invoke-virtual {p0}, Lc4/m;->h()V

    invoke-virtual {p0, v3}, Lc4/m;->n(I)V

    return v3

    nop

    :pswitch_data_96
    .packed-switch 0x1
        :pswitch_53
        :pswitch_4f
        :pswitch_46
        :pswitch_3f
        :pswitch_3b
        :pswitch_25
        :pswitch_21
        :pswitch_19
        :pswitch_d
    .end packed-switch
.end method

.method public final i(IJJ)V
    .registers 8

    add-long/2addr p2, p4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p4

    sub-long/2addr p2, p4

    const-wide/16 p4, 0x0

    iget-object v0, p0, Lc4/m;->a:Landroid/os/Handler;

    cmp-long v1, p2, p4

    if-gtz v1, :cond_12

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    :cond_12
    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public final j(J)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    :try_start_0
    iget-wide v0, p0, Lc4/m;->w:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5f

    cmp-long v4, p1, v0

    if-nez v4, :cond_f

    :cond_9
    :goto_9
    iget-object p1, p0, Lc4/m;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void

    :cond_f
    const/4 v0, 0x0

    :try_start_10
    iput-boolean v0, p0, Lc4/m;->p:Z

    mul-long p1, p1, v2

    iput-wide p1, p0, Lc4/m;->w:J

    iget-object p1, p0, Lc4/m;->d:Lc4/f0;

    iget-boolean p2, p1, Lc4/f0;->a:Z

    if-eqz p2, :cond_2c

    iget-wide v4, p1, Lc4/f0;->c:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6
    :try_end_22
    .catchall {:try_start_10 .. :try_end_22} :catchall_5f

    invoke-static {v6, v7}, Ljava/lang/Long;->signum(J)I

    mul-long v6, v6, v2

    sub-long/2addr v6, v4

    :try_start_28
    iput-wide v6, p1, Lc4/f0;->b:J

    iput-boolean v0, p1, Lc4/f0;->a:Z

    :cond_2c
    iget-object p1, p0, Lc4/m;->d:Lc4/f0;

    iget-wide v4, p0, Lc4/m;->w:J

    iput-wide v4, p1, Lc4/f0;->b:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    mul-long v6, v6, v2

    sub-long/2addr v6, v4

    iput-wide v6, p1, Lc4/f0;->c:J

    iget p1, p0, Lc4/m;->q:I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_9

    const/4 p2, 0x2

    if-ne p1, p2, :cond_44

    goto :goto_9

    :cond_44
    :goto_44
    iget-object p1, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_61

    iget-object p1, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc4/h0;

    invoke-static {p1}, Lc4/m;->d(Lc4/h0;)V

    iget-wide v1, p0, Lc4/m;->w:J

    invoke-virtual {p1, v1, v2}, Lc4/h0;->p(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_44

    :catchall_5f
    move-exception p1

    goto :goto_6c

    :cond_61
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lc4/m;->n(I)V

    iget-object p1, p0, Lc4/m;->a:Landroid/os/Handler;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_6b
    .catchall {:try_start_28 .. :try_end_6b} :catchall_5f

    goto :goto_9

    :goto_6c
    iget-object p2, p0, Lc4/m;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    throw p1
.end method

.method public final k(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x1

    :try_start_1
    check-cast p2, Landroid/util/Pair;

    iget-object v1, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lc4/i;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-interface {v1, p1, p2}, Lc4/i;->handleMessage(ILjava/lang/Object;)V

    iget p1, p0, Lc4/m;->q:I

    if-eq p1, v0, :cond_1c

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1c

    iget-object p1, p0, Lc4/m;->a:Landroid/os/Handler;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    goto :goto_1c

    :catchall_1a
    move-exception p1

    goto :goto_2a

    :cond_1c
    :goto_1c
    monitor-enter p0

    :try_start_1d
    iget p1, p0, Lc4/m;->s:I

    add-int/2addr p1, v0

    iput p1, p0, Lc4/m;->s:I

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_27
    move-exception p1

    monitor-exit p0
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_27

    throw p1

    :goto_2a
    monitor-enter p0

    :try_start_2b
    iget p2, p0, Lc4/m;->s:I

    add-int/2addr p2, v0

    iput p2, p0, Lc4/m;->s:I

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_35

    throw p1

    :catchall_35
    move-exception p1

    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw p1
.end method

.method public final l(Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/m;->c:Lc4/k;

    const/4 v1, 0x0

    const/4 v2, 0x3

    :try_start_4
    iput-boolean v1, p0, Lc4/m;->p:Z

    iput-boolean p1, p0, Lc4/m;->o:Z

    if-nez p1, :cond_13

    invoke-virtual {p0}, Lc4/m;->p()V

    invoke-virtual {p0}, Lc4/m;->q()V

    goto :goto_27

    :catchall_11
    move-exception p1

    goto :goto_2f

    :cond_13
    iget p1, p0, Lc4/m;->q:I
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_11

    const/4 v1, 0x4

    const/4 v3, 0x7

    iget-object v4, p0, Lc4/m;->a:Landroid/os/Handler;

    if-ne p1, v1, :cond_22

    :try_start_1b
    invoke-virtual {p0}, Lc4/m;->o()V

    invoke-virtual {v4, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_27

    :cond_22
    if-ne p1, v2, :cond_27

    invoke-virtual {v4, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_11

    :cond_27
    :goto_27
    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :goto_2f
    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    throw p1
.end method

.method public final m(II)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/m;->h:[I

    aget v1, v0, p1

    if-ne v1, p2, :cond_8

    goto/16 :goto_90

    :cond_8
    aput p2, v0, p1

    iget v0, p0, Lc4/m;->q:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_90

    const/4 v2, 0x2

    if-ne v0, v2, :cond_14

    goto/16 :goto_90

    :cond_14
    iget-object v0, p0, Lc4/m;->k:[Lc4/h0;

    aget-object v0, v0, p1

    iget v3, v0, Lc4/h0;->a:I

    if-eqz v3, :cond_90

    const/4 v4, -0x1

    if-eq v3, v4, :cond_90

    invoke-virtual {v0}, Lc4/h0;->g()I

    move-result v4

    if-nez v4, :cond_27

    goto/16 :goto_90

    :cond_27
    const/4 v4, 0x3

    const/4 v5, 0x0

    if-eq v3, v2, :cond_30

    if-ne v3, v4, :cond_2e

    goto :goto_30

    :cond_2e
    const/4 v3, 0x0

    goto :goto_31

    :cond_30
    :goto_30
    const/4 v3, 0x1

    :goto_31
    if-ltz p2, :cond_3c

    iget-object v6, p0, Lc4/m;->g:[[Lcom/google/android/exoplayer/MediaFormat;

    aget-object p1, v6, p1

    array-length p1, p1

    if-ge p2, p1, :cond_3c

    const/4 p1, 0x1

    goto :goto_3d

    :cond_3c
    const/4 p1, 0x0

    :goto_3d
    if-eqz v3, :cond_62

    if-nez p1, :cond_5a

    iget-object v6, p0, Lc4/m;->l:Lc4/h0;

    if-ne v0, v6, :cond_5a

    iget-object v6, p0, Lc4/m;->m:Lc4/n;

    invoke-interface {v6}, Lc4/n;->getPositionUs()J

    move-result-wide v6

    iget-object v8, p0, Lc4/m;->d:Lc4/f0;

    iput-wide v6, v8, Lc4/f0;->b:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    mul-long v9, v9, v11

    sub-long/2addr v9, v6

    iput-wide v9, v8, Lc4/f0;->c:J

    :cond_5a
    invoke-virtual {p0, v0}, Lc4/m;->c(Lc4/h0;)V

    iget-object v6, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_62
    if-eqz p1, :cond_90

    iget-boolean p1, p0, Lc4/m;->o:Z

    if-eqz p1, :cond_6f

    iget p1, p0, Lc4/m;->q:I

    const/4 v6, 0x4

    if-ne p1, v6, :cond_6f

    const/4 p1, 0x1

    goto :goto_70

    :cond_6f
    const/4 p1, 0x0

    :goto_70
    if-nez v3, :cond_76

    if-eqz p1, :cond_76

    const/4 v3, 0x1

    goto :goto_77

    :cond_76
    const/4 v3, 0x0

    :goto_77
    invoke-virtual {p0, v0, p2, v3}, Lc4/m;->b(Lc4/h0;IZ)V

    if-eqz p1, :cond_8a

    iget p1, v0, Lc4/h0;->a:I

    if-ne p1, v2, :cond_81

    goto :goto_82

    :cond_81
    const/4 v1, 0x0

    :goto_82
    invoke-static {v1}, La1/h;->f(Z)V

    iput v4, v0, Lc4/h0;->a:I

    invoke-virtual {v0}, Lc4/h0;->n()V

    :cond_8a
    iget-object p1, p0, Lc4/m;->a:Landroid/os/Handler;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_90
    :goto_90
    return-void
.end method

.method public final n(I)V
    .registers 5

    iget v0, p0, Lc4/m;->q:I

    if-eq v0, p1, :cond_11

    iput p1, p0, Lc4/m;->q:I

    const/4 v0, 0x2

    const/4 v1, 0x0

    iget-object v2, p0, Lc4/m;->c:Lc4/k;

    invoke-virtual {v2, v0, p1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_11
    return-void
.end method

.method public final o()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc4/m;->p:Z

    iget-object v1, p0, Lc4/m;->d:Lc4/f0;

    iget-boolean v2, v1, Lc4/f0;->a:Z

    const/4 v3, 0x1

    if-nez v2, :cond_19

    iput-boolean v3, v1, Lc4/f0;->a:Z

    iget-wide v4, v1, Lc4/f0;->b:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    sub-long/2addr v6, v4

    iput-wide v6, v1, Lc4/f0;->c:J

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    iget-object v2, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_3c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc4/h0;

    iget v4, v2, Lc4/h0;->a:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2f

    const/4 v4, 0x1

    goto :goto_30

    :cond_2f
    const/4 v4, 0x0

    :goto_30
    invoke-static {v4}, La1/h;->f(Z)V

    const/4 v4, 0x3

    iput v4, v2, Lc4/h0;->a:I

    invoke-virtual {v2}, Lc4/h0;->n()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_3c
    return-void
.end method

.method public final p()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/m;->d:Lc4/f0;

    iget-boolean v1, v0, Lc4/f0;->a:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    iget-wide v3, v0, Lc4/f0;->c:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    sub-long/2addr v5, v3

    iput-wide v5, v0, Lc4/f0;->b:J

    iput-boolean v2, v0, Lc4/f0;->a:Z

    :cond_16
    :goto_16
    iget-object v0, p0, Lc4/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_2a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/h0;

    invoke-static {v0}, Lc4/m;->d(Lc4/h0;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2a
    return-void
.end method

.method public final q()V
    .registers 8

    iget-object v0, p0, Lc4/m;->m:Lc4/n;

    const-wide/16 v1, 0x3e8

    if-eqz v0, :cond_30

    iget-object v0, p0, Lc4/m;->f:Ljava/util/ArrayList;

    iget-object v3, p0, Lc4/m;->l:Lc4/h0;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lc4/m;->l:Lc4/h0;

    invoke-virtual {v0}, Lc4/h0;->h()Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lc4/m;->m:Lc4/n;

    invoke-interface {v0}, Lc4/n;->getPositionUs()J

    move-result-wide v3

    iput-wide v3, p0, Lc4/m;->w:J

    iget-object v0, p0, Lc4/m;->d:Lc4/f0;

    iget-wide v3, p0, Lc4/m;->w:J

    iput-wide v3, v0, Lc4/f0;->b:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    mul-long v5, v5, v1

    sub-long/2addr v5, v3

    iput-wide v5, v0, Lc4/f0;->c:J

    goto :goto_38

    :cond_30
    iget-object v0, p0, Lc4/m;->d:Lc4/f0;

    invoke-virtual {v0}, Lc4/f0;->getPositionUs()J

    move-result-wide v3

    iput-wide v3, p0, Lc4/m;->w:J

    :goto_38
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    mul-long v3, v3, v1

    iput-wide v3, p0, Lc4/m;->u:J

    return-void
.end method
