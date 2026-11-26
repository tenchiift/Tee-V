###### Class i7.e0 (i7.e0)
.class public final Li7/e0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 13

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-object v5, v1

    move-object v8, v5

    move-object v9, v8

    move-wide v6, v2

    move-object v2, v9

    :goto_c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v0, :cond_54

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    const/4 v10, 0x2

    if-eq v4, v10, :cond_4f

    const/4 v10, 0x3

    if-eq v4, v10, :cond_49

    const/4 v10, 0x4

    if-eq v4, v10, :cond_34

    const/4 v10, 0x5

    if-eq v4, v10, :cond_2f

    const/4 v10, 0x6

    if-eq v4, v10, :cond_2a

    invoke-static {p1, v3}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_c

    :cond_2a
    invoke-static {p1, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_2f
    invoke-static {p1, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_c

    :cond_34
    invoke-static {p1, v3}, Lu7/a;->o(Landroid/os/Parcel;I)I

    move-result v3

    if-nez v3, :cond_3c

    move-object v8, v1

    goto :goto_c

    :cond_3c
    invoke-static {p1, v3}, Lu7/a;->r(Landroid/os/Parcel;I)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v8, v3

    goto :goto_c

    :cond_49
    invoke-static {p1, v3}, Lu7/a;->n(Landroid/os/Parcel;I)J

    move-result-wide v3

    move-wide v6, v3

    goto :goto_c

    :cond_4f
    invoke-static {p1, v3}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_c

    :cond_54
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance v4, Lcom/google/android/gms/cast/MediaError;

    sget-object p1, Lo7/a;->a:Ljava/util/regex/Pattern;

    if-nez v2, :cond_5f

    :catch_5d
    move-object v10, v1

    goto :goto_65

    :cond_5f
    :try_start_5f
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_64
    .catch Lorg/json/JSONException; {:try_start_5f .. :try_end_64} :catch_5d

    move-object v10, p1

    :goto_65
    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/cast/MediaError;-><init>(Ljava/lang/String;JLjava/lang/Integer;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-object v4
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/MediaError;

    return-object p1
.end method
