###### Class o7.g0 (o7.g0)
.class public final Lo7/g0;
.super Lt7/c;


# static fields
.field public static final T:Lo7/b;

.field public static final U:Ljava/lang/Object;

.field public static final V:Ljava/lang/Object;


# instance fields
.field public A:Lcom/google/android/gms/cast/ApplicationMetadata;

.field public final B:Lcom/google/android/gms/cast/CastDevice;

.field public final C:Lj7/e0;

.field public final D:Ljava/util/HashMap;

.field public final E:J

.field public final F:Landroid/os/Bundle;

.field public G:Lo7/f0;

.field public H:Ljava/lang/String;

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:D

.field public M:Lcom/google/android/gms/cast/zzar;

.field public N:I

.field public O:I

.field public P:Ljava/lang/String;

.field public Q:Ljava/lang/String;

.field public R:Landroid/os/Bundle;

.field public final S:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastClientImpl"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lo7/g0;->T:Lo7/b;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo7/g0;->U:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo7/g0;->V:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Lcom/google/android/gms/cast/CastDevice;JLj7/e0;Landroid/os/Bundle;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)V
    .registers 18

    const/16 v3, 0xa

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    iput-object p4, p0, Lo7/g0;->B:Lcom/google/android/gms/cast/CastDevice;

    iput-object p7, p0, Lo7/g0;->C:Lj7/e0;

    iput-wide p5, p0, Lo7/g0;->E:J

    iput-object p8, p0, Lo7/g0;->F:Landroid/os/Bundle;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lo7/g0;->D:Ljava/util/HashMap;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 p2, 0x0

    invoke-direct {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lo7/g0;->S:Ljava/util/HashMap;

    const/4 p1, -0x1

    iput p1, p0, Lo7/g0;->N:I

    iput p1, p0, Lo7/g0;->O:I

    const/4 p1, 0x0

    iput-object p1, p0, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object p1, p0, Lo7/g0;->H:Ljava/lang/String;

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lo7/g0;->L:D

    invoke-virtual {p0}, Lo7/g0;->H()V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lo7/g0;->I:Z

    iput-object p1, p0, Lo7/g0;->M:Lcom/google/android/gms/cast/zzar;

    invoke-virtual {p0}, Lo7/g0;->H()V

    return-void
.end method

.method public static F(Lo7/g0;JI)V
    .registers 5

    iget-object v0, p0, Lo7/g0;->S:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_3
    iget-object p0, p0, Lo7/g0;->S:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/common/api/internal/c;

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_1c

    if-eqz p0, :cond_1b

    new-instance p1, Lcom/google/android/gms/common/api/Status;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    invoke-interface {p0}, Lcom/google/android/gms/common/api/internal/c;->a()V

    :cond_1b
    return-void

    :catchall_1c
    move-exception p0

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p0
.end method


# virtual methods
.method public final A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V
    .registers 10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "in onPostInitHandler; statusCode=%d"

    sget-object v4, Lo7/g0;->T:Lo7/b;

    invoke-virtual {v4, v0, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, 0x8fc

    if-eqz p1, :cond_17

    if-ne p1, v0, :cond_1b

    :cond_17
    iput-boolean v1, p0, Lo7/g0;->J:Z

    iput-boolean v1, p0, Lo7/g0;->K:Z

    :cond_1b
    if-ne p1, v0, :cond_2a

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p0, Lo7/g0;->R:Landroid/os/Bundle;

    const-string v0, "com.google.android.gms.cast.EXTRA_APP_NO_LONGER_RUNNING"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    :cond_2a
    invoke-super {p0, p1, p2, p3, p4}, Lt7/a;->A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    return-void
.end method

.method public final G()V
    .registers 4

    sget-object v0, Lo7/g0;->T:Lo7/b;

    const-string v1, "removing all MessageReceivedCallbacks"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lo7/g0;->D:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_d
    iget-object v1, p0, Lo7/g0;->D:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_14

    throw v1
.end method

.method public final H()V
    .registers 3

    const-string v0, "device should not be null"

    iget-object v1, p0, Lo7/g0;->B:Lcom/google/android/gms/cast/CastDevice;

    invoke-static {v1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x800

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_25

    :cond_10
    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-nez v0, :cond_25

    const-string v0, "Chromecast Audio"

    iget-object v1, v1, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_25
    :goto_25
    return-void
.end method

.method public final l()V
    .registers 7

    iget-object v0, p0, Lo7/g0;->G:Lo7/f0;

    invoke-virtual {p0}, Lt7/a;->m()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "disconnect(); ServiceListener=%s, isConnected=%b"

    sget-object v1, Lo7/g0;->T:Lo7/b;

    invoke-virtual {v1, v0, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lo7/g0;->G:Lo7/f0;

    const/4 v2, 0x0

    iput-object v2, p0, Lo7/g0;->G:Lo7/f0;

    if-eqz v0, :cond_65

    iget-object v0, v0, Lo7/f0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo7/g0;

    if-nez v0, :cond_2c

    goto :goto_41

    :cond_2c
    const/4 v4, -0x1

    iput v4, v0, Lo7/g0;->N:I

    iput v4, v0, Lo7/g0;->O:I

    iput-object v2, v0, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object v2, v0, Lo7/g0;->H:Ljava/lang/String;

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lo7/g0;->L:D

    invoke-virtual {v0}, Lo7/g0;->H()V

    iput-boolean v3, v0, Lo7/g0;->I:Z

    iput-object v2, v0, Lo7/g0;->M:Lcom/google/android/gms/cast/zzar;

    move-object v2, v0

    :goto_41
    if-nez v2, :cond_44

    goto :goto_65

    :cond_44
    invoke-virtual {p0}, Lo7/g0;->G()V

    :try_start_47
    invoke-virtual {p0}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lo7/e;

    invoke-virtual {v0}, Lo7/e;->v1()V
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_50} :catch_56
    .catch Ljava/lang/IllegalStateException; {:try_start_47 .. :try_end_50} :catch_56
    .catchall {:try_start_47 .. :try_end_50} :catchall_54

    invoke-super {p0}, Lt7/a;->l()V

    return-void

    :catchall_54
    move-exception v0

    goto :goto_61

    :catch_56
    :try_start_56
    const-string v0, "Error while disconnecting the controller interface"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5d
    .catchall {:try_start_56 .. :try_end_5d} :catchall_54

    invoke-super {p0}, Lt7/a;->l()V

    return-void

    :goto_61
    invoke-super {p0}, Lt7/a;->l()V

    throw v0

    :cond_65
    :goto_65
    const-string v0, "already disposed, so short-circuiting"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0xc35000

    return v0
.end method

.method public final synthetic q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.cast.internal.ICastDeviceController"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, Lo7/e;

    if-eqz v1, :cond_11

    check-cast v0, Lo7/e;

    return-object v0

    :cond_11
    new-instance v0, Lo7/e;

    invoke-direct {v0, p1}, Lo7/e;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public final t()Landroid/os/Bundle;
    .registers 3

    iget-object v0, p0, Lo7/g0;->R:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    iput-object v1, p0, Lo7/g0;->R:Landroid/os/Bundle;

    return-object v0

    :cond_8
    return-object v1
.end method

.method public final u()Landroid/os/Bundle;
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Lo7/g0;->P:Ljava/lang/String;

    iget-object v2, p0, Lo7/g0;->Q:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "getRemoteService(): mLastApplicationId=%s, mLastSessionId=%s"

    sget-object v2, Lo7/g0;->T:Lo7/b;

    invoke-virtual {v2, v1, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lo7/g0;->B:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "com.google.android.gms.cast.EXTRA_CAST_DEVICE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "com.google.android.gms.cast.EXTRA_CAST_FLAGS"

    iget-wide v2, p0, Lo7/g0;->E:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    iget-object v1, p0, Lo7/g0;->F:Landroid/os/Bundle;

    if-eqz v1, :cond_31

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_31
    new-instance v1, Lo7/f0;

    invoke-direct {v1, p0}, Lo7/f0;-><init>(Lo7/g0;)V

    iput-object v1, p0, Lo7/g0;->G:Lo7/f0;

    new-instance v2, Lcom/google/android/gms/common/internal/BinderWrapper;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, Lcom/google/android/gms/common/internal/BinderWrapper;->a:Landroid/os/IBinder;

    const-string v1, "listener"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget-object v1, p0, Lo7/g0;->P:Ljava/lang/String;

    if-eqz v1, :cond_56

    const-string v2, "last_application_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lo7/g0;->Q:Ljava/lang/String;

    if-eqz v1, :cond_56

    const-string v2, "last_session_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_56
    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.internal.ICastDeviceController"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.service.BIND_CAST_DEVICE_CONTROLLER_SERVICE"

    return-object v0
.end method

.method public final z(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 2

    invoke-super {p0, p1}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    invoke-virtual {p0}, Lo7/g0;->G()V

    return-void
.end method
