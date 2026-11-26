###### Class com.google.android.gms.internal.cast.b0 (com.google.android.gms.internal.cast.b0)
.class public final Lcom/google/android/gms/internal/cast/b0;
.super Lcom/google/android/gms/internal/cast/o;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_11

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    sget-object p1, Lcom/google/android/gms/internal/cast/d0;->a:Lo7/b;

    const-string p2, "onRemoteDisplayEnded"

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_11
    return p3
.end method
