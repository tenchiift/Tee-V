###### Class com.huawei.hms.ads.ci (com.huawei.hms.ads.ci)
.class public Lcom/huawei/hms/ads/ci;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(I)I
    .registers 2

    const/4 v0, -0x4

    if-eq p0, v0, :cond_59

    const/16 v0, 0x324

    if-ne p0, v0, :cond_8

    goto :goto_59

    :cond_8
    const/4 v0, -0x1

    if-eq p0, v0, :cond_57

    const/4 v0, -0x2

    if-ne p0, v0, :cond_f

    goto :goto_57

    :cond_f
    const/16 v0, 0xcc

    if-eq p0, v0, :cond_55

    const/16 v0, 0x2bc

    if-eq p0, v0, :cond_55

    const/16 v0, 0x320

    if-eq p0, v0, :cond_55

    const/16 v0, 0x384

    if-eq p0, v0, :cond_55

    const/4 v0, -0x3

    if-eq p0, v0, :cond_55

    const/16 v0, 0x1f2

    if-eq p0, v0, :cond_55

    const/16 v0, 0x1ee

    if-ne p0, v0, :cond_2b

    goto :goto_55

    :cond_2b
    const/16 v0, 0x3e9

    if-ne p0, v0, :cond_31

    const/4 p0, 0x5

    return p0

    :cond_31
    const/16 v0, 0x2bd

    if-eq p0, v0, :cond_53

    const/16 v0, 0x321

    if-eq p0, v0, :cond_53

    const/16 v0, 0x385

    if-ne p0, v0, :cond_3e

    goto :goto_53

    :cond_3e
    const/16 v0, 0x2c0

    if-ne p0, v0, :cond_44

    const/4 p0, 0x6

    return p0

    :cond_44
    const/16 v0, 0x2c1

    if-ne p0, v0, :cond_4a

    const/4 p0, 0x7

    return p0

    :cond_4a
    const/16 v0, 0x2c2

    if-ne p0, v0, :cond_51

    const/16 p0, 0x8

    return p0

    :cond_51
    const/4 p0, 0x0

    return p0

    :cond_53
    :goto_53
    const/4 p0, 0x4

    return p0

    :cond_55
    :goto_55
    const/4 p0, 0x3

    return p0

    :cond_57
    :goto_57
    const/4 p0, 0x2

    return p0

    :cond_59
    :goto_59
    const/4 p0, 0x1

    return p0
.end method
