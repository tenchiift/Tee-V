###### Class u4.g (u4.g)
.class public final Lu4/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final a:Lu4/f;

.field public final b:Landroid/os/Handler;

.field public c:Lc4/c0;

.field public d:Z

.field public e:Lu4/d;

.field public f:Lc4/b0;

.field public g:Ljava/lang/RuntimeException;

.field public h:Z

.field public i:J


# direct methods
.method public constructor <init>(Landroid/os/Looper;Lu4/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lu4/g;->b:Landroid/os/Handler;

    iput-object p2, p0, Lu4/g;->a:Lu4/f;

    invoke-virtual {p0}, Lu4/g;->a()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 3

    monitor-enter p0

    :try_start_1
    new-instance v0, Lc4/c0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lc4/c0;-><init>(I)V

    iput-object v0, p0, Lu4/g;->c:Lc4/c0;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lu4/g;->d:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lu4/g;->e:Lu4/d;

    iput-object v0, p0, Lu4/g;->f:Lc4/b0;

    iput-object v0, p0, Lu4/g;->g:Ljava/lang/RuntimeException;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v0
.end method

.method public final declared-synchronized b()Lu4/d;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lu4/g;->f:Lc4/b0;

    if-nez v1, :cond_19

    iget-object v1, p0, Lu4/g;->g:Ljava/lang/RuntimeException;

    if-nez v1, :cond_18

    iget-object v1, p0, Lu4/g;->e:Lu4/d;
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_16

    :try_start_c
    iput-object v0, p0, Lu4/g;->e:Lu4/d;

    iput-object v0, p0, Lu4/g;->f:Lc4/b0;

    iput-object v0, p0, Lu4/g;->g:Ljava/lang/RuntimeException;
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_14

    monitor-exit p0

    return-object v1

    :catchall_14
    move-exception v0

    goto :goto_21

    :catchall_16
    move-exception v1

    goto :goto_1a

    :cond_18
    :try_start_18
    throw v1

    :cond_19
    throw v1
    :try_end_1a
    .catchall {:try_start_18 .. :try_end_1a} :catchall_16

    :goto_1a
    :try_start_1a
    iput-object v0, p0, Lu4/g;->e:Lu4/d;

    iput-object v0, p0, Lu4/g;->f:Lc4/b0;

    iput-object v0, p0, Lu4/g;->g:Ljava/lang/RuntimeException;

    throw v1

    :goto_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_14

    throw v0
.end method

.method public final declared-synchronized c()Lc4/c0;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lu4/g;->c:Lc4/c0;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public final declared-synchronized d()V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lu4/g;->d:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, La1/h;->f(Z)V

    iput-boolean v1, p0, Lu4/g;->d:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lu4/g;->e:Lu4/d;

    iput-object v0, p0, Lu4/g;->f:Lc4/b0;

    iput-object v0, p0, Lu4/g;->g:Ljava/lang/RuntimeException;

    iget-object v0, p0, Lu4/g;->b:Landroid/os/Handler;

    iget-object v2, p0, Lu4/g;->c:Lc4/c0;

    iget-wide v3, v2, Lc4/c0;->e:J

    sget v5, Lb5/r;->a:I

    const/16 v5, 0x20

    ushr-long v5, v3, v5

    long-to-int v6, v5

    long-to-int v4, v3

    invoke-virtual {v0, v1, v6, v4, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    monitor-exit p0

    return-void

    :catchall_28
    move-exception v0

    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v0, Landroid/os/Message;->what:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_5d

    if-eq v2, v4, :cond_d

    goto :goto_59

    :cond_d
    iget v2, v0, Landroid/os/Message;->arg1:I

    iget v5, v0, Landroid/os/Message;->arg2:I

    sget v6, Lb5/r;->a:I

    int-to-long v6, v2

    const/16 v2, 0x20

    shl-long/2addr v6, v2

    int-to-long v8, v5

    const-wide v10, 0xffffffffL

    and-long/2addr v8, v10

    or-long v13, v6, v8

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lc4/c0;

    const/4 v5, 0x0

    :try_start_26
    iget-object v0, v1, Lu4/g;->a:Lu4/f;

    iget-object v6, v2, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    iget v7, v2, Lc4/c0;->c:I

    invoke-interface {v0, v7, v6}, Lu4/f;->b(I[B)Lu4/e;

    move-result-object v0
    :try_end_34
    .catch Lc4/b0; {:try_start_26 .. :try_end_34} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_34} :catch_37

    move-object v11, v0

    move-object v0, v5

    goto :goto_40

    :catch_37
    move-exception v0

    goto :goto_3b

    :catch_39
    move-exception v0

    goto :goto_3d

    :goto_3b
    move-object v11, v5

    goto :goto_40

    :goto_3d
    move-object v11, v5

    move-object v5, v0

    move-object v0, v11

    :goto_40
    monitor-enter p0

    :try_start_41
    iget-object v6, v1, Lu4/g;->c:Lc4/c0;

    if-eq v6, v2, :cond_46

    goto :goto_58

    :cond_46
    new-instance v10, Lu4/d;

    iget-boolean v12, v1, Lu4/g;->h:Z

    iget-wide v6, v1, Lu4/g;->i:J

    move-wide v15, v6

    invoke-direct/range {v10 .. v16}, Lu4/d;-><init>(Lu4/e;ZJJ)V

    iput-object v10, v1, Lu4/g;->e:Lu4/d;

    iput-object v5, v1, Lu4/g;->f:Lc4/b0;

    iput-object v0, v1, Lu4/g;->g:Ljava/lang/RuntimeException;

    iput-boolean v3, v1, Lu4/g;->d:Z

    :goto_58
    monitor-exit p0

    :goto_59
    return v4

    :catchall_5a
    move-exception v0

    monitor-exit p0
    :try_end_5c
    .catchall {:try_start_41 .. :try_end_5c} :catchall_5a

    throw v0

    :cond_5d
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer/MediaFormat;

    iget-wide v5, v0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v0, v5, v7

    if-nez v0, :cond_6d

    const/4 v3, 0x1

    :cond_6d
    iput-boolean v3, v1, Lu4/g;->h:Z

    if-eqz v3, :cond_73

    const-wide/16 v5, 0x0

    :cond_73
    iput-wide v5, v1, Lu4/g;->i:J

    return v4
.end method
