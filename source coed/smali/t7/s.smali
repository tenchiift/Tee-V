###### Class t7.s (t7.s)
.class public final Lt7/s;
.super Lf8/a;


# virtual methods
.method public final U0(Lz7/b;Lcom/google/android/gms/common/internal/zax;)Lz7/a;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    iget-object v1, p0, Lf8/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    sget v1, Lf8/c;->a:I

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x0

    invoke-virtual {p2, v0, p1}, Lcom/google/android/gms/common/internal/zax;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p2

    :try_start_1a
    iget-object v1, p0, Lf8/a;->a:Landroid/os/IBinder;

    const/4 v2, 0x2

    invoke-interface {v1, v2, v0, p2, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {p2}, Landroid/os/Parcel;->readException()V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_23} :catch_34
    .catchall {:try_start_1a .. :try_end_23} :catchall_32

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_32
    move-exception p1

    goto :goto_39

    :catch_34
    move-exception p1

    :try_start_35
    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    throw p1
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_32

    :goto_39
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method
