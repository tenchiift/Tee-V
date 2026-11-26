###### Class com.huawei.openalliance.ad.ppskit.handlers.b (com.huawei.openalliance.ad.ppskit.handlers.b)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/b;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AdRecommendEngineCaller"

.field private static volatile b:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/ads/adsrec/recall/AdRecallParam;
    .registers 3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/ads/adsrec/recall/AdRecallParam;

    move-result-object p2

    if-eqz p2, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->cj(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;->setLocalRecallMaxCount(Ljava/lang/Integer;)V

    :cond_15
    return-object p2
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/ads/adsrec/recall/AdRecallParam;
    .registers 10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    const-string v1, "AdRecommendEngineCaller"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    const-string p0, "compose param - app is null"

    :goto_b
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->k()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_20

    const-string p0, "slots is empty"

    goto :goto_b

    :cond_20
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x3

    move-object v7, v2

    const/4 v8, 0x3

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v7, :cond_4a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->f()Ljava/lang/Integer;

    move-result-object v2

    move-object v7, v2

    :cond_4a
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->d()I

    move-result v8

    goto :goto_30

    :cond_4f
    new-instance v3, Lcom/huawei/ads/adsrec/recall/AdRecallParam;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->s()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v3 .. v8}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;I)V

    return-object v3
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/util/List;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/huawei/ads/adsrec/recall/AdRecallParam;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x3

    move-object v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;I)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_16

    invoke-virtual {v0, p5}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;->setAllowedTradeModes(Ljava/util/List;)V

    :cond_16
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;->setLocalRecallMaxCount(Ljava/lang/Integer;)V

    new-instance p1, Lcom/huawei/ads/adsrec/AdRecommendEngine;

    invoke-direct {p1, p0}, Lcom/huawei/ads/adsrec/AdRecommendEngine;-><init>(Landroid/content/Context;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/16 p3, 0xc8

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/huawei/ads/adsrec/AdRecommendEngine;->recallAdsViaApi(Lcom/huawei/ads/adsrec/recall/AdRecallParam;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    const-string p3, "AdRecommendEngineCaller"

    const-string p4, "api request for fat recall result: %s"

    invoke-static {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Lorg/json/JSONObject;)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    invoke-static {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/ads/adsrec/recall/AdRecallParam;

    move-result-object v6

    const-string v8, "AdRecommendEngineCaller"

    if-nez v6, :cond_13

    const-string p0, "request ads param is null"

    invoke-static {v8, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_13
    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/16 v2, 0xc8

    invoke-virtual {v7, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/ads/adsrec/recall/AdRecallParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    const-string p3, "recall result: %s"

    invoke-static {v8, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, -0x1

    if-nez p0, :cond_36

    invoke-virtual {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    :cond_36
    const-class p3, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    new-array p2, p2, [Ljava/lang/Class;

    invoke-static {v2, p0, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v7, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Object;)V

    if-eqz p0, :cond_4d

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/String;)V

    goto :goto_50

    :cond_4d
    invoke-virtual {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    :goto_50
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide p0

    sub-long/2addr p0, v0

    invoke-virtual {v7, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->h(J)V

    return-object v7
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/util/List;I)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    move-object v2, p4

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/ads/adsrec/recall/AdRecallParam;

    move-result-object p4

    const-string v3, "AdRecommendEngineCaller"

    if-nez p4, :cond_14

    const-string p0, "request ads param is null"

    invoke-static {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_14
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-virtual {p4, p5}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;->setLocalRecallMaxCount(Ljava/lang/Integer;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p5

    if-nez p5, :cond_24

    invoke-virtual {p4, v2}, Lcom/huawei/ads/adsrec/recall/AdRecallParam;->setAllowedTradeModes(Ljava/util/List;)V

    :cond_24
    new-instance p5, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p5}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/16 v2, 0xc8

    invoke-virtual {p5, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-static/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/ads/adsrec/recall/AdRecallParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    const-string p2, "request for fat recall result: %s"

    invoke-static {v3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p5, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide p0

    sub-long/2addr p0, v0

    invoke-virtual {p5, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->h(J)V

    return-object p5
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/ads/adsrec/recall/AdRecallParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)Lorg/json/JSONObject;
    .registers 13

    new-instance v0, Lcom/huawei/ads/adsrec/AdRecommendEngine;

    invoke-direct {v0, p0}, Lcom/huawei/ads/adsrec/AdRecommendEngine;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    invoke-virtual {v0, p4, v1}, Lcom/huawei/ads/adsrec/AdRecommendEngine;->recallAds(Lcom/huawei/ads/adsrec/recall/AdRecallParam;Lcom/huawei/ads/adsrec/recall/IAdRequestDelegate;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static a()V
    .registers 1

    new-instance v0, Lcom/huawei/ads/fund/util/AsyncExec$ExecutorFactory;

    invoke-direct {v0}, Lcom/huawei/ads/fund/util/AsyncExec$ExecutorFactory;-><init>()V

    nop

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->g()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/e;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "AdRecommendEngineCaller"

    if-nez v1, :cond_14

    const-string p0, "no need report to rec engine"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v1, v3

    const-string v3, "post ad affair to rec engine: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/huawei/ads/adsrec/AdRecommendEngine;

    invoke-direct {v1, p0}, Lcom/huawei/ads/adsrec/AdRecommendEngine;-><init>(Landroid/content/Context;)V

    new-instance p0, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    invoke-direct {p0}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setPkgName(Ljava/lang/String;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setSlotId(Ljava/lang/String;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setContentId(Ljava/lang/String;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setShowId(Ljava/lang/String;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->e()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setShowDuration(Ljava/lang/Long;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->f()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setMaxShowRatio(Ljava/lang/Integer;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setEventType(Ljava/lang/String;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->h()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->setEventTime(Ljava/lang/Long;)Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;

    invoke-virtual {p0}, Lcom/huawei/ads/adsrec/bean/AdAffair$Builder;->build()Lcom/huawei/ads/adsrec/bean/AdAffair;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/huawei/ads/adsrec/AdRecommendEngine;->postAdAffair(Lcom/huawei/ads/adsrec/bean/AdAffair;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Lorg/json/JSONObject;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_7

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    return-void

    :cond_7
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x1

    :try_start_1
    const-class v1, Lcom/huawei/ads/adsrec/AdRecommendEngine;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->b(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_7

    return v0

    :catchall_7
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string p0, "AdRecommendEngineCaller"

    const-string v1, "check ad rec engine error:%s"

    invoke-static {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private static declared-synchronized b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/handlers/b;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->b:Z

    if-nez v1, :cond_1d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ab;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a()V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->b:Z

    const-string v1, "AdRecommendEngineCaller"

    const-string v2, "common lib inited"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    goto :goto_1d

    :catchall_1b
    move-exception p0

    goto :goto_1f

    :cond_1d
    :goto_1d
    monitor-exit v0

    return-void

    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1b

    throw p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.b.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.b$1)
.class final Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/ads/adsrec/recall/IAdRequestDelegate;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->e:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public requestAd()Ljava/lang/String;
    .registers 5

    const-string v0, "AdRecommendEngineCaller"

    const-string v1, "do ad request"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/b$1;->e:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
