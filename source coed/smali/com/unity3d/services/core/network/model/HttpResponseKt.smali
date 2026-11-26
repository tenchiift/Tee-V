###### Class com.unity3d.services.core.network.model.HttpResponseKt (com.unity3d.services.core.network.model.HttpResponseKt)
.class public final Lcom/unity3d/services/core/network/model/HttpResponseKt;
.super Ljava/lang/Object;


# direct methods
.method public static final isSuccessful(Lcom/unity3d/services/core/network/model/HttpResponse;)Z
    .registers 3

    invoke-virtual {p0}, Lcom/unity3d/services/core/network/model/HttpResponse;->getStatusCode()I

    move-result p0

    const/16 v0, 0xc8

    const/4 v1, 0x0

    if-gt v0, p0, :cond_f

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    return v1
.end method

.method public static final toHttpResponse(Lcom/unity3d/ads/core/data/model/exception/UnityAdsNetworkException;)Lcom/unity3d/services/core/network/model/HttpResponse;
    .registers 12

    new-instance v0, Lcom/unity3d/services/core/network/model/HttpResponse;

    invoke-virtual {p0}, Lcom/unity3d/ads/core/data/model/exception/UnityAdsNetworkException;->getCode()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v2, v1

    goto :goto_12

    :cond_e
    const/16 v1, 0x208

    const/16 v2, 0x208

    :goto_12
    invoke-virtual {p0}, Lcom/unity3d/ads/core/data/model/exception/UnityAdsNetworkException;->getUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    if-nez v1, :cond_1c

    move-object v4, v3

    goto :goto_1d

    :cond_1c
    move-object v4, v1

    :goto_1d
    invoke-virtual {p0}, Lcom/unity3d/ads/core/data/model/exception/UnityAdsNetworkException;->getProtocol()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_25

    move-object v5, v3

    goto :goto_26

    :cond_25
    move-object v5, v1

    :goto_26
    invoke-virtual {p0}, Lcom/unity3d/ads/core/data/model/exception/UnityAdsNetworkException;->getClient()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2e

    const-string p0, "unknown"

    :cond_2e
    move-object v6, p0

    const/16 v9, 0x40

    const/4 v10, 0x0

    const-string v1, ""

    sget-object v3, Ldc/v;->a:Ldc/v;

    const-wide/16 v7, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/unity3d/services/core/network/model/HttpResponse;-><init>(Ljava/lang/Object;ILjava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/g;)V

    return-object v0
.end method
