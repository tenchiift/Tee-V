###### Class e8.c (e8.c)
.class public final Le8/c;
.super Lt7/c;


# virtual methods
.method public final B()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final n()I
    .registers 2

    const v0, 0xcaf1200

    return v0
.end method

.method public final synthetic q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.appset.internal.IAppSetService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, Le8/e;

    if-eqz v1, :cond_11

    check-cast v0, Le8/e;

    return-object v0

    :cond_11
    new-instance v0, Le8/e;

    invoke-direct {v0, p1}, Le8/e;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public final s()[Lcom/google/android/gms/common/Feature;
    .registers 2

    sget-object v0, Lcom/google/android/gms/appset/zze;->zzb:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.appset.internal.IAppSetService"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.appset.service.START"

    return-object v0
.end method

.method public final y()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
