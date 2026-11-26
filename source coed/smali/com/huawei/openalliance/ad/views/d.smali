###### Class com.huawei.openalliance.ad.views.d (com.huawei.openalliance.ad.views.d)
.class public Lcom/huawei/openalliance/ad/views/d;
.super Ljava/lang/Object;


# instance fields
.field private B:Lcom/huawei/hms/ads/ea;

.field private C:Landroid/graphics/SurfaceTexture;

.field private final D:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/kl;",
            ">;>;"
        }
    .end annotation
.end field

.field private F:Landroid/view/Surface;

.field private I:Lcom/huawei/hms/ads/dw;

.field private L:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

.field private S:I

.field private final V:Lcom/huawei/openalliance/ad/utils/t;

.field private Z:Lcom/huawei/openalliance/ad/media/b;


# virtual methods
.method public declared-synchronized B()Landroid/graphics/SurfaceTexture;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->C:Landroid/graphics/SurfaceTexture;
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

.method public declared-synchronized C()Lcom/huawei/hms/ads/ea;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->B:Lcom/huawei/hms/ads/ea;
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

.method public declared-synchronized Code()V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->B:Lcom/huawei/hms/ads/ea;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_31

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    new-instance v0, Lcom/huawei/hms/ads/ea;

    invoke-direct {v0}, Lcom/huawei/hms/ads/ea;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->B:Lcom/huawei/hms/ads/ea;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ea;->V()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/d;->S:I

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/d;->S:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->C:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/d;->L:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/d;->C:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->F:Landroid/view/Surface;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/d;->Z:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V
    :try_end_30
    .catchall {:try_start_7 .. :try_end_30} :catchall_31

    goto :goto_3a

    :catchall_31
    move-exception v0

    :try_start_32
    const-string v1, "MultiSurfacesVideoMixer"

    const-string v2, "init texture"

    const/4 v3, 0x5

    invoke-static {v3, v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_3c

    :goto_3a
    monitor-exit p0

    return-void

    :catchall_3c
    move-exception v0

    :try_start_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method public Code(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/utils/t;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->B:Lcom/huawei/hms/ads/ea;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ea;->Code()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/d;->B:Lcom/huawei/hms/ads/ea;

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dw;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dw;->Code()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->C:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_1f
    return-void
.end method

.method public declared-synchronized I()Landroid/view/Surface;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->F:Landroid/view/Surface;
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

.method public declared-synchronized S()Lcom/huawei/hms/ads/dw;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;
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

.method public declared-synchronized V()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_10

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    new-instance v0, Lcom/huawei/hms/ads/dw;

    invoke-direct {v0}, Lcom/huawei/hms/ads/dw;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->I:Lcom/huawei/hms/ads/dw;
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_10

    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v0
.end method

.method public V(Lcom/huawei/hms/ads/kl;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->D:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p1, :cond_7

    move-object v1, v2

    goto :goto_7

    :cond_1b
    if-eqz v1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/d;->D:Ljava/util/Set;

    invoke-interface {p1, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_22
    return-void
.end method

.method public declared-synchronized Z()I
    .registers 2

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/views/d;->S:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/d;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/t;->V()V

    return-void
.end method
