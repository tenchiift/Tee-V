###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.GeoLocation (com.huawei.openalliance.ad.ppskit.beans.metadata.GeoLocation)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;
.super Ljava/lang/Object;


# instance fields
.field private address:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;

.field private clctSource:I

.field private clctTime:Ljava/lang/Long;

.field private lastfix:Ljava/lang/Integer;

.field private lat:Ljava/lang/Double;

.field private lon:Ljava/lang/Double;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lon:Ljava/lang/Double;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctSource:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->address:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;

    return-void
.end method

.method public a(Ljava/lang/Double;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lon:Ljava/lang/Double;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctTime:Ljava/lang/Long;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gtz v4, :cond_11

    goto :goto_2a

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctTime:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-float p1, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lastfix:Ljava/lang/Integer;

    :cond_2a
    :goto_2a
    return-void
.end method

.method public b()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lat:Ljava/lang/Double;

    return-object v0
.end method

.method public b(Ljava/lang/Double;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lat:Ljava/lang/Double;

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctTime:Ljava/lang/Long;

    return-void
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->lastfix:Ljava/lang/Integer;

    return-object v0
.end method

.method public d()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctTime:Ljava/lang/Long;

    return-object v0
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->clctSource:I

    return v0
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->address:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;

    return-object v0
.end method
