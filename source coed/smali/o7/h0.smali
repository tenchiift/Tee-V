###### Class o7.h0 (o7.h0)
.class public final Lo7/h0;
.super Lt7/c;


# static fields
.field public static final E:Lo7/b;


# instance fields
.field public final A:Lcom/google/android/gms/cast/CastDevice;

.field public final B:J

.field public final C:Landroid/os/Bundle;

.field public final D:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastClientImplCxless"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lo7/h0;->E:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Lcom/google/android/gms/cast/CastDevice;JLandroid/os/Bundle;Ljava/lang/String;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)V
    .registers 18

    const/16 v3, 0xa

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    iput-object p4, p0, Lo7/h0;->A:Lcom/google/android/gms/cast/CastDevice;

    iput-wide p5, p0, Lo7/h0;->B:J

    iput-object p7, p0, Lo7/h0;->C:Landroid/os/Bundle;

    iput-object p8, p0, Lo7/h0;->D:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final B()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final l()V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lo7/e;

    invoke-virtual {v0}, Lo7/e;->v1()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_9} :catch_f
    .catchall {:try_start_0 .. :try_end_9} :catchall_d

    invoke-super {p0}, Lt7/a;->l()V

    return-void

    :catchall_d
    move-exception v0

    goto :goto_1d

    :catch_f
    :try_start_f
    sget-object v0, Lo7/h0;->E:Lo7/b;

    const-string v1, "Error while disconnecting the controller interface"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_d

    invoke-super {p0}, Lt7/a;->l()V

    return-void

    :goto_1d
    invoke-super {p0}, Lt7/a;->l()V

    throw v0
.end method

.method public final n()I
    .registers 2

    const v0, 0x127de30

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

.method public final s()[Lcom/google/android/gms/common/Feature;
    .registers 2

    sget-object v0, Li7/m;->e:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public final u()Landroid/os/Bundle;
    .registers 5

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lo7/h0;->E:Lo7/b;

    const-string v3, "getRemoteService()"

    invoke-virtual {v2, v3, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lo7/h0;->A:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "com.google.android.gms.cast.EXTRA_CAST_DEVICE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "com.google.android.gms.cast.EXTRA_CAST_FLAGS"

    iget-wide v2, p0, Lo7/h0;->B:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    const-string v1, "connectionless_client_record_id"

    iget-object v2, p0, Lo7/h0;->D:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lo7/h0;->C:Landroid/os/Bundle;

    if-eqz v1, :cond_2e

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_2e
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
