###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.PoiInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.PoiInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;
.super Ljava/lang/Object;


# instance fields
.field private admin:Ljava/lang/String;

.field private country:Ljava/lang/String;

.field private locality:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->country:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->country:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->admin:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->admin:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->locality:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PoiInfo;->locality:Ljava/lang/String;

    return-void
.end method
