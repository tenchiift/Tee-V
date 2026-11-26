###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.ComplianceInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.ComplianceInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ComplianceInfo;
.super Ljava/lang/Object;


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
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ComplianceInfo;->value:Ljava/lang/String;

    return-object v0
.end method
