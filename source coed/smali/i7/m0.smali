###### Class i7.m0 (i7.m0)
.class public final Li7/m0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 15

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-object v2, v1

    move-object v5, v2

    move-wide v9, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v5

    move-object v4, v3

    :goto_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v11

    if-ge v11, v0, :cond_55

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v11

    int-to-char v12, v11

    packed-switch v12, :pswitch_data_70

    invoke-static {p1, v11}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_10

    :pswitch_22
    invoke-static {p1, v11}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v9

    goto :goto_10

    :pswitch_27
    invoke-static {p1, v11}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v8

    goto :goto_10

    :pswitch_2c
    sget-object v5, Lcom/google/android/gms/cast/MediaQueueItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v11, v5}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v5

    goto :goto_10

    :pswitch_33
    invoke-static {p1, v11}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v7

    goto :goto_10

    :pswitch_38
    sget-object v4, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v11, v4}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    goto :goto_10

    :pswitch_41
    invoke-static {p1, v11}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_10

    :pswitch_46
    invoke-static {p1, v11}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_10

    :pswitch_4b
    invoke-static {p1, v11}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_10

    :pswitch_50
    invoke-static {p1, v11}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_10

    :cond_55
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/MediaQueueData;

    invoke-direct {p1}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iput-object v2, p1, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    iput v6, p1, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    iput-object v3, p1, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iput-object v4, p1, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    iput v7, p1, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    iput-object v5, p1, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iput v8, p1, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    iput-wide v9, p1, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    return-object p1

    :pswitch_data_70
    .packed-switch 0x2
        :pswitch_50
        :pswitch_4b
        :pswitch_46
        :pswitch_41
        :pswitch_38
        :pswitch_33
        :pswitch_2c
        :pswitch_27
        :pswitch_22
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaQueueData;

    return-object p1
.end method
