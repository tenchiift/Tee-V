###### Class com.huawei.hms.ads.reward.RewardAd (com.huawei.hms.ads.reward.RewardAd)
.class public Lcom/huawei/hms/ads/reward/RewardAd;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/reward/RewardAd$b;,
        Lcom/huawei/hms/ads/reward/RewardAd$a;
    }
.end annotation


# instance fields
.field private B:Lcom/huawei/hms/ads/reward/Reward;

.field private C:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

.field private Code:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

.field private D:Landroid/os/Bundle;

.field private F:Lcom/huawei/openalliance/ad/inter/p;

.field private I:Z

.field private L:Lcom/huawei/hms/ads/reward/RewardAdListener;

.field private S:Lcom/huawei/openalliance/ad/inter/data/r;

.field private V:Landroid/content/Context;

.field private Z:Ljava/lang/String;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:I

.field private e:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iput-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->D:Landroid/os/Bundle;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->c:Z

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    :cond_17
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iput-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->D:Landroid/os/Bundle;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->c:Z

    iput-object p2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->Z:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 p2, 0x0

    goto :goto_25

    :cond_1f
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    aput-object p2, v1, v0

    move-object p2, v1

    :goto_25
    new-instance v0, Lcom/huawei/openalliance/ad/inter/p;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/p;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->d:I

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/Reward;)Lcom/huawei/hms/ads/reward/Reward;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->B:Lcom/huawei/hms/ads/reward/Reward;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/openalliance/ad/inter/data/r;)Lcom/huawei/openalliance/ad/inter/data/r;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/reward/RewardAd;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->Z:Ljava/lang/String;

    return-object p0
.end method

