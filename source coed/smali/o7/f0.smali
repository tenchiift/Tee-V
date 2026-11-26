###### Class o7.f0 (o7.f0)
.class public final Lo7/f0;
.super Lo7/f;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lo7/g0;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lcom/google/android/gms/internal/cast/i0;


# direct methods
.method public constructor <init>(Lo7/g0;)V
    .registers 3

    invoke-direct {p0}, Lo7/f;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v0, Lcom/google/android/gms/internal/cast/i0;

    iget-object p1, p1, Lt7/a;->d:Landroid/os/Looper;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lo7/f0;->b:Lcom/google/android/gms/internal/cast/i0;

    return-void
.end method


# virtual methods
.method public final E0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    sget-object v1, Lo7/g0;->T:Lo7/b;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const-string v3, "Receive (type=text, ns=%s) %s"

    invoke-virtual {v1, v3, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lo7/e0;

    invoke-direct {v1, v0, p1, p2}, Lo7/e0;-><init>(Lo7/g0;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lo7/f0;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final F0()V
    .registers 4

    sget-object v0, Lo7/g0;->T:Lo7/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Deprecated callback: \"onStatusreceived\""

    invoke-virtual {v0, v2, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final I0(J)V
    .registers 5

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lo7/g0;->F(Lo7/g0;JI)V

    return-void
.end method

.method public final K(I)V
    .registers 3

    iget-object p1, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo7/g0;

    if-nez p1, :cond_b

    return-void

    :cond_b
    sget-object p1, Lo7/g0;->U:Ljava/lang/Object;

    monitor-enter p1

    :try_start_e
    monitor-exit p1

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_10

    throw v0
.end method

.method public final L0(Lcom/google/android/gms/cast/ApplicationMetadata;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    iget-object p4, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lo7/g0;

    if-nez p4, :cond_b

    return-void

    :cond_b
    iput-object p1, p4, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object p1, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->a:Ljava/lang/String;

    iput-object p1, p4, Lo7/g0;->P:Ljava/lang/String;

    iput-object p3, p4, Lo7/g0;->Q:Ljava/lang/String;

    iput-object p2, p4, Lo7/g0;->H:Ljava/lang/String;

    sget-object p1, Lo7/g0;->U:Ljava/lang/Object;

    monitor-enter p1

    :try_start_18
    monitor-exit p1

    return-void

    :catchall_1a
    move-exception p2

    monitor-exit p1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_1a

    throw p2
.end method

.method public final R0(Lcom/google/android/gms/cast/internal/zza;)V
    .registers 6

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    sget-object v1, Lo7/g0;->T:Lo7/b;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "onApplicationStatusChanged"

    invoke-virtual {v1, v3, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lo7/d0;

    invoke-direct {v1, v0, p1}, Lo7/d0;-><init>(Lo7/g0;Lcom/google/android/gms/cast/internal/zza;)V

    iget-object p1, p0, Lo7/f0;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final S(I)V
    .registers 2

    return-void
.end method

.method public final a(I)V
    .registers 5

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    goto :goto_22

    :cond_b
    const/4 v1, 0x0

    iput-object v1, v0, Lo7/g0;->P:Ljava/lang/String;

    iput-object v1, v0, Lo7/g0;->Q:Ljava/lang/String;

    sget-object v1, Lo7/g0;->V:Ljava/lang/Object;

    monitor-enter v1

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_23

    iget-object v1, v0, Lo7/g0;->C:Lj7/e0;

    if-eqz v1, :cond_22

    iget-object v1, p0, Lo7/f0;->b:Lcom/google/android/gms/internal/cast/i0;

    new-instance v2, Lo7/c0;

    invoke-direct {v2, v0, p1}, Lo7/c0;-><init>(Lo7/g0;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_22
    :goto_22
    return-void

    :catchall_23
    move-exception p1

    :try_start_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw p1
.end method

.method public final c(I)V
    .registers 3

    iget-object p1, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo7/g0;

    if-nez p1, :cond_b

    return-void

    :cond_b
    sget-object p1, Lo7/g0;->V:Ljava/lang/Object;

    monitor-enter p1

    :try_start_e
    monitor-exit p1

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_10

    throw v0
.end method

.method public final d1(I)V
    .registers 2

    return-void
.end method

.method public final e0(Lcom/google/android/gms/cast/internal/zzy;)V
    .registers 6

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    sget-object v1, Lo7/g0;->T:Lo7/b;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "onDeviceStatusChanged"

    invoke-virtual {v1, v3, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lfa/b;

    invoke-direct {v1, v0, p1}, Lfa/b;-><init>(Lo7/g0;Lcom/google/android/gms/cast/internal/zzy;)V

    iget-object p1, p0, Lo7/f0;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final k1(IJ)V
    .registers 5

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-static {v0, p2, p3, p1}, Lo7/g0;->F(Lo7/g0;JI)V

    return-void
.end method

.method public final n1(Ljava/lang/String;[B)V
    .registers 6

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_b

    return-void

    :cond_b
    sget-object v0, Lo7/g0;->T:Lo7/b;

    array-length p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const-string p1, "IGNORING: Receive (type=binary, ns=%s) <%d bytes>"

    invoke-virtual {v0, p1, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final o(I)V
    .registers 7

    iget-object v0, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    const/4 v2, 0x0

    if-nez v0, :cond_d

    goto :goto_22

    :cond_d
    const/4 v3, -0x1

    iput v3, v0, Lo7/g0;->N:I

    iput v3, v0, Lo7/g0;->O:I

    iput-object v1, v0, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object v1, v0, Lo7/g0;->H:Ljava/lang/String;

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lo7/g0;->L:D

    invoke-virtual {v0}, Lo7/g0;->H()V

    iput-boolean v2, v0, Lo7/g0;->I:Z

    iput-object v1, v0, Lo7/g0;->M:Lcom/google/android/gms/cast/zzar;

    move-object v1, v0

    :goto_22
    if-nez v1, :cond_25

    goto :goto_48

    :cond_25
    sget-object v0, Lo7/g0;->T:Lo7/b;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    const-string v2, "ICastDeviceControllerListener.onDisconnected: %d"

    invoke-virtual {v0, v2, v4}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_48

    iget-object p1, v1, Lt7/a;->f:Lt7/d0;

    iget-object v0, v1, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_48
    :goto_48
    return-void
.end method

.method public final r(I)V
    .registers 3

    iget-object p1, p0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo7/g0;

    if-nez p1, :cond_b

    return-void

    :cond_b
    sget-object p1, Lo7/g0;->V:Ljava/lang/Object;

    monitor-enter p1

    :try_start_e
    monitor-exit p1

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_10

    throw v0
.end method
