###### Class k7.g (k7.g)
.class public final Lk7/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 42

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v7, v2

    move-object v8, v7

    move-object v11, v8

    move-object/from16 v39, v11

    move-wide v9, v3

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    :goto_42
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_13d

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_146

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_42

    :pswitch_54
    invoke-static {v0, v2}, Lu7/a;->l(Landroid/os/Parcel;I)Landroid/os/IBinder;

    move-result-object v2

    move-object/from16 v39, v2

    goto :goto_42

    :pswitch_5b
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v38, v2

    goto :goto_42

    :pswitch_62
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v37, v2

    goto :goto_42

    :pswitch_69
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v36, v2

    goto :goto_42

    :pswitch_70
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v35, v2

    goto :goto_42

    :pswitch_77
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v34, v2

    goto :goto_42

    :pswitch_7e
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v33, v2

    goto :goto_42

    :pswitch_85
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v32, v2

    goto :goto_42

    :pswitch_8c
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v31, v2

    goto :goto_42

    :pswitch_93
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v30, v2

    goto :goto_42

    :pswitch_9a
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v29, v2

    goto :goto_42

    :pswitch_a1
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v28, v2

    goto :goto_42

    :pswitch_a8
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v27, v2

    goto :goto_42

    :pswitch_af
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v26, v2

    goto :goto_42

    :pswitch_b6
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v25, v2

    goto :goto_42

    :pswitch_bd
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v24, v2

    goto/16 :goto_42

    :pswitch_c5
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v23, v2

    goto/16 :goto_42

    :pswitch_cd
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v22, v2

    goto/16 :goto_42

    :pswitch_d5
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v21, v2

    goto/16 :goto_42

    :pswitch_dd
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v20, v2

    goto/16 :goto_42

    :pswitch_e5
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v19, v2

    goto/16 :goto_42

    :pswitch_ed
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v18, v2

    goto/16 :goto_42

    :pswitch_f5
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v17, v2

    goto/16 :goto_42

    :pswitch_fd
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_42

    :pswitch_105
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v15, v2

    goto/16 :goto_42

    :pswitch_10c
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v14, v2

    goto/16 :goto_42

    :pswitch_113
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v13, v2

    goto/16 :goto_42

    :pswitch_11a
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v12, v2

    goto/16 :goto_42

    :pswitch_121
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object v11, v2

    goto/16 :goto_42

    :pswitch_128
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v9, v2

    goto/16 :goto_42

    :pswitch_12f
    invoke-static {v0, v2}, Lu7/a;->b(Landroid/os/Parcel;I)[I

    move-result-object v2

    move-object v8, v2

    goto/16 :goto_42

    :pswitch_136
    invoke-static {v0, v2}, Lu7/a;->f(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    move-result-object v2

    move-object v7, v2

    goto/16 :goto_42

    :cond_13d
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v6, Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    invoke-direct/range {v6 .. v39}, Lcom/google/android/gms/cast/framework/media/NotificationOptions;-><init>(Ljava/util/List;[IJLjava/lang/String;IIIIIIIIIIIIIIIIIIIIIIIIIIILandroid/os/IBinder;)V

    return-object v6

    :pswitch_data_146
    .packed-switch 0x2
        :pswitch_136
        :pswitch_12f
        :pswitch_128
        :pswitch_121
        :pswitch_11a
        :pswitch_113
        :pswitch_10c
        :pswitch_105
        :pswitch_fd
        :pswitch_f5
        :pswitch_ed
        :pswitch_e5
        :pswitch_dd
        :pswitch_d5
        :pswitch_cd
        :pswitch_c5
        :pswitch_bd
        :pswitch_b6
        :pswitch_af
        :pswitch_a8
        :pswitch_a1
        :pswitch_9a
        :pswitch_93
        :pswitch_8c
        :pswitch_85
        :pswitch_7e
        :pswitch_77
        :pswitch_70
        :pswitch_69
        :pswitch_62
        :pswitch_5b
        :pswitch_54
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    return-object p1
.end method
