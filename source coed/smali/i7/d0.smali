###### Class i7.d0 (i7.d0)
.class public final Li7/d0;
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

    move-object v3, v2

    move-object v4, v3

    const/4 v2, 0x0

    :goto_9
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v0, :cond_3c

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_37

    const/4 v7, 0x3

    if-eq v6, v7, :cond_32

    const/4 v7, 0x4

    if-eq v6, v7, :cond_2d

    const/4 v7, 0x5

    if-eq v6, v7, :cond_24

    invoke-static {p1, v5}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_9

    :cond_24
    sget-object v4, Lcom/google/android/gms/cast/CredentialsData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v5, v4}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/cast/CredentialsData;

    goto :goto_9

    :cond_2d
    invoke-static {p1, v5}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v2

    goto :goto_9

    :cond_32
    invoke-static {p1, v5}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_37
    invoke-static {p1, v5}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    goto :goto_9

    :cond_3c
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/LaunchOptions;

    invoke-direct {p1, v1, v3, v2, v4}, Lcom/google/android/gms/cast/LaunchOptions;-><init>(ZLjava/lang/String;ZLcom/google/android/gms/cast/CredentialsData;)V

    return-object p1
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/LaunchOptions;

    return-object p1
.end method
