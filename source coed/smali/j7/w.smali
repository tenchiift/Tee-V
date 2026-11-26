###### Class j7.w (j7.w)
.class public abstract Lj7/w;
.super Lcom/google/android/gms/internal/cast/o;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_ac

    return v1

    :pswitch_6
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lj7/y;

    iget-object p2, p2, Lj7/y;->a:Lj7/f;

    invoke-virtual {p2, p1}, Lj7/f;->h(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_ab

    :pswitch_1b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lj7/y;

    iget-object p2, p2, Lj7/y;->a:Lj7/f;

    invoke-virtual {p2, p1}, Lj7/f;->d(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_ab

    :pswitch_30
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lj7/y;

    iget-object p2, p2, Lj7/y;->a:Lj7/f;

    invoke-virtual {p2, p1}, Lj7/f;->e(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_ab

    :pswitch_44
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_ab

    :pswitch_4e
    move-object p1, p0

    check-cast p1, Lj7/y;

    iget-object p1, p1, Lj7/y;->a:Lj7/f;

    invoke-virtual {p1}, Lj7/f;->b()J

    move-result-wide p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_ab

    :pswitch_5e
    sget p1, Lcom/google/android/gms/internal/cast/c0;->a:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_67

    const/4 v1, 0x1

    :cond_67
    move-object p1, p0

    check-cast p1, Lj7/y;

    iget-object p1, p1, Lj7/y;->a:Lj7/f;

    invoke-virtual {p1, v1}, Lj7/f;->a(Z)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_ab

    :pswitch_73
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lj7/y;

    iget-object p2, p2, Lj7/y;->a:Lj7/f;

    invoke-virtual {p2, p1}, Lj7/f;->f(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_ab

    :pswitch_87
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lj7/y;

    iget-object p2, p2, Lj7/y;->a:Lj7/f;

    invoke-virtual {p2, p1}, Lj7/f;->g(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_ab

    :pswitch_9b
    move-object p1, p0

    check-cast p1, Lj7/y;

    new-instance p2, Lz7/b;

    iget-object p1, p1, Lj7/y;->a:Lj7/f;

    invoke-direct {p2, p1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p2}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    :goto_ab
    return v0

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_9b
        :pswitch_87
        :pswitch_73
        :pswitch_5e
        :pswitch_4e
        :pswitch_44
        :pswitch_30
        :pswitch_1b
        :pswitch_6
    .end packed-switch
.end method
