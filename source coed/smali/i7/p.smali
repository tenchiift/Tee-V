###### Class i7.p (i7.p)
.class public final Li7/p;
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

    move-wide v10, v7

    move-object v9, v4

    move-object v13, v9

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_11
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_5c

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_66

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_11

    :pswitch_23
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move v15, v2

    goto :goto_11

    :pswitch_29
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move v14, v2

    goto :goto_11

    :pswitch_2f
    invoke-static {v0, v2}, Lu7/a;->o(Landroid/os/Parcel;I)I

    move-result v2

    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-nez v2, :cond_3b

    move-object v13, v4

    goto :goto_11

    :cond_3b
    invoke-virtual {v0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v5

    add-int/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v13, v5

    goto :goto_11

    :pswitch_45
    invoke-static {v0, v2}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    move v12, v2

    goto :goto_11

    :pswitch_4b
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v10, v2

    goto :goto_11

    :pswitch_51
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_11

    :pswitch_56
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v7, v2

    goto :goto_11

    :cond_5c
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v6, Lcom/google/android/gms/cast/AdBreakInfo;

    invoke-direct/range {v6 .. v15}, Lcom/google/android/gms/cast/AdBreakInfo;-><init>(JLjava/lang/String;JZ[Ljava/lang/String;ZZ)V

    return-object v6

    nop

    :pswitch_data_66
    .packed-switch 0x2
        :pswitch_56
        :pswitch_51
        :pswitch_4b
        :pswitch_45
        :pswitch_2f
        :pswitch_29
        :pswitch_23
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/AdBreakInfo;

    return-object p1
.end method
