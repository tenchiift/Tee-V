###### Class com.huawei.hms.ads.reward.RewardVerifyConfig (com.huawei.hms.ads.reward.RewardVerifyConfig)
.class public Lcom/huawei/hms/ads/reward/RewardVerifyConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;
    }
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private V:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor <init>(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_11

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->Code:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->V(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->V:Ljava/lang/String;

    :cond_11
    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;Lcom/huawei/hms/ads/reward/RewardVerifyConfig$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;-><init>(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->Code:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->V:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.hms.ads.reward.RewardVerifyConfig.AnonymousClass1 (com.huawei.hms.ads.reward.RewardVerifyConfig$1)
.class synthetic Lcom/huawei/hms/ads/reward/RewardVerifyConfig$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.reward.RewardVerifyConfig.Builder (com.huawei.hms.ads.reward.RewardVerifyConfig$Builder)
.class public final Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/reward/RewardVerifyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private V:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->V:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/huawei/hms/ads/reward/RewardVerifyConfig;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;-><init>(Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;Lcom/huawei/hms/ads/reward/RewardVerifyConfig$1;)V

    return-object v0
.end method

.method public setData(Ljava/lang/String;)Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public setUserId(Ljava/lang/String;)Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->V:Ljava/lang/String;

    return-object p0
.end method
