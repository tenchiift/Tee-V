###### Class com.huawei.openalliance.ad.ppskit.jn (com.huawei.openalliance.ad.ppskit.jn)
.class public Lcom/huawei/openalliance/ad/ppskit/jn;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/huawei/openalliance/ad/ppskit/jn;

.field private static final b:[B


# instance fields
.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/openalliance/ad/ppskit/jo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/jn;->b:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->e:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jo;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jo;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->f:Lcom/huawei/openalliance/ad/ppskit/jo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jn;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jn;->b()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jn;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/jn;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/jn;->a:Lcom/huawei/openalliance/ad/ppskit/jn;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jn;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/jn;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/jn;->a:Lcom/huawei/openalliance/ad/ppskit/jn;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/jn;->a:Lcom/huawei/openalliance/ad/ppskit/jn;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private a()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "adxServer"

    const-string v2, "adxBaseUrl"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "installAuthServer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "analyticsServer"

    const-string v3, "esBaseUrl"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "appDataServer"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "eventServer"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "oaidPortrait"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "configServer"

    const-string v4, "sdkServerBaseUrl"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "consentConfigServer"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "kitConfigServer"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "exSplashConfig"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "permissionServer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "appInsListConfigServer"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "consentSync"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "amsServer"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "h5Server"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "adxServerTv"

    const-string v2, "adxBaseUrlTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "analyticsServerTv"

    const-string v2, "esBaseUrlTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "eventServerTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "configServerTv"

    const-string v2, "sdkServerBaseUrlTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "kitConfigServerTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "amsServerTv"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "h5ServerTv"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "complainH5Server"

    const-string v2, "complainH5ServerBaseUrl"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    const-string v1, "privacyCenterServer"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private b()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "adxServer"

    const-string v2, "/result.ad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "installAuthServer"

    const-string v3, "/installAuth"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "analyticsServer"

    const-string v3, "/contserver/reportException/action"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "appDataServer"

    const-string v4, "/contserver/reportAppData"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "eventServer"

    const-string v4, "/contserver/newcontent/action"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "oaidPortrait"

    const-string v5, "/contserver/queryUserProfileInfo"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "configServer"

    const-string v5, "/sdkserver/query"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "consentConfigServer"

    const-string v6, "/sdkserver/consentlookup"

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "kitConfigServer"

    const-string v6, "/sdkserver/ppsKitConfig"

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "appInsListConfigServer"

    const-string v7, "/sdkserver/appInsListConfig"

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "exSplashConfig"

    const-string v7, "/sdkserver/exSplashConfig"

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "permissionServer"

    const-string v7, "/queryPermission"

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "consentSync"

    const-string v7, "/contserver/syncConsent"

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "complainH5Server"

    const-string v7, "?lang="

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "adxServerTv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "analyticsServerTv"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "eventServerTv"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "configServerTv"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    const-string v1, "kitConfigServerTv"

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->f:Lcom/huawei/openalliance/ad/ppskit/jo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/jo;->a()Z

    move-result v0

    if-eqz v0, :cond_b

    if-nez p2, :cond_b

    return-object p1

    :cond_b
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->f:Lcom/huawei/openalliance/ad/ppskit/jo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/jo;->a()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    if-nez p2, :cond_d

    return-object v1

    :cond_d
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1c

    return-object v1

    :cond_1c
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jn;->d:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method
