###### Class i7.l0 (i7.l0)
.class public final Li7/l0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 12

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move-object v3, v2

    move-object v4, v3

    :goto_b
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v0, :cond_46

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x2

    if-eq v8, v9, :cond_41

    const/4 v9, 0x3

    if-eq v8, v9, :cond_3c

    const/4 v9, 0x4

    if-eq v8, v9, :cond_35

    const/4 v9, 0x5

    if-eq v8, v9, :cond_2e

    const/4 v9, 0x6

    if-eq v8, v9, :cond_29

    invoke-static {p1, v7}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_b

    :cond_29
    invoke-static {p1, v7}, Lu7/a;->k(Landroid/os/Parcel;I)D

    move-result-wide v5

    goto :goto_b

    :cond_2e
    sget-object v4, Lcom/google/android/gms/common/images/WebImage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v7, v4}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v4

    goto :goto_b

    :cond_35
    sget-object v3, Lcom/google/android/gms/cast/MediaMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v7, v3}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_b

    :cond_3c
    invoke-static {p1, v7}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_41
    invoke-static {p1, v7}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v1

    goto :goto_b

    :cond_46
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    invoke-direct {p1}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput v1, p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    iput-object v2, p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->b:Ljava/lang/String;

    iput-object v3, p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->c:Ljava/util/List;

    iput-object v4, p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->d:Ljava/util/List;

    iput-wide v5, p1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    return-object p1
.end method
