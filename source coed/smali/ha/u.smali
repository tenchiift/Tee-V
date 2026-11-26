###### Class ha.u (ha.u)
.class public final Lha/u;
.super Ljava/lang/Object;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;

.field public c:Lcom/huawei/openalliance/ad/ppskit/kd;


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Lha/u;->a:Landroid/content/Context;

    :try_start_2
    invoke-static {}, Lcom/huawei/hms/core/common/CoreApiClient;->getInstance()Lcom/huawei/hms/core/common/CoreApiClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/core/common/CoreApiClient;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "PPS"

    invoke-static {v1, v2}, Lcom/huawei/hms/account/sdk/internal/AccountKitInnerApiHelper;->getApi(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/account/sdk/AccountKitInnerApi;

    move-result-object v1

    new-instance v2, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;

    invoke-direct {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;-><init>()V

    invoke-virtual {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;->requestAccessToken()Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;->requestCountryCode()Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;->requestUid()Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions$Builder;->build()Lcom/huawei/hms/account/sdk/entity/SignInOptions;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/account/sdk/entity/SignInOptions;->getScopes()Ljava/util/Set;

    move-result-object v3

    const v4, 0x7f1301ff

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const v4, 0x7f130247

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/huawei/hms/account/sdk/entity/SignInBackendReq;

    invoke-static {}, Lcom/huawei/hms/core/common/CoreApiClient;->getInstance()Lcom/huawei/hms/core/common/CoreApiClient;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/hms/core/common/CoreApiClient;->getAppID()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/huawei/hms/core/common/CoreApiClient;->getInstance()Lcom/huawei/hms/core/common/CoreApiClient;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/hms/core/common/CoreApiClient;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4, v2}, Lcom/huawei/hms/account/sdk/entity/SignInBackendReq;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/hms/account/sdk/entity/SignInOptions;)V

    new-instance v2, Lha/u$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v0, v2}, Lcom/huawei/hms/account/sdk/AccountKitInnerApi;->signInBackend(Lcom/huawei/hms/account/sdk/entity/SignInBackendReq;Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback;)V
    :try_end_5a
    .catchall {:try_start_2 .. :try_end_5a} :catchall_5b

    return-void

    :catchall_5b
    const-string v0, "OaidPortraitRequester"

    const-string v1, "load access token error."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class ha.u.a (ha.u$a)
.class public final Lha/u$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback<",
        "Lcom/huawei/hms/account/sdk/entity/SignInResult;",
        ">;"
    }
.end annotation
