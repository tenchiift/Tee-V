###### Class com.huawei.openalliance.ad.ppskit.utils.bp (com.huawei.openalliance.ad.ppskit.utils.bp)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bp;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)Z
    .registers 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/lang/Integer;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x3

    if-ne p0, v1, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    return v0
.end method

.method public static b(I)Z
    .registers 2

    const/4 v0, 0x3

    if-eq v0, p0, :cond_12

    const/16 v0, 0x9

    if-eq v0, p0, :cond_12

    const/16 v0, 0x8

    if-eq v0, p0, :cond_12

    const/16 v0, 0xd

    if-ne v0, p0, :cond_10

    goto :goto_12

    :cond_10
    const/4 p0, 0x0

    return p0

    :cond_12
    :goto_12
    const/4 p0, 0x1

    return p0
.end method
