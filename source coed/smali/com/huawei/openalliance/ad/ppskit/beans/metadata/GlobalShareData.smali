###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData (com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;
.super Ljava/lang/Object;


# instance fields
.field private autoDownload:Z

.field private callPkgName:Ljava/lang/String;

.field private contentId:Ljava/lang/String;

.field private sdkVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->contentId:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->sdkVersion:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->callPkgName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->contentId:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->sdkVersion:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->callPkgName:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->autoDownload:Z

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->contentId:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->autoDownload:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->sdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->sdkVersion:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->callPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->callPkgName:Ljava/lang/String;

    return-void
.end method

.method public d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->autoDownload:Z

    return v0
.end method
