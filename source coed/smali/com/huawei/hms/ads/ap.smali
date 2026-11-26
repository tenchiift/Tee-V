###### Class com.huawei.hms.ads.ap (com.huawei.hms.ads.ap)
.class public Lcom/huawei/hms/ads/ap;
.super Lcom/huawei/hms/ads/ag;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.consent.query"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 4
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

    invoke-static {p1}, Lcom/huawei/hms/ads/consent/inter/Consent;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/ads/consent/inter/Consent;

    move-result-object p1

    new-instance p2, Lcom/huawei/hms/ads/ap$1;

    invoke-direct {p2, p0, p3}, Lcom/huawei/hms/ads/ap$1;-><init>(Lcom/huawei/hms/ads/ap;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    nop

    return-void
.end method

###### Class com.huawei.hms.ads.ap.AnonymousClass1 (com.huawei.hms.ads.ap$1)
.class Lcom/huawei/hms/ads/ap$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/consent/inter/ConsentUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Lcom/huawei/hms/ads/ap;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ap;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ap$1;->V:Lcom/huawei/hms/ads/ap;

    iput-object p2, p0, Lcom/huawei/hms/ads/ap$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ap$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ap$1;->V:Lcom/huawei/hms/ads/ap;

    invoke-static {v1}, Lcom/huawei/hms/ads/ap;->I(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbbe

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, p1, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method public onSuccess(Lcom/huawei/hms/ads/consent/constant/ConsentStatus;ZLjava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/hms/ads/consent/constant/ConsentStatus;",
            "Z",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/consent/bean/AdProvider;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x1

    :try_start_6
    const-string v2, "consentStatus"

    invoke-virtual {p1}, Lcom/huawei/hms/ads/consent/constant/ConsentStatus;->getValue()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "isNeedConsent"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_5e

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/hms/ads/consent/bean/AdProvider;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    if-eqz p3, :cond_5a

    const-string v3, "id"

    invoke-virtual {p3}, Lcom/huawei/hms/ads/consent/bean/AdProvider;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "name"

    invoke-virtual {p3}, Lcom/huawei/hms/ads/consent/bean/AdProvider;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "serviceArea"

    invoke-virtual {p3}, Lcom/huawei/hms/ads/consent/bean/AdProvider;->getServiceArea()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "privacyPolicyUrl"

    invoke-virtual {p3}, Lcom/huawei/hms/ads/consent/bean/AdProvider;->getPrivacyPolicyUrl()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, v3, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5a
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_23

    :cond_5e
    const-string p2, "adProviders"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/huawei/hms/ads/ap$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object p2, p0, Lcom/huawei/hms/ads/ap$1;->V:Lcom/huawei/hms/ads/ap;

    invoke-static {p2}, Lcom/huawei/hms/ads/ap;->Code(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const/16 v0, 0x3e8

    invoke-static {p1, p2, v0, p3, v1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V
    :try_end_74
    .catchall {:try_start_6 .. :try_end_74} :catchall_75

    return-void

    :catchall_75
    iget-object p1, p0, Lcom/huawei/hms/ads/ap$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object p2, p0, Lcom/huawei/hms/ads/ap$1;->V:Lcom/huawei/hms/ads/ap;

    invoke-static {p2}, Lcom/huawei/hms/ads/ap;->V(Lcom/huawei/hms/ads/ap;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0xbbe

    const-string v0, "consent info is null"

    invoke-static {p1, p2, p3, v0, v1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
