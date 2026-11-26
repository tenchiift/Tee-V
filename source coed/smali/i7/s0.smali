###### Class i7.s0 (i7.s0)
.class public final Li7/s0;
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

    const/4 v4, 0x0

    move-object v14, v4

    move-object/from16 v17, v14

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_17
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_77

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_80

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_17

    :pswitch_29
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v2

    goto :goto_17

    :pswitch_30
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v16, v2

    goto :goto_17

    :pswitch_37
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v15, v2

    goto :goto_17

    :pswitch_3d
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    goto :goto_17

    :pswitch_43
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v13, v2

    goto :goto_17

    :pswitch_49
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v12, v2

    goto :goto_17

    :pswitch_4f
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v11, v2

    goto :goto_17

    :pswitch_55
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v10, v2

    goto :goto_17

    :pswitch_5b
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v9, v2

    goto :goto_17

    :pswitch_61
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v8, v2

    goto :goto_17

    :pswitch_67
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v7, v2

    goto :goto_17

    :pswitch_6d
    const/4 v3, 0x4

    invoke-static {v0, v2, v3}, Lu7/a;->s(Landroid/os/Parcel;II)V

    invoke-virtual {v0}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    move v6, v2

    goto :goto_17

    :cond_77
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v5, Lcom/google/android/gms/cast/TextTrackStyle;

    invoke-direct/range {v5 .. v17}, Lcom/google/android/gms/cast/TextTrackStyle;-><init>(FIIIIIIILjava/lang/String;IILjava/lang/String;)V

    return-object v5

    :pswitch_data_80
    .packed-switch 0x2
        :pswitch_6d
        :pswitch_67
        :pswitch_61
        :pswitch_5b
        :pswitch_55
        :pswitch_4f
        :pswitch_49
        :pswitch_43
        :pswitch_3d
        :pswitch_37
        :pswitch_30
        :pswitch_29
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/TextTrackStyle;

    return-object p1
.end method
