###### Class com.huawei.hms.ads.cb (com.huawei.hms.ads.cb)
.class public Lcom/huawei/hms/ads/cb;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/reward/Reward;


# instance fields
.field private Code:Ljava/lang/String;

.field private V:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->Code()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/cb;->Code:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->V()I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/cb;->V:I

    :cond_11
    return-void
.end method


# virtual methods
.method public getAmount()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/cb;->V:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cb;->Code:Ljava/lang/String;

    return-object v0
.end method
