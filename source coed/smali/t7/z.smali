###### Class t7.z (t7.z)
.class public abstract Lt7/z;
.super Lg8/b;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_80

    const/4 v2, 0x2

    if-eq p1, v2, :cond_68

    const/4 v2, 0x3

    if-eq p1, v2, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/common/internal/zzj;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v3}, Lg8/c;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/common/internal/zzj;

    move-object v3, p0

    check-cast v3, Lt7/f0;

    iget-object v4, v3, Lt7/f0;->a:Lt7/a;

    const-string v5, "onPostInitCompleteWithConnectionInfo can be called only once per call togetRemoteService"

    invoke-static {v4, v5}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    iput-object p2, v4, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    invoke-virtual {v4}, Lt7/a;->B()Z

    move-result v4

    if-eqz v4, :cond_55

    iget-object v4, p2, Lcom/google/android/gms/common/internal/zzj;->d:Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    invoke-static {}, Lt7/h;->a()Lt7/h;

    move-result-object v5

    if-nez v4, :cond_3b

    move-object v4, v0

    goto :goto_3d

    :cond_3b
    iget-object v4, v4, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    :goto_3d
    monitor-enter v5

    if-nez v4, :cond_48

    :try_start_40
    sget-object v4, Lt7/h;->c:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    :cond_42
    :goto_42
    iput-object v4, v5, Lt7/h;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_46

    :cond_44
    monitor-exit v5

    goto :goto_55

    :catchall_46
    move-exception p1

    goto :goto_53

    :cond_48
    :try_start_48
    iget-object v6, v5, Lt7/h;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    if-eqz v6, :cond_42

    iget v6, v6, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->a:I

    iget v7, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->a:I

    if-ge v6, v7, :cond_44

    goto :goto_42

    :goto_53
    monitor-exit v5
    :try_end_54
    .catchall {:try_start_48 .. :try_end_54} :catchall_46

    throw p1

    :cond_55
    :goto_55
    iget-object p2, p2, Lcom/google/android/gms/common/internal/zzj;->a:Landroid/os/Bundle;

    iget-object v4, v3, Lt7/f0;->a:Lt7/a;

    const-string v5, "onPostInitComplete can be called only once per call to getRemoteService"

    invoke-static {v4, v5}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v3, Lt7/f0;->a:Lt7/a;

    iget v5, v3, Lt7/f0;->b:I

    invoke-virtual {v4, p1, v2, p2, v5}, Lt7/a;->A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    iput-object v0, v3, Lt7/f0;->a:Lt7/a;

    goto :goto_a3

    :cond_68
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lg8/c;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    const-string p2, "GmsClient"

    const-string v0, "received deprecated onAccountValidationComplete callback, ignoring"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_a3

    :cond_80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v3}, Lg8/c;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/os/Bundle;

    move-object v3, p0

    check-cast v3, Lt7/f0;

    iget-object v4, v3, Lt7/f0;->a:Lt7/a;

    const-string v5, "onPostInitComplete can be called only once per call to getRemoteService"

    invoke-static {v4, v5}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v3, Lt7/f0;->a:Lt7/a;

    iget v5, v3, Lt7/f0;->b:I

    invoke-virtual {v4, p1, v2, p2, v5}, Lt7/a;->A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    iput-object v0, v3, Lt7/f0;->a:Lt7/a;

    :goto_a3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method
