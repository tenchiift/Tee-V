###### Class com.huawei.hms.ads.dd (com.huawei.hms.ads.dd)
.class public Lcom/huawei/hms/ads/dd;
.super Lcom/huawei/hms/ads/dc;


# instance fields
.field private Code:Lcom/huawei/hms/ads/ec;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/dc;-><init>()V

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/dd;->Code:Lcom/huawei/hms/ads/ec;

    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/hms/ads/dd;->Code:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->h()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-ltz v4, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    invoke-virtual {p0}, Lcom/huawei/hms/ads/dc;->V()Z

    move-result v0

    return v0
.end method
