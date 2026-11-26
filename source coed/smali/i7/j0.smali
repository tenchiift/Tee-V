###### Class i7.j0 (i7.j0)
.class public final Li7/j0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 15

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move-wide v7, v5

    move-wide v11, v7

    move-object v9, v3

    move-object v10, v9

    :goto_c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_48

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_42

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3c

    const/4 v3, 0x4

    if-eq v2, v3, :cond_36

    const/4 v3, 0x5

    if-eq v2, v3, :cond_30

    const/4 v3, 0x6

    if-eq v2, v3, :cond_2a

    invoke-static {p1, v1}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_c

    :cond_2a
    invoke-static {p1, v1}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v11, v1

    goto :goto_c

    :cond_30
    invoke-static {p1, v1}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    goto :goto_c

    :cond_36
    invoke-static {p1, v1}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    move-object v9, v1

    goto :goto_c

    :cond_3c
    invoke-static {p1, v1}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v7, v1

    goto :goto_c

    :cond_42
    invoke-static {p1, v1}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v5, v1

    goto :goto_c

    :cond_48
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v4, Lcom/google/android/gms/cast/AdBreakStatus;

    invoke-direct/range {v4 .. v12}, Lcom/google/android/gms/cast/AdBreakStatus;-><init>(JJLjava/lang/String;Ljava/lang/String;J)V

    return-object v4
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/AdBreakStatus;

    return-object p1
.end method
