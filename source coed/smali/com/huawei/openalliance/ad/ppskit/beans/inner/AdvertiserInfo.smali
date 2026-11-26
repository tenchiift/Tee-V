###### Class com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo (com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1d0c98cL


# instance fields
.field private key:Ljava/lang/String;

.field private seq:Ljava/lang/Integer;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .registers 4

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->getSeq()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->getSeq()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le p1, v0, :cond_1b

    return v1

    :cond_1b
    const/4 p1, 0x1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    :cond_8
    instance-of v2, p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    if-nez v2, :cond_d

    return v1

    :cond_d
    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->seq:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->seq:Ljava/lang/Integer;

    if-nez v2, :cond_18

    if-eqz p1, :cond_1f

    return v1

    :cond_18
    invoke-virtual {v2, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f

    return v1

    :cond_1f
    return v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getSeq()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->seq:Ljava/lang/Integer;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->value:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->seq:Ljava/lang/Integer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->hashCode()I

    move-result v0

    goto :goto_a

    :cond_9
    const/4 v0, -0x1

    :goto_a
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method
