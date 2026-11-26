###### Class com.huawei.hms.ads.x (com.huawei.hms.ads.x)
.class public Lcom/huawei/hms/ads/x;
.super Lcom/huawei/hms/ads/instreamad/InstreamAd;


# instance fields
.field private I:Landroid/content/Context;

.field private V:Lcom/huawei/openalliance/ad/inter/data/o;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/h;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/instreamad/InstreamAd;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/x;->I:Landroid/content/Context;

    instance-of p1, p2, Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz p1, :cond_d

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/o;

    iput-object p2, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    :cond_d
    return-void
.end method

.method private V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/inter/data/h;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    return-object v0
.end method

.method public getAdSign()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "2"

    return-object v0

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdSource()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->d()Ljava/lang/String;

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

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->l()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCallToAction()Ljava/lang/String;
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->D()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ch;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDspLogo()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->N()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDspName()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->M()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDuration()J
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_9

    return-wide v1

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-nez v0, :cond_12

    return-wide v1

    :cond_12
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTransparencyTplUrl()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->W()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getWhyThisAd()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->h()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasAdvertiserInfo()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->F()Z

    move-result v0

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public isClicked()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->Z()Z

    move-result v0

    return v0
.end method

.method public isExpired()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->g()Z

    move-result v0

    return v0
.end method

.method public isImageAd()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->I()Z

    move-result v0

    return v0
.end method

.method public isShown()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->B()Z

    move-result v0

    return v0
.end method

.method public isTransparencyOpen()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->X()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->W()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    return v0

    :cond_1d
    return v1
.end method

.method public isVideoAd()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->V()Z

    move-result v0

    return v0
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/x;->V()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/huawei/hms/ads/x;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    :cond_b
    return-void
.end method
