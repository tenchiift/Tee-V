###### Class com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiInstallConfig (com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiInstallConfig)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;
.super Ljava/lang/Object;


# instance fields
.field private biw:Ljava/lang/String;

.field private ciw:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;->ciw:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;->ciw:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;->biw:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;->biw:Ljava/lang/String;

    return-void
.end method
