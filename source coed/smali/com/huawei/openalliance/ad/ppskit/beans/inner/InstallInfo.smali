###### Class com.huawei.openalliance.ad.ppskit.beans.inner.InstallInfo (com.huawei.openalliance.ad.ppskit.beans.inner.InstallInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;
.super Ljava/lang/Object;


# instance fields
.field private callback:Lcom/huawei/openalliance/ad/ppskit/rn;

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/rn;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->path:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->callback:Lcom/huawei/openalliance/ad/ppskit/rn;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->path:Ljava/lang/String;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/rn;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->callback:Lcom/huawei/openalliance/ad/ppskit/rn;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->path:Ljava/lang/String;

    return-void
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/rn;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InstallInfo;->callback:Lcom/huawei/openalliance/ad/ppskit/rn;

    return-object v0
.end method
