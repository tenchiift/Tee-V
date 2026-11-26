###### Class i7.y0 (i7.y0)
.class public final Li7/y0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v6, v2

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v12, v10

    move-object v15, v12

    move-object/from16 v16, v15

    move-object/from16 v18, v16

    move-object/from16 v19, v18

    move-object/from16 v20, v19

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/16 v17, 0x0

    const/16 v21, 0x0

    :goto_1f
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v1, :cond_9d

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_a6

    invoke-static {v0, v3}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_1f

    :pswitch_31
    invoke-static {v0, v3}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v3

    move/from16 v21, v3

    goto :goto_1f

    :pswitch_38
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v20

    goto :goto_1f

    :pswitch_3d
    invoke-static {v0, v3}, Lu7/a;->o(Landroid/os/Parcel;I)I

    move-result v3

    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-nez v3, :cond_4a

    move-object/from16 v19, v2

    goto :goto_1f

    :cond_4a
    invoke-virtual {v0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object/from16 v19, v5

    goto :goto_1f

    :pswitch_55
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v18

    goto :goto_1f

    :pswitch_5a
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move/from16 v17, v3

    goto :goto_1f

    :pswitch_61
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v16

    goto :goto_1f

    :pswitch_66
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v15

    goto :goto_1f

    :pswitch_6b
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move v14, v3

    goto :goto_1f

    :pswitch_71
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move v13, v3

    goto :goto_1f

    :pswitch_77
    sget-object v4, Lcom/google/android/gms/common/images/WebImage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v12

    goto :goto_1f

    :pswitch_7e
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move v11, v3

    goto :goto_1f

    :pswitch_84
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_1f

    :pswitch_89
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_1f

    :pswitch_8e
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1f

    :pswitch_93
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1f

    :pswitch_98
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_1f

    :cond_9d
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v5, Lcom/google/android/gms/cast/CastDevice;

    invoke-direct/range {v5 .. v21}, Lcom/google/android/gms/cast/CastDevice;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;[BLjava/lang/String;Z)V

    return-object v5

    :pswitch_data_a6
    .packed-switch 0x2
        :pswitch_98
        :pswitch_93
        :pswitch_8e
        :pswitch_89
        :pswitch_84
        :pswitch_7e
        :pswitch_77
        :pswitch_71
        :pswitch_6b
        :pswitch_66
        :pswitch_61
        :pswitch_5a
        :pswitch_55
        :pswitch_3d
        :pswitch_38
        :pswitch_31
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/CastDevice;

    return-object p1
.end method
