###### Class t7.t (t7.t)
.class public final Lt7/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p1

    invoke-static {v0}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-wide v11, v3

    move-wide v13, v11

    move-object v15, v5

    move-object/from16 v16, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v17, 0x0

    const/16 v18, -0x1

    :goto_17
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v1, :cond_62

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    packed-switch v3, :pswitch_data_6c

    invoke-static {v0, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_17

    :pswitch_29
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v18, v2

    goto :goto_17

    :pswitch_30
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move/from16 v17, v2

    goto :goto_17

    :pswitch_37
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v16, v2

    goto :goto_17

    :pswitch_3e
    invoke-static {v0, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    goto :goto_17

    :pswitch_44
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v13, v2

    goto :goto_17

    :pswitch_4a
    invoke-static {v0, v2}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v2

    move-wide v11, v2

    goto :goto_17

    :pswitch_50
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v10, v2

    goto :goto_17

    :pswitch_56
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v9, v2

    goto :goto_17

    :pswitch_5c
    invoke-static {v0, v2}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    move v8, v2

    goto :goto_17

    :cond_62
    invoke-static {v0, v1}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v7, Lcom/google/android/gms/common/internal/MethodInvocation;

    invoke-direct/range {v7 .. v18}, Lcom/google/android/gms/common/internal/MethodInvocation;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    return-object v7

    nop

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_56
        :pswitch_50
        :pswitch_4a
        :pswitch_44
        :pswitch_3e
        :pswitch_37
        :pswitch_30
        :pswitch_29
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/common/internal/MethodInvocation;

    return-object p1
.end method
