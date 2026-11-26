###### Class com.huawei.hms.ads.bw (com.huawei.hms.ads.bw)
.class public Lcom/huawei/hms/ads/bw;
.super Lcom/huawei/hms/ads/nativead/NativeAd;

# interfaces
.implements Lcom/huawei/hms/ads/nativead/IUnityNativeAdPresenter;
.implements Lcom/huawei/openalliance/ad/views/PPSNativeView$b;
.implements Lcom/huawei/openalliance/ad/views/PPSNativeView$e;


# instance fields
.field private B:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/nativead/DislikeAdReason;",
            ">;"
        }
    .end annotation
.end field

.field private C:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/Image;",
            ">;"
        }
    .end annotation
.end field

.field private D:Lcom/huawei/hms/ads/VideoOperator;

.field private I:Lcom/huawei/hms/ads/nativead/NativeView;

.field private L:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

.field private S:Lcom/huawei/hms/ads/Image;

.field private V:Lcom/huawei/openalliance/ad/inter/data/m;

.field private Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

.field private a:Z

.field private b:Lcom/huawei/hms/ads/AdListener;

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/hms/ads/AdFeedbackListener;

.field private g:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

.field private h:Lcom/huawei/hms/ads/AdFeedbackListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/NativeAd;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->B:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->C:Ljava/util/List;

    new-instance v0, Lcom/huawei/hms/ads/bw$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/bw$1;-><init>(Lcom/huawei/hms/ads/bw;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->g:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    new-instance v0, Lcom/huawei/hms/ads/bw$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/bw$2;-><init>(Lcom/huawei/hms/ads/bw;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->h:Lcom/huawei/hms/ads/AdFeedbackListener;

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    if-eqz p2, :cond_31

    instance-of p1, p2, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_31

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object p2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->d:Ljava/lang/String;

    :cond_31
    return-void
.end method

.method private C()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/nativead/DislikeAdListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/bw;->L:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    return-object p0
.end method

.method private S()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    return-object v0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/bw;->f:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-object p0
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public Code()Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    return-object v0
.end method

.method public Code(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    if-eqz p1, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/bw;->Code(Z)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    if-eqz p1, :cond_13

    invoke-virtual {p1, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-virtual {p1, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$b;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->g:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/DislikeAdListener;)V

    :cond_13
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeView;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    if-eqz p1, :cond_1a

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setOnNativeAdStatusTrackingListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setOnNativeAdClickListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$b;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->g:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setDislikeAdListener(Lcom/huawei/hms/ads/nativead/DislikeAdListener;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->h:Lcom/huawei/hms/ads/AdFeedbackListener;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setAdFeedbackListener(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    :cond_1a
    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/bw;->a:Z

    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->b:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/AdListener;->onAdClosed()V

    :cond_7
    return-void
.end method

.method public destroy()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ai()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->L:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->f:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-void
.end method

.method public dislikeAd(Lcom/huawei/hms/ads/nativead/DislikeAdReason;)V
    .registers 4

    const/4 v0, 0x0

    if-nez v0, :cond_4

    goto :goto_4e

    :cond_4
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    if-eqz v0, :cond_29

    if-nez p1, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F()V

    goto :goto_29

    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/DislikeAdReason;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/DislikeAdReason;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/util/List;)V

    :cond_29
    :goto_29
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    if-eqz v0, :cond_4e

    if-nez p1, :cond_33

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z()V

    return-void

    :cond_33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/DislikeAdReason;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_49

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/DislikeAdReason;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_49
    iget-object p1, p0, Lcom/huawei/hms/ads/bw;->Z:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/util/List;)V

    :cond_4e
    :goto_4e
    return-void
.end method

.method public getAbilityDetailInfo()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->P()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdSign()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_7

    const-string v0, "2"

    return-object v0

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdSource()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ad()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdvertiserInfo()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/AdvertiserInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->E()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAppInfo()Lcom/huawei/hms/ads/AppInfo;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    new-instance v1, Lcom/huawei/hms/ads/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/huawei/hms/ads/AppInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-object v1
.end method

.method public getCallToAction()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->D()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/ch;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getChoicesInfo()Lcom/huawei/hms/ads/nativead/NativeAd$ChoicesInfo;
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/a;-><init>()V

    return-object v0
.end method

.method public getCreativeType()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b()I

    move-result v0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->V()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDislikeAdReasons()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/nativead/DislikeAdReason;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_4e

    const/4 v0, 0x0

    if-nez v0, :cond_8

    goto :goto_4e

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->B:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_4b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->B:Ljava/util/List;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->l()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_29

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_29
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_40

    goto :goto_2d

    :cond_40
    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->B:Ljava/util/List;

    new-instance v3, Lcom/huawei/hms/ads/bu;

    invoke-direct {v3, v1}, Lcom/huawei/hms/ads/bu;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_4b
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->B:Ljava/util/List;

    return-object v0

    :cond_4e
    :goto_4e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getDspLogo()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->N()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDspName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->M()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExt()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->r()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getExtraBundle()Landroid/os/Bundle;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ah()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public getHwChannelId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Q()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIcon()Lcom/huawei/hms/ads/Image;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->S:Lcom/huawei/hms/ads/Image;

    if-nez v1, :cond_20

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->I()Lcom/huawei/openalliance/ad/inter/data/k;

    move-result-object v0

    if-eqz v0, :cond_20

    new-instance v1, Lcom/huawei/hms/ads/u;

    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->C()Z

    move-result v2

    invoke-direct {v1, v0, v2}, Lcom/huawei/hms/ads/u;-><init>(Lcom/huawei/openalliance/ad/inter/data/k;Z)V

    iput-object v1, p0, Lcom/huawei/hms/ads/bw;->S:Lcom/huawei/hms/ads/Image;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/u;->Code(Ljava/lang/String;)V

    :cond_20
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->S:Lcom/huawei/hms/ads/Image;

    return-object v0
.end method

.method public getImages()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/Image;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->C:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_51

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->C:Ljava/util/List;

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Z()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_2b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_2b
    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->C()Z

    move-result v1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    :goto_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v2, :cond_33

    new-instance v3, Lcom/huawei/hms/ads/u;

    invoke-direct {v3, v2, v1}, Lcom/huawei/hms/ads/u;-><init>(Lcom/huawei/openalliance/ad/inter/data/k;Z)V

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->d:Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/u;->Code(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->C:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_51
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->C:Ljava/util/List;

    return-object v0
.end method

.method public getMarket()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->af()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMediaContent()Lcom/huawei/hms/ads/nativead/MediaContent;
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/hms/ads/bw;->getVideoOperator()Lcom/huawei/hms/ads/VideoOperator;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/hms/ads/nativead/c;

    if-eqz v1, :cond_f

    check-cast v0, Lcom/huawei/hms/ads/nativead/c;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/c;->Code()Lcom/huawei/hms/ads/nativead/MediaContent;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMinEffectiveShowRatio()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v0

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public getMinEffectiveShowTime()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v0

    return-wide v0

    :cond_11
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getPrice()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRating()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ae()Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTransparencyTplUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_7

    const-string v0, ""

    return-object v0

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->W()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUniqueId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->v()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVideo()Lcom/huawei/hms/ads/Video;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-nez v0, :cond_d

    return-object v1

    :cond_d
    new-instance v1, Lcom/huawei/hms/ads/w;

    invoke-direct {v1, v0}, Lcom/huawei/hms/ads/w;-><init>(Lcom/huawei/openalliance/ad/inter/data/u;)V

    return-object v1
.end method

.method public getVideoOperator()Lcom/huawei/hms/ads/VideoOperator;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->D:Lcom/huawei/hms/ads/VideoOperator;

    if-nez v0, :cond_10

    new-instance v0, Lcom/huawei/hms/ads/nativead/c;

    new-instance v1, Lcom/huawei/hms/ads/bx;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/bx;-><init>(Lcom/huawei/hms/ads/nativead/NativeAd;)V

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/nativead/c;-><init>(Lcom/huawei/hms/ads/bx;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/bw;->D:Lcom/huawei/hms/ads/VideoOperator;

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->D:Lcom/huawei/hms/ads/VideoOperator;

    return-object v0
.end method

.method public getWhyThisAd()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_7

    const-string v0, "hwpps://ad"

    return-object v0

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->h()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gotoWhyThisAdPage(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public hasAdvertiserInfo()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->g_()Z

    move-result v0

    return v0
.end method

.method public isAutoDownloadApp()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->l_()Z

    move-result v0

    return v0
.end method

.method public isCustomClickAllowed()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/bw;->c:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public isCustomDislikeThisAdEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/bw;->a:Z

    return v0
.end method

.method public isShowAppElement()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->T()Z

    move-result v0

    return v0
.end method

.method public isTransparencyOpen()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->X()Z

    move-result v0

    return v0
.end method

.method public onAdClose(Landroid/content/Context;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_7

    goto :goto_a

    :cond_7
    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Landroid/content/Context;Ljava/util/List;)V

    :cond_a
    :goto_a
    return-void
.end method

.method public onUnityAdClick()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v2

    if-eqz v2, :cond_3b

    new-instance v1, Lcom/huawei/hms/ads/h;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v1, v2, v3}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/huawei/hms/ads/h;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_3b
    return v1
.end method

.method public onUnityAdClose(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lcom/huawei/hms/ads/h;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/h;->V(Ljava/util/List;)V

    :cond_16
    return-void
.end method

.method public onUnityAdPhyShow(JI)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lcom/huawei/hms/ads/h;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/hms/ads/h;->Code(JI)V

    :cond_16
    return-void
.end method

.method public onUnityAdShow(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_1c

    new-instance v0, Lcom/huawei/hms/ads/h;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/huawei/hms/ads/h;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

.method public onUnityAdShowStart()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lcom/huawei/hms/ads/h;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/h;->Code()V

    :cond_16
    return-void
.end method

.method public onUnityGoWhyShowThis()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "NativeAdImpl"

    const-string v1, "china rom should not call gotoWhyThisAdPage method"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1e
    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    :cond_29
    return-void
.end method

.method public recordClickEvent()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/hms/ads/bw;->isCustomClickAllowed()Z

    move-result v0

    if-eqz v0, :cond_18

    new-instance v0, Lcom/huawei/hms/ads/h;

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->I:Lcom/huawei/hms/ads/nativead/NativeView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/h;->Code(Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method public recordClickEvent(Landroid/os/Bundle;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->S()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->I(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public recordImpressionEvent(Landroid/os/Bundle;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->S()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public recordShowStartEvent(Landroid/os/Bundle;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->S()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method public recordTouchEvent(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Landroid/os/Bundle;)V

    :cond_7
    return-void
.end method

.method public setAdFeedbackListener(Lcom/huawei/hms/ads/AdFeedbackListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->f:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-void
.end method

.method public setAllowCustomClick()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/bw;->c:Z

    return-void
.end method

.method public setAutoDownloadApp(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->I(Z)V

    return-void
.end method

.method public setDislikeAdListener(Lcom/huawei/hms/ads/nativead/DislikeAdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/bw;->L:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    return-void
.end method

.method public showAppDetailPage(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Landroid/content/Context;)V

    return-void
.end method

.method public triggerClick(Landroid/os/Bundle;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/huawei/hms/ads/bw;->S()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->Z(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/huawei/hms/ads/bw;->V()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/bw;->I()V

    :cond_14
    return-void
.end method

.method public updateContent()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/bw;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    :cond_13
    return-void
.end method

###### Class com.huawei.hms.ads.bw.AnonymousClass1 (com.huawei.hms.ads.bw$1)
.class Lcom/huawei/hms/ads/bw$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/nativead/DislikeAdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/bw;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bw;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/bw$1;->Code:Lcom/huawei/hms/ads/bw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdDisliked()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$1;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$1;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    move-result-object v0

    nop

    :cond_f
    return-void
.end method

###### Class com.huawei.hms.ads.bw.AnonymousClass2 (com.huawei.hms.ads.bw$2)
.class Lcom/huawei/hms/ads/bw$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/AdFeedbackListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/bw;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bw;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdDisliked()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    nop

    :cond_f
    return-void
.end method

.method public onAdFeedbackShowFailed()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/AdFeedbackListener;->onAdFeedbackShowFailed()V

    :cond_11
    return-void
.end method

.method public onAdLiked()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/bw$2;->Code:Lcom/huawei/hms/ads/bw;

    invoke-static {v0}, Lcom/huawei/hms/ads/bw;->V(Lcom/huawei/hms/ads/bw;)Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v0

    nop

    :cond_f
    return-void
.end method
