###### Class t7.l0 (t7.l0)
.class public final Lt7/l0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 12

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move-object v7, v4

    move-object v9, v7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_46

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    packed-switch v2, :pswitch_data_50

    invoke-static {p1, v1}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_c

    :pswitch_1e
    invoke-static {p1, v1}, Lu7/a;->b(Landroid/os/Parcel;I)[I

    move-result-object v1

    move-object v9, v1

    goto :goto_c

    :pswitch_24
    invoke-static {p1, v1}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v1

    move v8, v1

    goto :goto_c

    :pswitch_2a
    invoke-static {p1, v1}, Lu7/a;->b(Landroid/os/Parcel;I)[I

    move-result-object v1

    move-object v7, v1

    goto :goto_c

    :pswitch_30
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v6, v1

    goto :goto_c

    :pswitch_36
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v5, v1

    goto :goto_c

    :pswitch_3c
    sget-object v2, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1, v2}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    move-object v4, v1

    goto :goto_c

    :cond_46
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v3, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    invoke-direct/range {v3 .. v9}, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;-><init>(Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;ZZ[II[I)V

    return-object v3

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_3c
        :pswitch_36
        :pswitch_30
        :pswitch_2a
        :pswitch_24
        :pswitch_1e
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    return-object p1
.end method
