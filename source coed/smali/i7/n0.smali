###### Class i7.n0 (i7.n0)
.class public final Li7/n0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v7, v2

    move-object/from16 v16, v7

    move-object/from16 v17, v16

    move-wide v10, v4

    move-wide v12, v10

    move-wide v14, v12

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_14
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_5c

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_66

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_14

    :pswitch_26
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v2

    goto :goto_14

    :pswitch_2d
    invoke-static {v0, v2}, Lu7/a;->c(Landroid/os/Parcel;I)[J

    move-result-object v2

    move-object/from16 v16, v2

    goto :goto_14

    :pswitch_34
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v14, v2

    goto :goto_14

    :pswitch_3a
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v12, v2

    goto :goto_14

    :pswitch_40
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v10, v2

    goto :goto_14

    :pswitch_46
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move v9, v2

    goto :goto_14

    :pswitch_4c
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v8, v2

    goto :goto_14

    :pswitch_52
    sget-object v3, Lcom/google/android/gms/cast/MediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaInfo;

    move-object v7, v2

    goto :goto_14

    :cond_5c
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v6, Lcom/google/android/gms/cast/MediaQueueItem;

    invoke-direct/range {v6 .. v17}, Lcom/google/android/gms/cast/MediaQueueItem;-><init>(Lcom/google/android/gms/cast/MediaInfo;IZDDD[JLjava/lang/String;)V

    return-object v6

    nop

    :pswitch_data_66
    .packed-switch 0x2
        :pswitch_52
        :pswitch_4c
        :pswitch_46
        :pswitch_40
        :pswitch_3a
        :pswitch_34
        :pswitch_2d
        :pswitch_26
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaQueueItem;

    return-object p1
.end method
