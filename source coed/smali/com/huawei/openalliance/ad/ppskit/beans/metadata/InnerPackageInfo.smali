###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.InnerPackageInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.InnerPackageInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;
.super Ljava/lang/Object;


# instance fields
.field private packageName:Ljava/lang/String;

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->versionName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->versionName:Ljava/lang/String;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    return v1
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method
