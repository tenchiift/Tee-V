###### Class com.huawei.hms.ads.ic (com.huawei.hms.ads.ic)
.class public Lcom/huawei/hms/ads/ic;
.super Lcom/huawei/hms/ads/io;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/io;-><init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/io;->I()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/io;->Z()V

    return-void
.end method
