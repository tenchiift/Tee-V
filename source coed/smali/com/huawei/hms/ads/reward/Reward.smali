###### Class com.huawei.hms.ads.reward.Reward (com.huawei.hms.ads.reward.Reward)
.class public interface abstract Lcom/huawei/hms/ads/reward/Reward;
.super Ljava/lang/Object;


# static fields
.field public static final DEFAULT:Lcom/huawei/hms/ads/reward/Reward;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/hms/ads/cb;

    invoke-direct {v0}, Lcom/huawei/hms/ads/cb;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/reward/Reward;->DEFAULT:Lcom/huawei/hms/ads/reward/Reward;

    return-void
.end method


# virtual methods
.method public abstract getAmount()I
.end method

.method public abstract getName()Ljava/lang/String;
.end method
