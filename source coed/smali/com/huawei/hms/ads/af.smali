###### Class com.huawei.hms.ads.af (com.huawei.hms.ads.af)
.class public abstract Lcom/huawei/hms/ads/af;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final B:I = -0x1b207

.field private static final Z:Ljava/lang/String; = "JsbBaseAdRequest"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private Code(Lorg/json/JSONObject;)Lcom/huawei/hms/ads/data/SearchInfo;
    .registers 13

    const/4 v0, 0x0

    if-eqz p1, :cond_82

    const-string v1, "searchQry"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "searchKwsType"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "searchKwsKW"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_65

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_3a

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_3b

    :cond_38
    array-length v2, v5

    goto :goto_3c

    :cond_3a
    move-object v5, v0

    :goto_3b
    const/4 v2, 0x0

    :goto_3c
    const/4 v6, 0x0

    :goto_3d
    array-length v8, v3

    if-ge v6, v8, :cond_65

    aget-object v8, v3, v6

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_62

    new-instance v8, Lcom/huawei/hms/ads/data/Keyword;

    add-int/lit8 v9, v6, 0x1

    if-lt v2, v9, :cond_59

    aget-object v9, v5, v6

    invoke-static {v9, v7}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_5a

    :cond_59
    move-object v9, v0

    :goto_5a
    aget-object v10, v3, v6

    invoke-direct {v8, v9, v10}, Lcom/huawei/hms/ads/data/Keyword;-><init>(Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_62
    add-int/lit8 v6, v6, 0x1

    goto :goto_3d

    :cond_65
    const-string v2, "searchChnl"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_82

    :cond_7d
    new-instance v0, Lcom/huawei/hms/ads/data/SearchInfo;

    invoke-direct {v0, v1, v4, p1}, Lcom/huawei/hms/ads/data/SearchInfo;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    :cond_82
    return-object v0
.end method

.method private Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/RequestOptions$Builder;Lcom/huawei/hms/ads/AdParam$Builder;)V
    .registers 35

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "childProtectionTag"

    const v6, -0x1b207

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "underAgeOfPromiseTag"

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "nonPersonalizedAd"

    invoke-virtual {v4, v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "hwNonPersonalizedAd"

    invoke-virtual {v4, v12, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "thirdNonPersonalizedAd"

    invoke-virtual {v4, v14, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v6, "adContentClassification"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "requestLocation"

    move-object/from16 v17, v15

    const/4 v15, 0x1

    invoke-virtual {v4, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    move/from16 v18, v3

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    move-object/from16 v19, v3

    const-string v3, "appInstalledNotify"

    invoke-virtual {v4, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v15, "appActivateStyle"

    move/from16 v20, v3

    const/4 v3, 0x0

    invoke-virtual {v4, v15, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    move/from16 v21, v15

    const-string v15, "appAutoOpenForbidden"

    invoke-virtual {v4, v15, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v15, "consent"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v22, v3

    const-string v3, "searchTerm"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v3

    const-string v3, "appLang"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v24, v3

    const-string v3, "appCountry"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v25, v3

    const-string v3, "brand"

    move-object/from16 v26, v15

    const v15, -0x1b207

    invoke-virtual {v4, v3, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v15, "belongCountry"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v27, v15

    const-string v15, "mediaContent"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v28, v3

    const-string v3, "extras"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/huawei/hms/ads/af;->F(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    move-object/from16 v29, v15

    const-string v15, "app"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    invoke-direct {v0, v15}, Lcom/huawei/hms/ads/af;->V(Lorg/json/JSONObject;)Lcom/huawei/hms/ads/App;

    move-result-object v15

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/af;->I(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    move-object/from16 p2, v1

    const-string v1, "searchInfo"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/af;->Code(Lorg/json/JSONObject;)Lcom/huawei/hms/ads/data/SearchInfo;

    move-result-object v1

    if-eqz v2, :cond_143

    const v4, -0x1b207

    if-eq v4, v5, :cond_d9

    invoke-virtual {v2, v7}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_d9
    if-eq v4, v8, :cond_de

    invoke-virtual {v2, v9}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_de
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_e7

    invoke-virtual {v2, v6}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_e7
    if-eq v4, v10, :cond_ec

    invoke-virtual {v2, v11}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_ec
    if-eq v4, v12, :cond_f1

    invoke-virtual {v2, v13}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_f1
    if-eq v4, v14, :cond_f9

    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    goto :goto_fb

    :cond_f9
    move-object/from16 v4, v17

    :goto_fb
    invoke-static/range {v26 .. v26}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    move-object/from16 v0, v26

    if-nez v17, :cond_106

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_106
    invoke-static/range {v23 .. v23}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    move-object/from16 v26, v0

    if-nez v17, :cond_113

    move-object/from16 v0, v23

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_113
    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setRequestLocation(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-eqz v15, :cond_11d

    invoke-virtual {v2, v15}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setApp(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_11d
    invoke-static/range {v24 .. v24}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_129

    move-object/from16 v0, v24

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    goto :goto_12b

    :cond_129
    move-object/from16 v0, v24

    :goto_12b
    invoke-static/range {v25 .. v25}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    move-object/from16 v24, v0

    move-object/from16 v0, v25

    if-nez v17, :cond_138

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_138
    if-eqz v3, :cond_13d

    invoke-virtual {v2, v3}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setExtras(Ljava/util/Map;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_13d
    if-eqz v1, :cond_147

    invoke-virtual {v2, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    goto :goto_147

    :cond_143
    move-object/from16 v4, v17

    move-object/from16 v0, v25

    :cond_147
    :goto_147
    if-eqz p4, :cond_1ca

    const v2, -0x1b207

    move-object/from16 v3, p4

    if-eq v2, v5, :cond_153

    invoke-virtual {v3, v7}, Lcom/huawei/hms/ads/AdParam$Builder;->setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_153
    if-eq v2, v8, :cond_158

    invoke-virtual {v3, v9}, Lcom/huawei/hms/ads/AdParam$Builder;->setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_158
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_161

    invoke-virtual {v3, v6}, Lcom/huawei/hms/ads/AdParam$Builder;->setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_161
    if-eq v2, v10, :cond_166

    invoke-virtual {v3, v11}, Lcom/huawei/hms/ads/AdParam$Builder;->setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_166
    if-eq v2, v12, :cond_16b

    invoke-virtual {v3, v13}, Lcom/huawei/hms/ads/AdParam$Builder;->setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_16b
    if-eq v2, v14, :cond_170

    invoke-virtual {v3, v4}, Lcom/huawei/hms/ads/AdParam$Builder;->setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_170
    invoke-static/range {v26 .. v26}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17b

    move-object/from16 v2, v26

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_17b
    invoke-static/range {v23 .. v23}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_186

    move-object/from16 v2, v23

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_186
    move/from16 v2, v18

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setRequestLocation(Z)Lcom/huawei/hms/ads/AdParam$Builder;

    if-eqz v15, :cond_190

    invoke-virtual {v3, v15}, Lcom/huawei/hms/ads/AdParam$Builder;->setAppInfo(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_190
    invoke-static/range {v24 .. v24}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_19b

    move-object/from16 v2, v24

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_19b
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a4

    invoke-virtual {v3, v0}, Lcom/huawei/hms/ads/AdParam$Builder;->setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_1a4
    invoke-static/range {v29 .. v29}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b6

    move-object/from16 v0, p0

    move-object/from16 v2, v29

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/af;->Z(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setContentBundle(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;

    goto :goto_1b8

    :cond_1b6
    move-object/from16 v0, p0

    :goto_1b8
    if-eqz p2, :cond_1bf

    move-object/from16 v2, p2

    invoke-virtual {v3, v2}, Lcom/huawei/hms/ads/AdParam$Builder;->setLocation(Landroid/location/Location;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_1bf
    if-eqz v1, :cond_1c4

    invoke-virtual {v3, v1}, Lcom/huawei/hms/ads/AdParam$Builder;->setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/AdParam$Builder;

    :cond_1c4
    :goto_1c4
    move/from16 v1, v28

    const v15, -0x1b207

    goto :goto_1cd

    :cond_1ca
    move-object/from16 v0, p0

    goto :goto_1c4

    :goto_1cd
    if-eq v15, v1, :cond_1d6

    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setBrand(I)V

    :cond_1d6
    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    move/from16 v2, v20

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppInstalledNotify(Z)V

    if-eqz v21, :cond_1ea

    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    move/from16 v2, v21

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppActivateStyle(I)V

    :cond_1ea
    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    move/from16 v2, v22

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppAutoOpenForbidden(Z)V

    invoke-static/range {v27 .. v27}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_202

    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    move-object/from16 v2, v27

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setCountryCode(Ljava/lang/String;)V

    :cond_202
    return-void
.end method

.method private F(Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/util/Map;

    aput-object v4, v2, v3

    invoke-static {p1, v4, v2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "JsbBaseAdRequest"

    const-string v3, "extras: %s"

    invoke-static {p1, v3, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_81

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_2a

    goto :goto_81

    :cond_2a
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_37
    :goto_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_37

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5e
    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    if-eqz v4, :cond_5e

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v5, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5e

    :cond_7c
    invoke-virtual {p1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_37

    :cond_80
    return-object p1

    :cond_81
    :goto_81
    return-object v1
.end method

.method private V(Lorg/json/JSONObject;)Lcom/huawei/hms/ads/App;
    .registers 5

    if-eqz p1, :cond_2c

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "version"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pkgname"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2c

    :cond_26
    new-instance v2, Lcom/huawei/hms/ads/App;

    invoke-direct {v2, p1, v0, v1}, Lcom/huawei/hms/ads/App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_2c
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public abstract Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public I(Ljava/lang/String;)Landroid/location/Location;
    .registers 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "location"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_54

    const-string v1, "latitude"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "longitude"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_54

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_54

    const-string v2, "^[-+]?[0-9]*\\.?[0-9]+$"

    invoke-static {v2, v1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_54

    invoke-static {v2, p1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_35

    goto :goto_54

    :cond_35
    new-instance v0, Landroid/location/Location;

    const-string v2, ""

    invoke-direct {v0, v2}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    new-instance v1, Ljava/math/BigDecimal;

    invoke-direct {v1, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLongitude(D)V

    :cond_54
    :goto_54
    return-object v0
.end method

.method public I(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam;
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/AdParam$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AdParam$Builder;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/huawei/hms/ads/af;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/RequestOptions$Builder;Lcom/huawei/hms/ads/AdParam$Builder;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/AdParam$Builder;->build()Lcom/huawei/hms/ads/AdParam;

    move-result-object p1

    return-object p1
.end method

.method public V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions;
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/huawei/hms/ads/af;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/RequestOptions$Builder;Lcom/huawei/hms/ads/AdParam$Builder;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->build()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p1

    return-object p1
.end method

.method public Z(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/af$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/hms/ads/af$1;-><init>(Lcom/huawei/hms/ads/af;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.af.AnonymousClass1 (com.huawei.hms.ads.af$1)
.class Lcom/huawei/hms/ads/af$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/hms/ads/af;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/af;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/af$1;->Z:Lcom/huawei/hms/ads/af;

    iput-object p2, p0, Lcom/huawei/hms/ads/af$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/af$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/af$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/af$1;->Z:Lcom/huawei/hms/ads/af;

    iget-object v1, p0, Lcom/huawei/hms/ads/af$1;->Code:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/af$1;->V:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/ads/af$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/ads/af;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception v0

    const-string v1, "JsbBaseAdRequest"

    const-string v2, "executeInNetworkThread exception"

    const/4 v3, 0x5

    invoke-static {v3, v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/af$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/af$1;->Z:Lcom/huawei/hms/ads/af;

    iget-object v2, v2, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    const/4 v4, -0x1

    invoke-static {v1, v2, v4, v0, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
