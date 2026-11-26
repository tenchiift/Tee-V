###### Class com.huawei.hms.ads.fd (com.huawei.hms.ads.fd)
.class public Lcom/huawei/hms/ads/fd;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/fc;
    .registers 2

    invoke-static {}, Lcom/huawei/hms/ads/ez;->Code()Lcom/huawei/hms/ads/fc;

    move-result-object v0

    invoke-static {}, Lcom/huawei/hms/ads/ew;->Code()Lcom/huawei/hms/ads/fc;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fc;)Lcom/huawei/hms/ads/fc;

    return-object v0
.end method
