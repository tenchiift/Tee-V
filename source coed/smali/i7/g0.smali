###### Class i7.g0 (i7.g0)
.class public final Li7/g0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 13

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move-wide v7, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_b
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_3e

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_38

    const/4 v3, 0x3

    if-eq v2, v3, :cond_32

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2c

    const/4 v3, 0x5

    if-eq v2, v3, :cond_26

    invoke-static {p1, v1}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_b

    :cond_26
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v10, v1

    goto :goto_b

    :cond_2c
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v9, v1

    goto :goto_b

    :cond_32
    invoke-static {p1, v1}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v7, v1

    goto :goto_b

    :cond_38
    invoke-static {p1, v1}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v5, v1

    goto :goto_b

    :cond_3e
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v4, Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/cast/MediaLiveSeekableRange;-><init>(JJZZ)V

    return-object v4
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    return-object p1
.end method
