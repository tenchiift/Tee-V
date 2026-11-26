###### Class o7.a0 (o7.a0)
.class public final Lo7/a0;
.super Lt7/c;


# virtual methods
.method public final n()I
    .registers 2

    const v0, 0xbdfcb8

    return v0
.end method

.method public final q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.cast.internal.ICastService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lo7/h;

    if-eqz v2, :cond_11

    check-cast v1, Lo7/h;

    return-object v1

    :cond_11
    new-instance v1, Lo7/h;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/cast/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1
.end method

.method public final s()[Lcom/google/android/gms/common/Feature;
    .registers 2

    sget-object v0, Li7/m;->e:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.internal.ICastService"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.service.BIND_CAST_DEVICE_CONTROLLER_SERVICE"

    return-object v0
.end method