.method private Code()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/c;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardAd$b;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->L:Lcom/huawei/hms/ads/reward/RewardAdListener;

    invoke-direct {v0, p0, v1, v2}, Lcom/huawei/hms/ads/reward/RewardAd$b;-><init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdStatusListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Lcom/huawei/openalliance/ad/inter/listeners/h;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {v1, p1, v0}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    :cond_26
    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/AdParam;)V
    .registers 4

    if-eqz p1, :cond_56

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    if-eqz v0, :cond_56

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->I(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(Landroid/location/Location;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Z()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setCountryCode(Ljava/lang/String;)V

    :cond_56
    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/reward/RewardAdStatusListener;I)V
    .registers 3

    if-eqz p1, :cond_5

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/reward/RewardAdStatusListener;->onRewardAdFailedToShow(I)V

    :cond_5
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/reward/RewardAd;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    return p1
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/openalliance/ad/inter/data/r;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/reward/RewardAd;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->e:Z

    return p0
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->Code:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    return-object p0
.end method

.method public static createRewardAdInstance(Landroid/content/Context;)Lcom/huawei/hms/ads/reward/RewardAd;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/reward/RewardAd;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public destroy(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public getData()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getMetadata()Landroid/os/Bundle;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->D:Landroid/os/Bundle;

    return-object v0
.end method

.method public getReward()Lcom/huawei/hms/ads/reward/Reward;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->B:Lcom/huawei/hms/ads/reward/Reward;

    return-object v0
.end method

.method public getRewardAdListener()Lcom/huawei/hms/ads/reward/RewardAdListener;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->L:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->b:Ljava/lang/String;

    return-object v0
.end method

.method public isLoaded()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->I:Z

    return v0
.end method

.method public loadAd(Lcom/huawei/hms/ads/AdParam;Lcom/huawei/hms/ads/reward/RewardAdLoadListener;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/reward/RewardAd;->Code()V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardAd$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, v1}, Lcom/huawei/hms/ads/reward/RewardAd$a;-><init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdLoadListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/listeners/q;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    iget p2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->d:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(IZ)V

    return-void
.end method

.method public loadAd(Ljava/lang/String;Lcom/huawei/hms/ads/AdParam;)V
    .registers 7
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->Z:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/reward/RewardAd;->Code()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    move-object v0, v2

    goto :goto_1d

    :cond_18
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    aput-object p1, v0, v1

    :goto_1d
    new-instance p1, Lcom/huawei/openalliance/ad/inter/p;

    iget-object v3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-direct {p1, v3, v0}, Lcom/huawei/openalliance/ad/inter/p;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardAd$a;

    iget-object v3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->L:Lcom/huawei/hms/ads/reward/RewardAdListener;

    invoke-direct {v0, p0, v2, v3}, Lcom/huawei/hms/ads/reward/RewardAd$a;-><init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdLoadListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/listeners/q;)V

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->F:Lcom/huawei/openalliance/ad/inter/p;

    iget p2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->d:I

    invoke-virtual {p1, p2, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(IZ)V

    return-void
.end method

.method public pause()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public pause(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public resume()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public resume(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public setData(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->a:Ljava/lang/String;

    return-void
.end method

.method public setImmersive(Z)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->c:Z

    return-void
.end method

.method public setMobileDataAlertSwitch(Z)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->e:Z

    return-void
.end method

.method public setOnMetadataChangedListener(Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->Code:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    return-void
.end method

.method public setRewardAdListener(Lcom/huawei/hms/ads/reward/RewardAdListener;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->L:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->C:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd;->b:Ljava/lang/String;

    return-void
.end method

.method public show()V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->V:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public show(Landroid/app/Activity;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public show(Landroid/app/Activity;Lcom/huawei/hms/ads/reward/RewardAdStatusListener;)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x1

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void
.end method

.method public show(Landroid/app/Activity;Lcom/huawei/hms/ads/reward/RewardAdStatusListener;Z)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    if-nez p3, :cond_9

    const/4 p1, 0x2

    invoke-direct {p0, p2, p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAdStatusListener;I)V

    return-void

    :cond_9
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/r;->Z()Z

    move-result p3

    if-eqz p3, :cond_14

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAdStatusListener;I)V

    return-void

    :cond_14
    iget-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->C:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    if-eqz p3, :cond_33

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    iget-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->C:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/inter/data/c;->V(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd;->C:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Ljava/lang/String;)V

    :cond_33
    new-instance p3, Lcom/huawei/hms/ads/reward/RewardAd$b;

    const/4 v0, 0x0

    invoke-direct {p3, p0, p2, v0}, Lcom/huawei/hms/ads/reward/RewardAd$b;-><init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdStatusListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Lcom/huawei/openalliance/ad/inter/listeners/h;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/reward/RewardAd;->S:Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {p2, p1, p3}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Landroid/app/Activity;Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    return-void
.end method

###### Class com.huawei.hms.ads.reward.RewardAd.a (com.huawei.hms.ads.reward.RewardAd$a)
.class Lcom/huawei/hms/ads/reward/RewardAd$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/q;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/reward/RewardAd;

.field private I:Lcom/huawei/hms/ads/reward/RewardAdListener;

.field private V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdLoadListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;

    iput-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAd;Z)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;

    if-eqz v0, :cond_11

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/reward/RewardAdLoadListener;->onRewardAdFailedToLoad(I)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_1c

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result p1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_1c
    return-void
.end method

.method public Code(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/i;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAd;Z)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {v0}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAd;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_28

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;

    if-eqz p1, :cond_20

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/reward/RewardAdLoadListener;->onRewardAdFailedToLoad(I)V

    :cond_20
    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz p1, :cond_83

    invoke-interface {p1, v1}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    return-void

    :cond_28
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/i;

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/r;

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/openalliance/ad/inter/data/r;)Lcom/huawei/openalliance/ad/inter/data/r;

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardAd;->I(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/openalliance/ad/inter/data/r;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {v0}, Lcom/huawei/hms/ads/reward/RewardAd;->V(Lcom/huawei/hms/ads/reward/RewardAd;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/r;->b_(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    new-instance v0, Lcom/huawei/hms/ads/cb;

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardAd;->I(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/openalliance/ad/inter/data/r;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/r;->B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/cb;-><init>(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/reward/RewardAd;->Code(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/Reward;)Lcom/huawei/hms/ads/reward/Reward;

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;

    if-eqz p1, :cond_60

    nop

    :cond_60
    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz p1, :cond_65

    nop

    :cond_65
    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Z(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    move-result-object p1

    if-eqz p1, :cond_83

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {p1}, Lcom/huawei/hms/ads/reward/RewardAd;->Z(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    move-result-object p1

    nop

    return-void

    :cond_75
    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->V:Lcom/huawei/hms/ads/reward/RewardAdLoadListener;

    if-eqz p1, :cond_7c

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/reward/RewardAdLoadListener;->onRewardAdFailedToLoad(I)V

    :cond_7c
    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$a;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz p1, :cond_83

    invoke-interface {p1, v1}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_83
    return-void
.end method

###### Class com.huawei.hms.ads.reward.RewardAd.b (com.huawei.hms.ads.reward.RewardAd$b)
.class Lcom/huawei/hms/ads/reward/RewardAd$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/g;
.implements Lcom/huawei/openalliance/ad/inter/listeners/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/reward/RewardAd;

.field private I:Lcom/huawei/hms/ads/reward/RewardAdListener;

.field private V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/reward/RewardAd;Lcom/huawei/hms/ads/reward/RewardAdStatusListener;Lcom/huawei/hms/ads/reward/RewardAdListener;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;

    iput-object p3, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-void
.end method


# virtual methods
.method public B()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->Code:Lcom/huawei/hms/ads/reward/RewardAd;

    invoke-static {v0}, Lcom/huawei/hms/ads/reward/RewardAd;->I(Lcom/huawei/hms/ads/reward/RewardAd;)Lcom/huawei/openalliance/ad/inter/data/r;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/r;->B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;

    if-eqz v1, :cond_19

    if-eqz v0, :cond_16

    new-instance v2, Lcom/huawei/hms/ads/cb;

    invoke-direct {v2, v0}, Lcom/huawei/hms/ads/cb;-><init>(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V

    goto :goto_18

    :cond_16
    sget-object v2, Lcom/huawei/hms/ads/reward/Reward;->DEFAULT:Lcom/huawei/hms/ads/reward/Reward;

    :goto_18
    nop

    :cond_19
    iget-object v1, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v1, :cond_23

    new-instance v2, Lcom/huawei/hms/ads/cb;

    invoke-direct {v2, v0}, Lcom/huawei/hms/ads/cb;-><init>(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V

    nop

    :cond_23
    return-void
.end method

.method public C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdStarted()V

    :cond_7
    return-void
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardAdStatusListener;->onRewardAdOpened()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdOpened()V

    :cond_e
    return-void
.end method

.method public Code(II)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;

    if-eqz p1, :cond_8

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/reward/RewardAdStatusListener;->onRewardAdFailedToShow(I)V

    :cond_8
    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdCompleted()V

    :cond_7
    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdLeftApp()V

    :cond_7
    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->V:Lcom/huawei/hms/ads/reward/RewardAdStatusListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardAdStatusListener;->onRewardAdClosed()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/reward/RewardAd$b;->I:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdClosed()V

    :cond_e
    return-void
.end method
