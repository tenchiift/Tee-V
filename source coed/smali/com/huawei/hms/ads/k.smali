###### Class com.huawei.hms.ads.k (com.huawei.hms.ads.k)
.class public Lcom/huawei/hms/ads/k;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AdsInitialization"

.field private static I:Lcom/huawei/hms/ads/k;

.field private static final V:Ljava/lang/Object;


# instance fields
.field private B:Landroid/content/Context;

.field private C:Lcom/huawei/hms/ads/RequestOptions;

.field private Z:Lcom/huawei/openalliance/ad/inter/IHiAd;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/k;->V:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/k;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/k;->V:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/k;->I:Lcom/huawei/hms/ads/k;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/k;

    invoke-direct {v1}, Lcom/huawei/hms/ads/k;-><init>()V

    sput-object v1, Lcom/huawei/hms/ads/k;->I:Lcom/huawei/hms/ads/k;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/hms/ads/k;->I:Lcom/huawei/hms/ads/k;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method private S()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_d

    const-string v0, "AdsInitialization"

    const-string v1, "HwMobileAds.initialize() must be called prior"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :cond_d
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public B()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->isAppInstalledNotify()Z

    move-result v0

    return v0
.end method

.method public C()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getAppActivateStyle()I

    move-result v0

    return v0
.end method

.method public Code(F)V
    .registers 3

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_18

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_c

    goto :goto_18

    :cond_c
    invoke-direct {p0}, Lcom/huawei/hms/ads/k;->S()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppVolume(F)V

    :cond_17
    return-void

    :cond_18
    :goto_18
    const-string p1, "AdsInitialization"

    const-string v0, "volume must be a value between 0 and 1."

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setBrand(I)V

    return-void
.end method

.method public Code(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_39

    sget-object v0, Lcom/huawei/hms/ads/k;->V:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/k;->B:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v1, :cond_35

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-interface {p1, v2, v1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->initLog(ZI)V

    iget-object p1, p0, Lcom/huawei/hms/ads/k;->C:Lcom/huawei/hms/ads/RequestOptions;

    if-eqz p1, :cond_2b

    iget-object v1, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setRequestConfiguration(Lcom/huawei/hms/ads/RequestOptions;)V

    goto :goto_2b

    :catchall_29
    move-exception p1

    goto :goto_37

    :cond_2b
    :goto_2b
    iget-object p1, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {p1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->enableUserInfo(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setApplicationCode(Ljava/lang/String;)V

    :cond_35
    monitor-exit v0

    return-void

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_a .. :try_end_38} :catchall_29

    throw p1

    :cond_39
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Context cannot be null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/k;->S()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setRequestConfiguration(Lcom/huawei/hms/ads/RequestOptions;)V

    return-void

    :cond_c
    iput-object p1, p0, Lcom/huawei/hms/ads/k;->C:Lcom/huawei/hms/ads/RequestOptions;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setConsent(Ljava/lang/String;)V

    return-void
.end method

.method public Code(Z)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/k;->S()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppMuted(Z)V

    :cond_b
    return-void
.end method

.method public I()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/k;->S()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getRequestConfiguration()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/k;->C:Lcom/huawei/hms/ads/RequestOptions;

    if-nez v0, :cond_1c

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->build()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/k;->C:Lcom/huawei/hms/ads/RequestOptions;

    :cond_1c
    iget-object v0, p0, Lcom/huawei/hms/ads/k;->C:Lcom/huawei/hms/ads/RequestOptions;

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    const-string v0, "13.4.66.300"

    return-object v0
.end method

.method public V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppActivateStyle(I)V

    return-void
.end method

.method public V(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppInstalledNotify(Z)V

    return-void
.end method

.method public Z()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/k;->B:Landroid/content/Context;

    return-object v0
.end method
