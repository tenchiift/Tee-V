###### Class com.unity3d.ads.core.domain.om.AndroidOmInteraction (com.unity3d.ads.core.domain.om.AndroidOmInteraction)
.class public abstract Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/core/domain/om/OmInteraction;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getCreativeType(Lorg/json/JSONObject;)Loa/f;
    .registers 3

    const-string v0, "creativeType"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_29

    const/4 v0, 0x2

    if-eq p1, v0, :cond_26

    const/4 v0, 0x3

    if-eq p1, v0, :cond_23

    const/4 v0, 0x4

    if-eq p1, v0, :cond_20

    const/4 v0, 0x5

    if-ne p1, v0, :cond_18

    sget-object p1, Loa/f;->f:Loa/f;

    return-object p1

    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid creativeType"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_20
    sget-object p1, Loa/f;->e:Loa/f;

    return-object p1

    :cond_23
    sget-object p1, Loa/f;->d:Loa/f;

    return-object p1

    :cond_26
    sget-object p1, Loa/f;->c:Loa/f;

    return-object p1

    :cond_29
    sget-object p1, Loa/f;->b:Loa/f;

    return-object p1
.end method

.method private final getImpressionType(Lorg/json/JSONObject;)Loa/g;
    .registers 3

    const-string v0, "impressionType"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    packed-switch p1, :pswitch_data_2a

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid impressionType"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_11
    sget-object p1, Loa/g;->i:Loa/g;

    return-object p1

    :pswitch_14
    sget-object p1, Loa/g;->h:Loa/g;

    return-object p1

    :pswitch_17
    sget-object p1, Loa/g;->g:Loa/g;

    return-object p1

    :pswitch_1a
    sget-object p1, Loa/g;->f:Loa/g;

    return-object p1

    :pswitch_1d
    sget-object p1, Loa/g;->e:Loa/g;

    return-object p1

    :pswitch_20
    sget-object p1, Loa/g;->d:Loa/g;

    return-object p1

    :pswitch_23
    sget-object p1, Loa/g;->c:Loa/g;

    return-object p1

    :pswitch_26
    sget-object p1, Loa/g;->b:Loa/g;

    return-object p1

    nop

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
    .end packed-switch
.end method

.method private final getImpressionsOwner(Lorg/json/JSONObject;)Loa/i;
    .registers 4

    sget-object v0, Loa/i;->d:Loa/i;

    :try_start_2
    const-string v1, "impressionOwner"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1a

    const/4 v1, 0x3

    if-ne p1, v1, :cond_12

    return-object v0

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid impressionOwner"

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    sget-object p1, Loa/i;->b:Loa/i;

    return-object p1

    :cond_1d
    sget-object p1, Loa/i;->c:Loa/i;
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_1f} :catch_20

    return-object p1

    :catch_20
    return-object v0
.end method

.method private final getMediaEventsOwner(Lorg/json/JSONObject;)Loa/i;
    .registers 4

    sget-object v0, Loa/i;->d:Loa/i;

    :try_start_2
    const-string v1, "mediaEventsOwner"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1a

    const/4 v1, 0x3

    if-ne p1, v1, :cond_12

    return-object v0

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid mediaEventsOwner"

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    sget-object p1, Loa/i;->b:Loa/i;

    return-object p1

    :cond_1d
    sget-object p1, Loa/i;->c:Loa/i;
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_1f} :catch_20

    return-object p1

    :catch_20
    return-object v0
.end method

.method private final getVideoEventsOwner(Lorg/json/JSONObject;)Loa/i;
    .registers 4

    sget-object v0, Loa/i;->d:Loa/i;

    :try_start_2
    const-string v1, "videoEventsOwner"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1a

    const/4 v1, 0x3

    if-ne p1, v1, :cond_12

    return-object v0

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid videoEventsOwner"

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    sget-object p1, Loa/i;->b:Loa/i;

    return-object p1

    :cond_1d
    sget-object p1, Loa/i;->c:Loa/i;
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_1f} :catch_20

    return-object p1

    :catch_20
    return-object v0
.end method


# virtual methods
.method public getOMidOptions(Lorg/json/JSONObject;)Lcom/unity3d/ads/core/data/model/OmidOptions;
    .registers 10

    new-instance v0, Lcom/unity3d/ads/core/data/model/OmidOptions;

    const-string v1, "isolateVerificationScripts"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, p1}, Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;->getImpressionsOwner(Lorg/json/JSONObject;)Loa/i;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;->getVideoEventsOwner(Lorg/json/JSONObject;)Loa/i;

    move-result-object v3

    const-string v4, "customReferenceData"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;->getImpressionType(Lorg/json/JSONObject;)Loa/g;

    move-result-object v5

    invoke-direct {p0, p1}, Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;->getCreativeType(Lorg/json/JSONObject;)Loa/f;

    move-result-object v6

    invoke-direct {p0, p1}, Lcom/unity3d/ads/core/domain/om/AndroidOmInteraction;->getMediaEventsOwner(Lorg/json/JSONObject;)Loa/i;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lcom/unity3d/ads/core/data/model/OmidOptions;-><init>(ZLoa/i;Loa/i;Ljava/lang/String;Loa/g;Loa/f;Loa/i;)V

    return-object v0
.end method

.method public getWebview(Lcom/unity3d/ads/core/data/model/AdObject;)Landroid/webkit/WebView;
    .registers 3

    invoke-virtual {p1}, Lcom/unity3d/ads/core/data/model/AdObject;->getAdPlayer()Lcom/unity3d/ads/adplayer/AdPlayer;

    move-result-object p1

    instance-of v0, p1, Lcom/unity3d/ads/adplayer/AndroidFullscreenWebViewAdPlayer;

    if-eqz v0, :cond_13

    check-cast p1, Lcom/unity3d/ads/adplayer/AndroidFullscreenWebViewAdPlayer;

    invoke-virtual {p1}, Lcom/unity3d/ads/adplayer/AndroidFullscreenWebViewAdPlayer;->getWebViewContainer()Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    return-object p1

    :cond_13
    instance-of v0, p1, Lcom/unity3d/ads/adplayer/AndroidEmbeddableWebViewAdPlayer;

    if-eqz v0, :cond_22

    check-cast p1, Lcom/unity3d/ads/adplayer/AndroidEmbeddableWebViewAdPlayer;

    invoke-virtual {p1}, Lcom/unity3d/ads/adplayer/AndroidEmbeddableWebViewAdPlayer;->getWebViewContainer()Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    return-object p1

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method
