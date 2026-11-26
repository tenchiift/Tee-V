###### Class o7.i0 (o7.i0)
.class public final Lo7/i0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-wide v7, v2

    move-wide v14, v7

    move-object v11, v5

    move-object v13, v11

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_11
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_55

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_5e

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_11

    :pswitch_23
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v14, v2

    goto :goto_11

    :pswitch_29
    sget-object v3, Lcom/google/android/gms/cast/zzar;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/zzar;

    move-object v13, v2

    goto :goto_11

    :pswitch_33
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v12, v2

    goto :goto_11

    :pswitch_39
    sget-object v3, Lcom/google/android/gms/cast/ApplicationMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/ApplicationMetadata;

    move-object v11, v2

    goto :goto_11

    :pswitch_43
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v10, v2

    goto :goto_11

    :pswitch_49
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move v9, v2

    goto :goto_11

    :pswitch_4f
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v7, v2

    goto :goto_11

    :cond_55
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v6, Lcom/google/android/gms/cast/internal/zzy;

    invoke-direct/range {v6 .. v15}, Lcom/google/android/gms/cast/internal/zzy;-><init>(DZILcom/google/android/gms/cast/ApplicationMetadata;ILcom/google/android/gms/cast/zzar;D)V

    return-object v6

    :pswitch_data_5e
    .packed-switch 0x2
        :pswitch_4f
        :pswitch_49
        :pswitch_43
        :pswitch_39
        :pswitch_33
        :pswitch_29
        :pswitch_23
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/internal/zzy;

    return-object p1
.end method
