###### Class com.huawei.openalliance.ad.ppskit.up (com.huawei.openalliance.ad.ppskit.up)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/up;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)I
    .registers 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_3e

    goto :goto_36

    :sswitch_16
    const-string v0, "exception"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_36

    :cond_1f
    const/4 v4, 0x2

    goto :goto_36

    :sswitch_21
    const-string v0, "click"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a

    goto :goto_36

    :cond_2a
    const/4 v4, 0x1

    goto :goto_36

    :sswitch_2c
    const-string v0, "imp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_36

    :cond_35
    const/4 v4, 0x0

    :goto_36
    packed-switch v4, :pswitch_data_4c

    return v1

    :pswitch_3a
    const/4 p0, 0x4

    return p0

    :pswitch_3c
    return v2

    :pswitch_3d
    return v3

    :sswitch_data_3e
    .sparse-switch
        0x197cc -> :sswitch_2c
        0x5a5c588 -> :sswitch_21
        0x584fd04f -> :sswitch_16
    .end sparse-switch

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_3c
        :pswitch_3a
    .end packed-switch
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;I)Lcom/huawei/openalliance/ad/ppskit/uq;
    .registers 4

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1b

    const/4 v0, 0x2

    if-eq p2, v0, :cond_15

    const/4 v0, 0x4

    if-eq p2, v0, :cond_f

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ut;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ut;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    return-object p2

    :cond_f
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/um;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/um;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    return-object p2

    :cond_15
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uo;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uo;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    return-object p2

    :cond_1b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ur;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ur;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    return-object p2
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;
    .registers 3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Ljava/lang/String;)I

    move-result p2

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;I)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p0

    return-object p0
.end method
