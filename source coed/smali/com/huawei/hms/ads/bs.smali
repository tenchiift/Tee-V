###### Class com.huawei.hms.ads.bs (com.huawei.hms.ads.bs)
.class public abstract Lcom/huawei/hms/ads/bs;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(I)I
    .registers 3

    const/4 v0, -0x1

    if-eq p0, v0, :cond_51

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_4e

    const/16 v0, 0xcc

    if-eq p0, v0, :cond_4b

    const/16 v0, 0x1f0

    if-eq p0, v0, :cond_48

    const/16 v0, 0x1f2

    const/16 v1, 0x3e9

    if-eq p0, v0, :cond_47

    const/16 v0, 0x324

    if-eq p0, v0, :cond_47

    if-eq p0, v1, :cond_44

    const/16 v0, 0x44c

    if-eq p0, v0, :cond_4b

    const/16 v0, 0x2c0

    if-eq p0, v0, :cond_41

    const/16 v0, 0x2c1

    if-eq p0, v0, :cond_3e

    const/16 v0, 0x321

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x322

    if-eq p0, v0, :cond_38

    packed-switch p0, :pswitch_data_54

    packed-switch p0, :pswitch_data_5e

    const/16 p0, 0x3f2

    return p0

    :cond_38
    :pswitch_38
    const/16 p0, 0x3eb

    return p0

    :cond_3b
    :pswitch_3b
    const/16 p0, 0x3ec

    return p0

    :cond_3e
    const/16 p0, 0x3f1

    return p0

    :cond_41
    const/16 p0, 0x3f0

    return p0

    :cond_44
    const/16 p0, 0x3ea

    return p0

    :cond_47
    return v1

    :cond_48
    const/16 p0, 0x3ef

    return p0

    :cond_4b
    :pswitch_4b
    const/16 p0, 0x3ed

    return p0

    :cond_4e
    const/16 p0, 0x3e8

    return p0

    :cond_51
    const/16 p0, 0x3ee

    return p0

    :pswitch_data_54
    .packed-switch 0x2bc
        :pswitch_4b
        :pswitch_3b
        :pswitch_38
    .end packed-switch

    :pswitch_data_5e
    .packed-switch 0x384
        :pswitch_4b
        :pswitch_3b
        :pswitch_38
    .end packed-switch
.end method
