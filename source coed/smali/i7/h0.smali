###### Class i7.h0 (i7.h0)
.class public final Li7/h0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v8, v2

    move-object v9, v8

    move-object v10, v9

    move-object v15, v10

    move-object/from16 v17, v15

    move-object/from16 v18, v17

    move-object/from16 v19, v18

    move-object/from16 v20, v19

    move-wide v11, v3

    move-wide/from16 v21, v11

    move-wide v13, v5

    move-object/from16 v3, v20

    :goto_1d
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v1, :cond_8e

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    packed-switch v5, :pswitch_data_a6

    invoke-static {v0, v4}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_1d

    :pswitch_2f
    invoke-static {v0, v4}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v4

    move-wide/from16 v21, v4

    goto :goto_1d

    :pswitch_36
    invoke-static {v0, v4}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v20

    goto :goto_1d

    :pswitch_3b
    invoke-static {v0, v4}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v19

    goto :goto_1d

    :pswitch_40
    invoke-static {v0, v4}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v18

    goto :goto_1d

    :pswitch_45
    invoke-static {v0, v4}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v17

    goto :goto_1d

    :pswitch_4a
    invoke-static {v0, v4}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1d

    :pswitch_4f
    invoke-static {v0, v4}, Lu7/a;->c(Landroid/os/Parcel;I)[J

    move-result-object v15

    goto :goto_1d

    :pswitch_54
    invoke-static {v0, v4}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v4

    move-wide v13, v4

    goto :goto_1d

    :pswitch_5a
    invoke-static {v0, v4}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v4

    move-wide v11, v4

    goto :goto_1d

    :pswitch_60
    invoke-static {v0, v4}, Lu7/a;->o(Landroid/os/Parcel;I)I

    move-result v4

    if-nez v4, :cond_68

    move-object v10, v2

    goto :goto_1d

    :cond_68
    invoke-static {v0, v4}, Lu7/a;->r(Landroid/os/Parcel;I)V

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_73

    const/4 v4, 0x1

    goto :goto_74

    :cond_73
    const/4 v4, 0x0

    :goto_74
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    move-object v10, v4

    goto :goto_1d

    :pswitch_7a
    sget-object v5, Lcom/google/android/gms/cast/MediaQueueData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v5}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/google/android/gms/cast/MediaQueueData;

    goto :goto_1d

    :pswitch_84
    sget-object v5, Lcom/google/android/gms/cast/MediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v5}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Lcom/google/android/gms/cast/MediaInfo;

    goto :goto_1d

    :cond_8e
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v7, Lcom/google/android/gms/cast/MediaLoadRequestData;

    sget-object v0, Lo7/a;->a:Ljava/util/regex/Pattern;

    if-nez v3, :cond_9a

    :catch_97
    move-object/from16 v16, v2

    goto :goto_a1

    :cond_9a
    :try_start_9a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9f
    .catch Lorg/json/JSONException; {:try_start_9a .. :try_end_9f} :catch_97

    move-object/from16 v16, v0

    :goto_a1
    invoke-direct/range {v7 .. v22}, Lcom/google/android/gms/cast/MediaLoadRequestData;-><init>(Lcom/google/android/gms/cast/MediaInfo;Lcom/google/android/gms/cast/MediaQueueData;Ljava/lang/Boolean;JD[JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v7

    nop

    :pswitch_data_a6
    .packed-switch 0x2
        :pswitch_84
        :pswitch_7a
        :pswitch_60
        :pswitch_5a
        :pswitch_54
        :pswitch_4f
        :pswitch_4a
        :pswitch_45
        :pswitch_40
        :pswitch_3b
        :pswitch_36
        :pswitch_2f
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaLoadRequestData;

    return-object p1
.end method
