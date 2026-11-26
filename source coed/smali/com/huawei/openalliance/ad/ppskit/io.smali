###### Class com.huawei.openalliance.ad.ppskit.io (com.huawei.openalliance.ad.ppskit.io)
.class public Lcom/huawei/openalliance/ad/ppskit/io;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)I
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_26

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/16 v0, 0xc

    if-eq p0, v0, :cond_20

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x8

    if-eq p0, v0, :cond_17

    const/4 p0, 0x5

    return p0

    :cond_17
    const/16 p0, 0x3e7

    return p0

    :cond_1a
    const/16 p0, 0xf9f

    return p0

    :cond_1d
    const/16 p0, 0x1387

    return p0

    :cond_20
    const/16 p0, 0x7cf

    return p0

    :cond_23
    const/16 p0, 0xbb7

    return p0

    :cond_26
    const/16 p0, 0x1b57

    return p0
.end method
