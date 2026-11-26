###### Class i7.k (i7.k)
.class public final Li7/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 10

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_37

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x2

    const/4 v7, 0x4

    if-eq v5, v6, :cond_2f

    const/4 v6, 0x3

    if-eq v5, v6, :cond_27

    if-eq v5, v7, :cond_1f

    invoke-static {p1, v4}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_7

    :cond_1f
    invoke-static {p1, v4, v7}, Lu7/a;->s(Landroid/os/Parcel;II)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    goto :goto_7

    :cond_27
    invoke-static {p1, v4, v7}, Lu7/a;->s(Landroid/os/Parcel;II)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    goto :goto_7

    :cond_2f
    invoke-static {p1, v4, v7}, Lu7/a;->s(Landroid/os/Parcel;II)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    goto :goto_7

    :cond_37
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/zzap;

    invoke-direct {p1, v1, v2, v3}, Lcom/google/android/gms/cast/zzap;-><init>(FFF)V

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/zzap;

    return-object p1
.end method
