###### Class q7.m (q7.m)
.class public final Lq7/m;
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

    const-wide/16 v3, -0x1

    :goto_8
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v0, :cond_2f

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_2a

    const/4 v7, 0x2

    if-eq v6, v7, :cond_25

    const/4 v7, 0x3

    if-eq v6, v7, :cond_20

    invoke-static {p1, v5}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_8

    :cond_20
    invoke-static {p1, v5}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v3

    goto :goto_8

    :cond_25
    invoke-static {p1, v5}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v2

    goto :goto_8

    :cond_2a
    invoke-static {p1, v5}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_2f
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/common/Feature;

    invoke-direct {p1, v2, v3, v4, v1}, Lcom/google/android/gms/common/Feature;-><init>(IJLjava/lang/String;)V

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/common/Feature;

    return-object p1
.end method
