###### Class com.huawei.hms.ads.nativead.c (com.huawei.hms.ads.nativead.c)
.class public Lcom/huawei/hms/ads/nativead/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/VideoOperator;


# instance fields
.field private B:Z

.field private Code:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

.field private I:Lcom/huawei/hms/ads/bx;

.field private V:Lcom/huawei/hms/ads/nativead/b;

.field private Z:Lcom/huawei/hms/ads/nativead/MediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bx;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/c;->I:Lcom/huawei/hms/ads/bx;

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Lcom/huawei/hms/ads/bx;->Z()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    :cond_10
    return-void
.end method


# virtual methods
.method public Code()Lcom/huawei/hms/ads/nativead/MediaContent;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getMediaContent()Lcom/huawei/hms/ads/nativead/MediaContent;

    move-result-object v0

    return-object v0

    :cond_11
    return-object v1
.end method

.method public final Code(Lcom/huawei/hms/ads/nativead/MediaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/c;->Z:Lcom/huawei/hms/ads/nativead/MediaView;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/MediaView;->getMediaViewAdapter()Lcom/huawei/hms/ads/nativead/b;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/c;->Code:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    if-eqz p1, :cond_f

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/nativead/c;->setVideoLifecycleListener(Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V

    :cond_f
    return-void
.end method

.method public getAspectRatio()F
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->I:Lcom/huawei/hms/ads/bx;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bx;->I()F

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public getVideoLifecycleListener()Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->Code:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    return-object v0
.end method

.method public hasVideo()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->I:Lcom/huawei/hms/ads/bx;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bx;->Code()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public isClickToFullScreenEnabled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isCustomizeOperateEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    return v0
.end method

.method public isMuted()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->I:Lcom/huawei/hms/ads/bx;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bx;->V()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public mute(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    if-eqz v0, :cond_19

    iget-boolean v1, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    if-eqz v1, :cond_19

    if-eqz p1, :cond_12

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->C()V

    return-void

    :cond_12
    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F()V

    :cond_19
    return-void
.end method

.method public pause()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L()V

    :cond_f
    return-void
.end method

.method public play()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D()V

    :cond_f
    return-void
.end method

.method public final setVideoLifecycleListener(Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/c;->Code:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/nativead/b;->Code(Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V

    :cond_9
    return-void
.end method

.method public stop()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/c;->B:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/c;->V:Lcom/huawei/hms/ads/nativead/b;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->I()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S()V

    :cond_f
    return-void
.end method
