###### Class i7.o0 (i7.o0)
.class public final Li7/o0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 37

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move-object v9, v2

    move-object/from16 v24, v9

    move-object/from16 v27, v24

    move-object/from16 v29, v27

    move-object/from16 v31, v29

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-wide v10, v3

    move-wide/from16 v17, v10

    move-wide/from16 v19, v17

    move-wide v13, v6

    move-wide/from16 v21, v13

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    :goto_31
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_ef

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_f8

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_31

    :pswitch_43
    sget-object v3, Lcom/google/android/gms/cast/MediaQueueData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaQueueData;

    move-object/from16 v34, v2

    goto :goto_31

    :pswitch_4e
    sget-object v3, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    move-object/from16 v33, v2

    goto :goto_31

    :pswitch_59
    sget-object v3, Lcom/google/android/gms/cast/VideoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/VideoInfo;

    move-object/from16 v32, v2

    goto :goto_31

    :pswitch_64
    sget-object v3, Lcom/google/android/gms/cast/AdBreakStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/AdBreakStatus;

    move-object/from16 v31, v2

    goto :goto_31

    :pswitch_6f
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move/from16 v30, v2

    goto :goto_31

    :pswitch_76
    sget-object v3, Lcom/google/android/gms/cast/MediaQueueItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    move-object/from16 v29, v2

    goto :goto_31

    :pswitch_7f
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v28, v2

    goto :goto_31

    :pswitch_86
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v27, v2

    goto :goto_31

    :pswitch_8d
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v26, v2

    goto :goto_31

    :pswitch_94
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v25, v2

    goto :goto_31

    :pswitch_9b
    invoke-static {v0, v2}, Lu7/a;->c(Landroid/os/Parcel;I)[J

    move-result-object v2

    move-object/from16 v24, v2

    goto :goto_31

    :pswitch_a2
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move/from16 v23, v2

    goto :goto_31

    :pswitch_a9
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide/from16 v21, v2

    goto :goto_31

    :pswitch_b0
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide/from16 v19, v2

    goto/16 :goto_31

    :pswitch_b8
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide/from16 v17, v2

    goto/16 :goto_31

    :pswitch_c0
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_31

    :pswitch_c8
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v15, v2

    goto/16 :goto_31

    :pswitch_cf
    invoke-static {v0, v2}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v2

    move-wide v13, v2

    goto/16 :goto_31

    :pswitch_d6
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v12, v2

    goto/16 :goto_31

    :pswitch_dd
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v10, v2

    goto/16 :goto_31

    :pswitch_e4
    sget-object v3, Lcom/google/android/gms/cast/MediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v2, v3}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaInfo;

    move-object v9, v2

    goto/16 :goto_31

    :cond_ef
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v8, Lcom/google/android/gms/cast/MediaStatus;

    invoke-direct/range {v8 .. v34}, Lcom/google/android/gms/cast/MediaStatus;-><init>(Lcom/google/android/gms/cast/MediaInfo;JIDIIJJDZ[JIILjava/lang/String;ILjava/util/ArrayList;ZLcom/google/android/gms/cast/AdBreakStatus;Lcom/google/android/gms/cast/VideoInfo;Lcom/google/android/gms/cast/MediaLiveSeekableRange;Lcom/google/android/gms/cast/MediaQueueData;)V

    return-object v8

    :pswitch_data_f8
    .packed-switch 0x2
        :pswitch_e4
        :pswitch_dd
        :pswitch_d6
        :pswitch_cf
        :pswitch_c8
        :pswitch_c0
        :pswitch_b8
        :pswitch_b0
        :pswitch_a9
        :pswitch_a2
        :pswitch_9b
        :pswitch_94
        :pswitch_8d
        :pswitch_86
        :pswitch_7f
        :pswitch_76
        :pswitch_6f
        :pswitch_64
        :pswitch_59
        :pswitch_4e
        :pswitch_43
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaStatus;

    return-object p1
.end method
