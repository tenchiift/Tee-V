###### Class i7.q0 (i7.q0)
.class public final Li7/q0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 12

    invoke-static {p1}, Lu7/a;->q(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_b
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v8

    if-ge v8, v0, :cond_4a

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    int-to-char v9, v8

    packed-switch v9, :pswitch_data_62

    invoke-static {p1, v8}, Lu7/a;->p(Landroid/os/Parcel;I)V

    goto :goto_b

    :pswitch_1d
    invoke-static {p1, v8}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v7

    goto :goto_b

    :pswitch_22
    invoke-static {p1, v8}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_b

    :pswitch_27
    sget-object v5, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v8, v5}, Lu7/a;->d(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    goto :goto_b

    :pswitch_30
    invoke-static {p1, v8}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :pswitch_35
    invoke-static {p1, v8}, Lu7/a;->f(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_b

    :pswitch_3a
    sget-object v9, Lcom/google/android/gms/common/images/WebImage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v8, v9}, Lu7/a;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    goto :goto_b

    :pswitch_40
    invoke-static {p1, v8}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :pswitch_45
    invoke-static {p1, v8}, Lu7/a;->e(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_b

    :cond_4a
    invoke-static {p1, v0}, Lu7/a;->i(Landroid/os/Parcel;I)V

    new-instance p1, Lcom/google/android/gms/cast/ApplicationMetadata;

    invoke-direct {p1}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput-object v1, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->a:Ljava/lang/String;

    iput-object v2, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->b:Ljava/lang/String;

    iput-object v3, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->c:Ljava/util/ArrayList;

    iput-object v4, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->d:Ljava/lang/String;

    iput-object v5, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->e:Landroid/net/Uri;

    iput-object v6, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->f:Ljava/lang/String;

    iput-object v7, p1, Lcom/google/android/gms/cast/ApplicationMetadata;->g:Ljava/lang/String;

    return-object p1

    nop

    :pswitch_data_62
    .packed-switch 0x2
        :pswitch_45
        :pswitch_40
        :pswitch_3a
        :pswitch_35
        :pswitch_30
        :pswitch_27
        :pswitch_22
        :pswitch_1d
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/gms/cast/ApplicationMetadata;

    return-object p1
.end method
