###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Options (com.huawei.openalliance.ad.ppskit.beans.metadata.Options)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;
.super Ljava/lang/Object;


# instance fields
.field private adRating:Ljava/lang/String;

.field private coppa:Ljava/lang/Integer;

.field private tfua:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->coppa:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->coppa:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->adRating:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->tfua:Ljava/lang/Integer;

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->tfua:Ljava/lang/Integer;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->adRating:Ljava/lang/String;

    return-object v0
.end method

.method public d()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->coppa:Ljava/lang/Integer;

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->tfua:Ljava/lang/Integer;

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->adRating:Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method
