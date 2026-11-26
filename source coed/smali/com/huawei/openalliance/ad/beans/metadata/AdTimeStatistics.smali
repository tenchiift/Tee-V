###### Class com.huawei.openalliance.ad.beans.metadata.AdTimeStatistics (com.huawei.openalliance.ad.beans.metadata.AdTimeStatistics)
.class public Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x4d30e57c29591991L


# instance fields
.field adInfoPrepEndTS:J

.field adLoadEndTS:J

.field adLoadStartTS:J

.field adNetReqEndTS:J

.field adNetReqStartTS:J

.field adPhyReqEndTS:J

.field adPhyReqStartTS:J

.field adRspParseEndTS:J

.field adRspParseStartTS:J

.field kitSdkIPCEndTS:J

.field kitSdkIPCStartTS:J

.field sdkKitIPCEndTS:J

.field sdkKitIPCStartTS:J

.field splashAdDownloadTS:J

.field splashAdMaterialLoadedTS:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adPhyReqEndTS:J

    return-wide v0
.end method

.method public B(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adPhyReqEndTS:J

    return-void
.end method

.method public C()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adNetReqStartTS:J

    return-wide v0
.end method

.method public C(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adNetReqStartTS:J

    return-void
.end method

.method public Code()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adLoadStartTS:J

    return-wide v0
.end method

.method public Code(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adLoadStartTS:J

    return-void
.end method

.method public D()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adRspParseEndTS:J

    return-wide v0
.end method

.method public D(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adRspParseEndTS:J

    return-void
.end method

.method public F()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adRspParseStartTS:J

    return-wide v0
.end method

.method public F(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adRspParseStartTS:J

    return-void
.end method

.method public I()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adInfoPrepEndTS:J

    return-wide v0
.end method

.method public I(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adInfoPrepEndTS:J

    return-void
.end method

.method public L()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->sdkKitIPCStartTS:J

    return-wide v0
.end method

.method public L(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->sdkKitIPCStartTS:J

    return-void
.end method

.method public S()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adNetReqEndTS:J

    return-wide v0
.end method

.method public S(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adNetReqEndTS:J

    return-void
.end method

.method public V()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adLoadEndTS:J

    return-wide v0
.end method

.method public V(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adLoadEndTS:J

    return-void
.end method

.method public Z()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adPhyReqStartTS:J

    return-wide v0
.end method

.method public Z(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->adPhyReqStartTS:J

    return-void
.end method

.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->sdkKitIPCEndTS:J

    return-wide v0
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->sdkKitIPCEndTS:J

    return-void
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->kitSdkIPCStartTS:J

    return-wide v0
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->kitSdkIPCStartTS:J

    return-void
.end method

.method public c()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->kitSdkIPCEndTS:J

    return-wide v0
.end method

.method public c(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->kitSdkIPCEndTS:J

    return-void
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->splashAdDownloadTS:J

    return-wide v0
.end method

.method public d(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->splashAdDownloadTS:J

    return-void
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->splashAdMaterialLoadedTS:J

    return-wide v0
.end method

.method public e(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->splashAdMaterialLoadedTS:J

    return-void
.end method
