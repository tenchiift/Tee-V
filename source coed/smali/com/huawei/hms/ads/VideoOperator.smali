###### Class com.huawei.hms.ads.VideoOperator (com.huawei.hms.ads.VideoOperator)
.class public interface abstract Lcom/huawei/hms/ads/VideoOperator;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;
    }
.end annotation


# virtual methods
.method public abstract getAspectRatio()F
.end method

.method public abstract getVideoLifecycleListener()Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;
.end method

.method public abstract hasVideo()Z
.end method

.method public abstract isClickToFullScreenEnabled()Z
.end method

.method public abstract isCustomizeOperateEnabled()Z
.end method

.method public abstract isMuted()Z
.end method

.method public abstract mute(Z)V
.end method

.method public abstract pause()V
.end method

.method public abstract play()V
.end method

.method public abstract setVideoLifecycleListener(Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V
.end method

.method public abstract stop()V
.end method

###### Class com.huawei.hms.ads.VideoOperator.VideoLifecycleListener (com.huawei.hms.ads.VideoOperator$VideoLifecycleListener)
.class public abstract Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/VideoOperator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "VideoLifecycleListener"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoEnd()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onVideoMute(Z)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onVideoPause()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onVideoPlay()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onVideoStart()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method
