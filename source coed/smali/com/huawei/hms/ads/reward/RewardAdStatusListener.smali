###### Class com.huawei.hms.ads.reward.RewardAdStatusListener (com.huawei.hms.ads.reward.RewardAdStatusListener)
.class public abstract Lcom/huawei/hms/ads/reward/RewardAdStatusListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/reward/RewardAdStatusListener$ErrorCode;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRewardAdClosed()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onRewardAdFailedToShow(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onRewardAdOpened()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onRewarded(Lcom/huawei/hms/ads/reward/Reward;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

###### Class com.huawei.hms.ads.reward.RewardAdStatusListener.ErrorCode (com.huawei.hms.ads.reward.RewardAdStatusListener$ErrorCode)
.class public interface abstract Lcom/huawei/hms/ads/reward/RewardAdStatusListener$ErrorCode;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/reward/RewardAdStatusListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ErrorCode"
.end annotation


# static fields
.field public static final BACKGROUND:I = 0x3

.field public static final INTERNAL:I = 0x0

.field public static final NOT_LOADED:I = 0x2

.field public static final REUSED:I = 0x1
