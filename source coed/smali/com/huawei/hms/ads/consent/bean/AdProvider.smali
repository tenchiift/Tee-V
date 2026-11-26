###### Class com.huawei.hms.ads.consent.bean.AdProvider (com.huawei.hms.ads.consent.bean.AdProvider)
.class public Lcom/huawei/hms/ads/consent/bean/AdProvider;
.super Ljava/lang/Object;


# instance fields
.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private privacyPolicyUrl:Ljava/lang/String;

.field private serviceArea:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_3d

    :cond_12
    check-cast p1, Lcom/huawei/hms/ads/consent/bean/AdProvider;

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    iget-object v3, p1, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    return v0

    :cond_3d
    :goto_3d
    return v1
.end method

.method public getId()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacyPolicyUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceArea()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public setId(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    return-void
.end method

.method public setPrivacyPolicyUrl(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    return-void
.end method

.method public setServiceArea(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->serviceArea:Ljava/lang/String;

    return-void
.end method

.method public valid()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->privacyPolicyUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public validPart()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/AdProvider;->name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method
