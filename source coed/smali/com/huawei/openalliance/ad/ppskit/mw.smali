###### Class com.huawei.openalliance.ad.ppskit.mw (com.huawei.openalliance.ad.ppskit.mw)
.class public Lcom/huawei/openalliance/ad/ppskit/mw;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nd;


# static fields
.field private static final a:Ljava/lang/String; = "NetworkKitHttpClient"


# instance fields
.field private b:Lcom/huawei/hms/network/httpclient/HttpClient;


# direct methods
.method public constructor <init>(III)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->callTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->connectTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->readTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mo;->a()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p2

    if-eqz p2, :cond_2b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mo;->b()Ljavax/net/ssl/X509TrustManager;

    move-result-object p2

    if-eqz p2, :cond_2b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mo;->a()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mo;->b()Ljavax/net/ssl/X509TrustManager;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    :cond_2b
    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->build()Lcom/huawei/hms/network/httpclient/HttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw;->b:Lcom/huawei/hms/network/httpclient/HttpClient;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/nf;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request;
    .registers 9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nf;->b()Lcom/huawei/openalliance/ad/ppskit/nc;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mw;->b:Lcom/huawei/hms/network/httpclient/HttpClient;

    invoke-virtual {v1}, Lcom/huawei/hms/network/httpclient/HttpClient;->newRequest()Lcom/huawei/hms/network/httpclient/Request$Builder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nf;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/Request$Builder;->url(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/huawei/hms/network/httpclient/Request$Builder;->method(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nc;->a()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1f
    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1f

    invoke-virtual {v1, v3, v4}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    goto :goto_1f

    :cond_39
    const-string v0, "POST"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nf;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/network/base/common/RequestBodyProviders;->create(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/RequestBody;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/hms/network/httpclient/Request$Builder;->requestBody(Lcom/huawei/hms/network/httpclient/RequestBody;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_4c
    invoke-virtual {v1}, Lcom/huawei/hms/network/httpclient/Request$Builder;->build()Lcom/huawei/hms/network/httpclient/Request;

    move-result-object p1

    return-object p1
.end method

.method private a(Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/nc;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/nc;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getHeaders()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_33

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getHeaders()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_17

    :cond_33
    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getBody()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3b

    const/4 v1, 0x0

    goto :goto_45

    :cond_3b
    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getBody()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/network/httpclient/ResponseBody;

    invoke-virtual {v1}, Lcom/huawei/hms/network/httpclient/ResponseBody;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    :goto_45
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ng;

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getCode()I

    move-result v3

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/nb;

    invoke-direct {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/nb;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v0, v3, v4, p1}, Lcom/huawei/openalliance/ad/ppskit/ng;-><init>(Lcom/huawei/openalliance/ad/ppskit/nc;ILcom/huawei/openalliance/ad/ppskit/nb;Ljava/lang/String;)V

    return-object v2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/nf;)Lcom/huawei/openalliance/ad/ppskit/ng;
    .registers 3

    const-string v0, "POST"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/nf;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mw;->b:Lcom/huawei/hms/network/httpclient/HttpClient;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/network/httpclient/HttpClient;->newSubmit(Lcom/huawei/hms/network/httpclient/Request;)Lcom/huawei/hms/network/httpclient/Submit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Submit;->execute()Lcom/huawei/hms/network/httpclient/Response;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nf;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V
    .registers 4

    const-string v0, "GET"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/nf;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mw;->b:Lcom/huawei/hms/network/httpclient/HttpClient;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/network/httpclient/HttpClient;->newSubmit(Lcom/huawei/hms/network/httpclient/Request;)Lcom/huawei/hms/network/httpclient/Submit;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mw$1;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/mw$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V

    invoke-virtual {p1, v0}, Lcom/huawei/hms/network/httpclient/Submit;->enqueue(Lcom/huawei/hms/network/httpclient/Callback;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/nf;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/nf;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/nf;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nf;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V
    .registers 4

    const-string v0, "POST"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/nf;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mw;->b:Lcom/huawei/hms/network/httpclient/HttpClient;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/network/httpclient/HttpClient;->newSubmit(Lcom/huawei/hms/network/httpclient/Request;)Lcom/huawei/hms/network/httpclient/Submit;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mw$2;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/mw$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V

    invoke-virtual {p1, v0}, Lcom/huawei/hms/network/httpclient/Submit;->enqueue(Lcom/huawei/hms/network/httpclient/Callback;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mw.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mw$1)
.class Lcom/huawei/openalliance/ad/ppskit/mw$1;
.super Lcom/huawei/hms/network/httpclient/Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mw;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$1;->b:Lcom/huawei/openalliance/ad/ppskit/mw;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mw$1;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    invoke-direct {p0}, Lcom/huawei/hms/network/httpclient/Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/huawei/hms/network/httpclient/Submit;Ljava/lang/Throwable;)V
    .registers 5

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "NetworkKitHttpClient"

    const-string v1, "failed:%s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$1;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    if-eqz p1, :cond_1c

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nd$a;->a(Ljava/lang/Throwable;)V

    :cond_1c
    return-void
.end method

.method public onResponse(Lcom/huawei/hms/network/httpclient/Submit;Lcom/huawei/hms/network/httpclient/Response;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$1;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    if-eqz p1, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mw$1;->b:Lcom/huawei/openalliance/ad/ppskit/mw;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nd$a;->a(Lcom/huawei/openalliance/ad/ppskit/ng;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mw.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.mw$2)
.class Lcom/huawei/openalliance/ad/ppskit/mw$2;
.super Lcom/huawei/hms/network/httpclient/Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mw;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$2;->b:Lcom/huawei/openalliance/ad/ppskit/mw;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mw$2;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    invoke-direct {p0}, Lcom/huawei/hms/network/httpclient/Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/huawei/hms/network/httpclient/Submit;Ljava/lang/Throwable;)V
    .registers 5

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "NetworkKitHttpClient"

    const-string v1, "failed:%s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$2;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    if-eqz p1, :cond_1c

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nd$a;->a(Ljava/lang/Throwable;)V

    :cond_1c
    return-void
.end method

.method public onResponse(Lcom/huawei/hms/network/httpclient/Submit;Lcom/huawei/hms/network/httpclient/Response;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mw$2;->a:Lcom/huawei/openalliance/ad/ppskit/nd$a;

    if-eqz p1, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mw$2;->b:Lcom/huawei/openalliance/ad/ppskit/mw;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/mw;->a(Lcom/huawei/openalliance/ad/ppskit/mw;Lcom/huawei/hms/network/httpclient/Response;)Lcom/huawei/openalliance/ad/ppskit/ng;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nd$a;->a(Lcom/huawei/openalliance/ad/ppskit/ng;)V

    :cond_d
    return-void
.end method
