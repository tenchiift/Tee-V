###### Class com.huawei.hms.ads.bx (com.huawei.hms.ads.bx)
.class public Lcom/huawei/hms/ads/bx;
.super Ljava/lang/Object;


# instance fields
.field private Code:Lcom/huawei/hms/ads/nativead/NativeAd;

.field private I:Lcom/huawei/openalliance/ad/inter/data/u;

.field private V:Lcom/huawei/hms/ads/VideoConfiguration;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/bx;->Code:Lcom/huawei/hms/ads/nativead/NativeAd;

    instance-of v0, p1, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_2b

    check-cast p1, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/g;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/bx;->I:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_2b

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object p1

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getVideoConfiguration()Lcom/huawei/hms/ads/VideoConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/bx;->V:Lcom/huawei/hms/ads/VideoConfiguration;

    :cond_2b
    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bx;->I:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public I()F
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bx;->I:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public V()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bx;->I:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_12

    const-string v1, "n"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public Z()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bx;->V:Lcom/huawei/hms/ads/VideoConfiguration;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoConfiguration;->isCustomizeOperateRequested()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method
