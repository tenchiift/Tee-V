###### Class t7.c0 (t7.c0)
.class public final Lt7/c0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 11

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_a
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_46

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v8, 0x1

    if-eq v2, v8, :cond_40

    const/4 v8, 0x2

    if-eq v2, v8, :cond_3a

    const/4 v8, 0x3

    if-eq v2, v8, :cond_34

    const/4 v8, 0x4

    if-eq v2, v8, :cond_2e

    const/4 v8, 0x5

    if-eq v2, v8, :cond_28

    invoke-static {p1, v1}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_a

    :cond_28
    invoke-static {p1, v1}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v1

    move v7, v1

    goto :goto_a

    :cond_2e
    invoke-static {p1, v1}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v1

    move v6, v1

    goto :goto_a

    :cond_34
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v5, v1

    goto :goto_a

    :cond_3a
    invoke-static {p1, v1}, Lu7/a;->j(Landroid/os/Parcel;I)Z

    move-result v1

    move v4, v1

    goto :goto_a

    :cond_40
    invoke-static {p1, v1}, Lu7/a;->m(Landroid/os/Parcel;I)I

    move-result v1

    move v3, v1

    goto :goto_a

    :cond_46
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v2, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    invoke-direct/range {v2 .. v7}, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;-><init>(IZZII)V

    return-object v2
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    return-object p1
.end method
