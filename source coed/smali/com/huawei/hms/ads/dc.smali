###### Class com.huawei.hms.ads.dc (com.huawei.hms.ads.dc)
.class public abstract Lcom/huawei/hms/ads/dc;
.super Ljava/lang/Object;


# instance fields
.field private Code:Lcom/huawei/hms/ads/dc;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/dc;->Code:Lcom/huawei/hms/ads/dc;

    return-void
.end method


# virtual methods
.method public abstract Code()Z
.end method

.method public V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/dc;->Code:Lcom/huawei/hms/ads/dc;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dc;->Code()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method
