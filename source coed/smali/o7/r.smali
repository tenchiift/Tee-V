###### Class o7.r (o7.r)
.class public final Lo7/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 7

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v0, :cond_1c

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    const/4 v4, 0x2

    if-eq v3, v4, :cond_17

    invoke-static {p1, v2}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_5

    :cond_17
    invoke-static {p1, v2}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_1c
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/internal/zza;

    invoke-direct {p1, v1}, Lcom/google/android/gms/cast/internal/zza;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/internal/zza;

    return-object p1
.end method
