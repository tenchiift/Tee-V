###### Class com.huawei.hms.ads.cj (com.huawei.hms.ads.cj)
.class public Lcom/huawei/hms/ads/cj;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->I()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    if-nez p0, :cond_b

    return-object v0

    :cond_b
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->toBuilder()Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->Z()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getAdContentClassification()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_1c
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getTagForUnderAgeOfPromise()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_29

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getTagForUnderAgeOfPromise()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_29
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getTagForChildProtection()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_36

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getTagForChildProtection()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_36
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getNonPersonalizedAd()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_43

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getNonPersonalizedAd()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_43
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->Code()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_50

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->Code()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_50
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->V()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_5d

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->V()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_5d
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getAppLang()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getAppLang()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_6a
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getAppCountry()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_77

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getAppCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_77
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getApp()Lcom/huawei/hms/ads/App;

    move-result-object v2

    if-nez v2, :cond_84

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getApp()Lcom/huawei/hms/ads/App;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setApp(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_84
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->getConsent()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_95

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getConsent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_95
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object v2

    if-nez v2, :cond_a2

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setRequestLocation(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_a2
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->C()Lcom/huawei/hms/ads/data/SearchInfo;

    move-result-object v2

    if-nez v2, :cond_af

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->C()Lcom/huawei/hms/ads/data/SearchInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_af
    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->D()Ljava/lang/Boolean;

    move-result-object p0

    if-nez p0, :cond_bc

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->D()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSupportFa(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_bc
    invoke-virtual {v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->build()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p0

    return-object p0
.end method
