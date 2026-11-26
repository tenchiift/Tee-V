###### Class com.huawei.hms.ads.nativead.b (com.huawei.hms.ads.nativead.b)
.class public Lcom/huawei/hms/ads/nativead/b;
.super Ljava/lang/Object;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/data/u;

.field private C:Lcom/huawei/openalliance/ad/inter/data/g;

.field private Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

.field private I:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

.field private S:Lcom/huawei/hms/ads/nativead/NativeAd;

.field private V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

.field private Z:Lcom/huawei/hms/ads/VideoConfiguration;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    iput-object p2, p0, Lcom/huawei/hms/ads/nativead/b;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->C:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->B:Lcom/huawei/openalliance/ad/inter/data/u;

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->C:Lcom/huawei/openalliance/ad/inter/data/g;

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_21

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->I:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getVideoConfiguration()Lcom/huawei/hms/ads/VideoConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->Z:Lcom/huawei/hms/ads/VideoConfiguration;

    :cond_21
    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/b;->S()Z

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_35

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    :goto_31
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_35
    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    goto :goto_31
.end method

.method private S()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->C:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->b()I

    move-result v0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_17

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->C:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->b()I

    move-result v0

    const/16 v1, 0x71

    if-ne v0, v1, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public B()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->C:Lcom/huawei/openalliance/ad/inter/data/g;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/b;->S()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    return-object v0

    :cond_f
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    return-object v0
.end method

.method public Code(Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    new-instance v1, Lcom/huawei/hms/ads/nativead/b$1;

    invoke-direct {v1, p0, p1}, Lcom/huawei/hms/ads/nativead/b$1;-><init>(Lcom/huawei/hms/ads/nativead/b;Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setVideoEventListener(Lcom/huawei/openalliance/ad/views/NativeVideoView$a;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b;->S:Lcom/huawei/hms/ads/nativead/NativeAd;

    instance-of v0, p1, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_f

    check-cast p1, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/b;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    :cond_f
    return-void
.end method

.method public I()Lcom/huawei/openalliance/ad/views/NativeVideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    return-object v0
.end method

###### Class com.huawei.hms.ads.nativead.b.AnonymousClass1 (com.huawei.hms.ads.nativead.b$1)
.class Lcom/huawei/hms/ads/nativead/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/NativeVideoView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field Code:Z

.field final synthetic I:Lcom/huawei/hms/ads/nativead/b;

.field final synthetic V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/b;Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/b$1;->I:Lcom/huawei/hms/ads/nativead/b;

    iput-object p2, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/nativead/b$1;->Code:Z

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->Code:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;->onVideoStart()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->Code:Z

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;->onVideoPlay()V

    return-void
.end method

.method public Code(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;->onVideoMute(Z)V

    return-void
.end method

.method public Code(ZI)V
    .registers 3

    return-void
.end method

.method public I()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->Code:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;->onVideoEnd()V

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/b$1;->V:Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoOperator$VideoLifecycleListener;->onVideoPause()V

    return-void
.end method

.method public V(ZI)V
    .registers 3

    return-void
.end method

.method public Z()V
    .registers 1

    return-void
.end method
