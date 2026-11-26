###### Class com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport (com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;
.super Ljava/lang/Object;


# instance fields
.field private adData:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field private analysisType:Ljava/lang/String;

.field private apiVer:I

.field private appPkgName:Ljava/lang/String;

.field private appSdkVersion:Ljava/lang/String;

.field private contentId:Ljava/lang/String;

.field private duration:J

.field private errorCode:I

.field private expireTime:J

.field private extra:I

.field private extraStr1:Ljava/lang/String;

.field private extraStr2:Ljava/lang/String;

.field private extraStr3:Ljava/lang/String;

.field private extraTime1:J

.field private slotId:Ljava/lang/String;

.field private templateId:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->url:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->errorCode:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->expireTime:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->adData:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->url:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->errorCode:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extra:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->duration:J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->analysisType:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extra:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->apiVer:I

    return-void
.end method

.method public c(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraTime1:J

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr1:Ljava/lang/String;

    return-void
.end method

.method public d()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->adData:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr2:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->analysisType:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr3:Ljava/lang/String;

    return-void
.end method

.method public f()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->expireTime:J

    return-wide v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->contentId:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr1:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->appPkgName:Ljava/lang/String;

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr2:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->appSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraStr3:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->templateId:Ljava/lang/String;

    return-void
.end method

.method public j()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->duration:J

    return-wide v0
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->slotId:Ljava/lang/String;

    return-void
.end method

.method public k()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->extraTime1:J

    return-wide v0
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->appPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->appSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->apiVer:I

    return v0
.end method
