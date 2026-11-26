###### Class i7.p0 (i7.p0)
.class public final Li7/p0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-wide v7, v2

    move-object v2, v5

    move-object v10, v2

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v15, v13

    const/4 v9, 0x0

    const/4 v14, 0x0

    :goto_13
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v1, :cond_55

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_6c

    invoke-static {v0, v3}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_13

    :pswitch_25
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_13

    :pswitch_2a
    invoke-static {v0, v3}, Lu7/a;->f(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    move-result-object v15

    goto :goto_13

    :pswitch_2f
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move v14, v3

    goto :goto_13

    :pswitch_35
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v13

    goto :goto_13

    :pswitch_3a
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v12

    goto :goto_13

    :pswitch_3f
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v11

    goto :goto_13

    :pswitch_44
    invoke-static {v0, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_13

    :pswitch_49
    invoke-static {v0, v3}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v3

    move v9, v3

    goto :goto_13

    :pswitch_4f
    invoke-static {v0, v3}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v3

    move-wide v7, v3

    goto :goto_13

    :cond_55
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v6, Lcom/google/android/gms/cast/MediaTrack;

    sget-object v0, Lo7/a;->a:Ljava/util/regex/Pattern;

    if-nez v2, :cond_61

    :catch_5e
    move-object/from16 v16, v5

    goto :goto_68

    :cond_61
    :try_start_61
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_66
    .catch Lorg/json/JSONException; {:try_start_61 .. :try_end_66} :catch_5e

    move-object/from16 v16, v0

    :goto_68
    invoke-direct/range {v6 .. v16}, Lcom/google/android/gms/cast/MediaTrack;-><init>(JILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/json/JSONObject;)V

    return-object v6

    :pswitch_data_6c
    .packed-switch 0x2
        :pswitch_4f
        :pswitch_49
        :pswitch_44
        :pswitch_3f
        :pswitch_3a
        :pswitch_35
        :pswitch_2f
        :pswitch_2a
        :pswitch_25
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaTrack;

    return-object p1
.end method
