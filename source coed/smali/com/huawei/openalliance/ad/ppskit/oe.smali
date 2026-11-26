###### Class com.huawei.openalliance.ad.ppskit.oe (com.huawei.openalliance.ad.ppskit.oe)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/oe;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p2    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .param p3    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ot;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "consentConfigServer"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigRsp;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p2    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "consentSync"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncRsp;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p2    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "oaidPortrait"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitRsp;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p3    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Z
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ok;
        .end annotation
    .end param
    .param p2    # Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p3    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "appInsListConfigServer"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Z
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ok;
        .end annotation
    .end param
    .param p2    # Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p3    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .param p4    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ot;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "exSplashConfig"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigRsp;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .param p1    # Z
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ok;
        .end annotation
    .end param
    .param p2    # Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oi;
        .end annotation
    .end param
    .param p3    # Ljava/util/Map;
        .annotation runtime Lcom/huawei/openalliance/ad/ppskit/om;
        .end annotation
    .end param
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/oo;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/ou;
        a = "kitConfigServer"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;",
            ">;"
        }
    .end annotation
.end method
