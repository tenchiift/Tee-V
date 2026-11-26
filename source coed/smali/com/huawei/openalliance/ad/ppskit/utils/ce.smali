###### Class com.huawei.openalliance.ad.ppskit.utils.ce (com.huawei.openalliance.ad.ppskit.utils.ce)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ce;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/hms/network/httpclient/HttpClient$Builder;
    .registers 1

    new-instance v0, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;-><init>()V

    return-object v0
.end method
