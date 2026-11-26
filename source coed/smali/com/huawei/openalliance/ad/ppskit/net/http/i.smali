###### Class com.huawei.openalliance.ad.ppskit.net.http.i (com.huawei.openalliance.ad.ppskit.net.http.i)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/i;
.super Lcom/huawei/openalliance/ad/ppskit/net/http/b;


# static fields
.field private static final b:Ljava/lang/String; = "NetworkKitCaller"

.field private static c:Lcom/huawei/hms/network/httpclient/HttpClient;

.field private static d:Lcom/huawei/hms/network/httpclient/HttpClient;

.field private static final e:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->e:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Lcom/huawei/hms/network/httpclient/Request$Builder;Lcom/huawei/openalliance/ad/ppskit/net/http/a;Z)V
    .registers 8

    const-string v0, "Accept-Encoding"

    const-string v1, "gzip"

    invoke-virtual {p1, v0, v1}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    iget v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->i:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    const-string v2, "User-Agent"

    invoke-virtual {p1, v2}, Lcom/huawei/hms/network/httpclient/Request$Builder;->removeHeader(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    move-result-object v3

    invoke-virtual {v3, v2, v0}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_21
    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->g:Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    goto :goto_31

    :cond_4d
    if-eqz p3, :cond_6f

    iget-boolean p3, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    if-eqz p3, :cond_58

    const-string p3, "Content-Encoding"

    invoke-virtual {p1, p3, v1}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_58
    iget-object p3, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->h:Ljava/lang/String;

    if-eqz p3, :cond_61

    const-string v0, "Content-Type"

    invoke-virtual {p1, v0, p3}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_61
    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    if-eqz p2, :cond_6f

    array-length p2, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "Content-Length"

    invoke-virtual {p1, p3, p2}, Lcom/huawei/hms/network/httpclient/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_6f
    return-void
.end method

.method private a(Lcom/huawei/hms/network/httpclient/Response;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/hms/network/httpclient/Response<",
            "Lcom/huawei/hms/network/httpclient/ResponseBody;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/huawei/hms/network/httpclient/Response;->getHeaders()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_3f

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_3f

    const-string v0, "Content-Encoding"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_23

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/List;

    :cond_23
    if-eqz v1, :cond_3f

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "gzip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 p1, 0x1

    return p1

    :cond_3f
    const/4 p1, 0x0

    return p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;)Lcom/huawei/hms/network/httpclient/HttpClient;
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->c:Lcom/huawei/hms/network/httpclient/HttpClient;

    if-eqz v1, :cond_e

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->d:Lcom/huawei/hms/network/httpclient/HttpClient;

    if-nez v1, :cond_58

    goto :goto_e

    :catchall_c
    move-exception p1

    goto :goto_63

    :cond_e
    :goto_e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    iget-boolean v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->j:Z

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a(Landroid/content/Context;Z)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c:I

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->readTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b:I

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->connectTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget-boolean v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->j:Z

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->enableQuic(Z)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget-boolean v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->i:Z

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Lcom/huawei/hms/network/httpclient/HttpClient$Builder;ZZ)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    invoke-virtual {v1}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->build()Lcom/huawei/hms/network/httpclient/HttpClient;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->c:Lcom/huawei/hms/network/httpclient/HttpClient;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    iget-boolean v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->j:Z

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a(Landroid/content/Context;Z)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c:I

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->readTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b:I

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->connectTimeout(I)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    iget-boolean v2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->j:Z

    invoke-virtual {v1, v2}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->enableQuic(Z)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Lcom/huawei/hms/network/httpclient/HttpClient$Builder;ZZ)Lcom/huawei/hms/network/httpclient/HttpClient$Builder;

    invoke-virtual {v1}, Lcom/huawei/hms/network/httpclient/HttpClient$Builder;->build()Lcom/huawei/hms/network/httpclient/HttpClient;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->d:Lcom/huawei/hms/network/httpclient/HttpClient;

    :cond_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_c

    iget-boolean p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->g:Z

    if-eqz p1, :cond_60

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->d:Lcom/huawei/hms/network/httpclient/HttpClient;

    return-object p1

    :cond_60
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->c:Lcom/huawei/hms/network/httpclient/HttpClient;

    return-object p1

    :goto_63
    :try_start_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_c

    throw p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;)V
    .registers 5

    const-string v0, "preCreateHttpClient."

    const-string v1, "NetworkKitCaller"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_7
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;)Lcom/huawei/hms/network/httpclient/HttpClient;
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "preCreateHttpClient error: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    const-string v9, "http execute encounter %s - http code: %d"

    const-string v10, "end request"

    const-string v0, "httpclient_execute response code: "

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;)Lcom/huawei/hms/network/httpclient/HttpClient;

    move-result-object v2

    const-string v11, "NetworkKitCaller"

    if-nez v2, :cond_1d

    const-string v0, "create httpClient failed."

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_1d
    invoke-virtual/range {p0 .. p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v12, 0x1

    new-array v6, v12, [Ljava/lang/Object;

    const/4 v13, 0x0

    aput-object v5, v6, v13

    const-string v5, "execute url: %s"

    invoke-static {v11, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3c

    const-string v0, "Server url is empty"

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_3c
    iget-object v5, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    if-eqz v5, :cond_45

    array-length v5, v5

    if-lez v5, :cond_45

    const/4 v5, 0x1

    goto :goto_46

    :cond_45
    const/4 v5, 0x0

    :goto_46
    invoke-virtual {v2}, Lcom/huawei/hms/network/httpclient/HttpClient;->newRequest()Lcom/huawei/hms/network/httpclient/Request$Builder;

    move-result-object v6

    iget-object v7, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->f:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/huawei/hms/network/httpclient/Request$Builder;->method(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    invoke-virtual {v6, v4}, Lcom/huawei/hms/network/httpclient/Request$Builder;->url(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    invoke-direct {v1, v6, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->a(Lcom/huawei/hms/network/httpclient/Request$Builder;Lcom/huawei/openalliance/ad/ppskit/net/http/a;Z)V

    if-eqz v5, :cond_62

    iget-object v7, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->h:Ljava/lang/String;

    iget-object v14, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    invoke-static {v7, v14}, Lcom/huawei/hms/network/base/common/RequestBodyProviders;->create(Ljava/lang/String;[B)Lcom/huawei/hms/network/httpclient/RequestBody;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/huawei/hms/network/httpclient/Request$Builder;->requestBody(Lcom/huawei/hms/network/httpclient/RequestBody;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    :cond_62
    const-string v7, "Accept-Encoding"

    invoke-virtual {v6, v7}, Lcom/huawei/hms/network/httpclient/Request$Builder;->removeHeader(Ljava/lang/String;)Lcom/huawei/hms/network/httpclient/Request$Builder;

    move-result-object v6

    invoke-virtual {v6}, Lcom/huawei/hms/network/httpclient/Request$Builder;->build()Lcom/huawei/hms/network/httpclient/Request;

    move-result-object v6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v7

    if-eqz v7, :cond_aa

    invoke-virtual {v6}, Lcom/huawei/hms/network/httpclient/Request;->getHeaders()Ljava/util/Map;

    move-result-object v7

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    const/16 v16, 0x0

    iget-boolean v13, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    if-eqz v5, :cond_92

    new-instance v5, Ljava/lang/String;

    const/16 v17, 0x0

    iget-object v15, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    const/16 v18, 0x2

    const-string v14, "UTF-8"

    invoke-direct {v5, v15, v14}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_98

    :cond_92
    const/16 v17, 0x0

    const/16 v18, 0x2

    move-object/from16 v5, v17

    :goto_98
    const/4 v14, 0x4

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v4, v14, v16

    aput-object v7, v14, v12

    aput-object v13, v14, v18

    const/4 v4, 0x3

    aput-object v5, v14, v4

    const-string v4, "execute, url:%s, headers:%s, bodyGzip:%s, body:%s"

    invoke-static {v11, v4, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b0

    :cond_aa
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x2

    :goto_b0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide/16 v19, 0x0

    const/4 v4, -0x1

    :try_start_b7
    invoke-virtual {v2, v6}, Lcom/huawei/hms/network/httpclient/HttpClient;->newSubmit(Lcom/huawei/hms/network/httpclient/Request;)Lcom/huawei/hms/network/httpclient/Submit;

    move-result-object v15

    invoke-virtual {v15}, Lcom/huawei/hms/network/httpclient/Submit;->execute()Lcom/huawei/hms/network/httpclient/Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/network/httpclient/Response;->getCode()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/hms/network/httpclient/Response;->getBody()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/network/httpclient/ResponseBody;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(I)I

    move-result v5

    const/16 v6, 0x8

    if-ne v6, v5, :cond_f3

    invoke-virtual {v8, v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Z)V

    goto :goto_f3

    :catchall_e4
    move-exception v0

    move-object/from16 v15, v17

    goto/16 :goto_1e3

    :catch_e9
    move-exception v0

    move-object/from16 v15, v17

    goto/16 :goto_214

    :catch_ee
    move-exception v0

    move-object/from16 v15, v17

    goto/16 :goto_24c

    :cond_f3
    :goto_f3
    invoke-virtual {v8, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v8, v13, v14, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    if-nez v0, :cond_10e

    const-string v0, "response error, no response body"

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_104
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_b7 .. :try_end_104} :catch_ee
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_104} :catch_e9
    .catchall {:try_start_b7 .. :try_end_104} :catchall_e4

    invoke-static/range {v17 .. v17}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v17 .. v17}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_10e
    :try_start_10e
    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/ResponseBody;->getContentLength()J

    move-result-wide v5

    invoke-virtual {v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(J)V

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/ResponseBody;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_119
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_10e .. :try_end_119} :catch_ee
    .catch Ljava/io/IOException; {:try_start_10e .. :try_end_119} :catch_e9
    .catchall {:try_start_10e .. :try_end_119} :catchall_e4

    :try_start_119
    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->a(Lcom/huawei/hms/network/httpclient/Response;)Z

    move-result v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2
    :try_end_121
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_119 .. :try_end_121} :catch_1df
    .catch Ljava/io/IOException; {:try_start_119 .. :try_end_121} :catch_1db
    .catchall {:try_start_119 .. :try_end_121} :catchall_1d7

    if-eqz v2, :cond_13d

    :try_start_123
    const-string v2, "isGzipInput: %s"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v6, v12, [Ljava/lang/Object;

    aput-object v0, v6, v16

    invoke-static {v11, v2, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_130
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_123 .. :try_end_130} :catch_139
    .catch Ljava/io/IOException; {:try_start_123 .. :try_end_130} :catch_135
    .catchall {:try_start_123 .. :try_end_130} :catchall_131

    goto :goto_13d

    :catchall_131
    move-exception v0

    move-object v15, v5

    goto/16 :goto_1e3

    :catch_135
    move-exception v0

    move-object v15, v5

    goto/16 :goto_214

    :catch_139
    move-exception v0

    move-object v15, v5

    goto/16 :goto_24c

    :cond_13d
    :goto_13d
    :try_start_13d
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_142
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_13d .. :try_end_142} :catch_1df
    .catch Ljava/io/IOException; {:try_start_13d .. :try_end_142} :catch_1db
    .catchall {:try_start_13d .. :try_end_142} :catchall_1d7

    :try_start_142
    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c()J

    move-result-wide v6
    :try_end_146
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_142 .. :try_end_146} :catch_1d2
    .catch Ljava/io/IOException; {:try_start_142 .. :try_end_146} :catch_1cd
    .catchall {:try_start_142 .. :try_end_146} :catchall_1c8

    move-object/from16 v21, v5

    move-object v5, v2

    move-object/from16 v2, p1

    :try_start_14b
    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/net/http/Response;)J

    move-result-wide v6

    sub-long v0, v6, v13

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v6

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->e(J)V

    iget-boolean v0, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(Z)V

    invoke-virtual {v15}, Lcom/huawei/hms/network/httpclient/Submit;->getRequestFinishedInfo()Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;

    move-result-object v0

    if-eqz v0, :cond_1be

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;->getMetrics()Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$Metrics;

    move-result-object v1

    if-eqz v1, :cond_1be

    const-string v1, "req protocol: %s"

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;->getMetrics()Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$Metrics;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$Metrics;->getProtocol()Ljava/lang/String;

    move-result-object v2

    new-array v3, v12, [Ljava/lang/Object;

    aput-object v2, v3, v16

    invoke-static {v11, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "req url: %s"

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    new-array v3, v12, [Ljava/lang/Object;

    aput-object v2, v3, v16

    invoke-static {v11, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "req delay: %s"

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;->getMetricsTime()Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$MetricsTime;

    move-result-object v2

    if-nez v2, :cond_196

    const-wide/16 v2, -0x1

    goto :goto_19e

    :cond_196
    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo;->getMetricsTime()Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$MetricsTime;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/network/httpclient/RequestFinishedInfo$MetricsTime;->getTotalTime()J

    move-result-wide v2

    :goto_19e
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v2, v12, [Ljava/lang/Object;

    aput-object v0, v2, v16

    invoke-static {v11, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1a9
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_14b .. :try_end_1a9} :catch_1b7
    .catch Ljava/io/IOException; {:try_start_14b .. :try_end_1a9} :catch_1b0
    .catchall {:try_start_14b .. :try_end_1a9} :catchall_1aa

    goto :goto_1be

    :catchall_1aa
    move-exception v0

    :goto_1ab
    move-object/from16 v17, v5

    :goto_1ad
    move-object/from16 v15, v21

    goto :goto_1e3

    :catch_1b0
    move-exception v0

    :goto_1b1
    move-object/from16 v17, v5

    :goto_1b3
    move-object/from16 v15, v21

    goto/16 :goto_214

    :catch_1b7
    move-exception v0

    :goto_1b8
    move-object/from16 v17, v5

    :goto_1ba
    move-object/from16 v15, v21

    goto/16 :goto_24c

    :cond_1be
    :goto_1be
    invoke-static/range {v21 .. v21}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :catchall_1c8
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v2

    goto :goto_1ab

    :catch_1cd
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v2

    goto :goto_1b1

    :catch_1d2
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v2

    goto :goto_1b8

    :catchall_1d7
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_1ad

    :catch_1db
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_1b3

    :catch_1df
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_1ba

    :goto_1e3
    :try_start_1e3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v16

    aput-object v2, v3, v12

    invoke-static {v11, v9, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v13, v19

    if-lez v0, :cond_20a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :goto_204
    invoke-virtual {v8, v13, v14, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V
    :try_end_207
    .catchall {:try_start_1e3 .. :try_end_207} :catchall_208

    goto :goto_20a

    :catchall_208
    move-exception v0

    goto :goto_25e

    :cond_20a
    :goto_20a
    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v17 .. v17}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25d

    :goto_214
    :try_start_214
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v16

    aput-object v2, v3, v12

    invoke-static {v11, v9, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "http execute encounter IOException"

    invoke-static {v11, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v1, v13, v19

    if-lez v1, :cond_23d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v8, v13, v14, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    :cond_23d
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_20a

    const-string v0, "dns error"

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Z)V

    goto :goto_20a

    :goto_24c
    const-string v1, "http execute encounter SSLConfigException"

    invoke-static {v11, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v13, v19

    if-lez v0, :cond_20a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0
    :try_end_25c
    .catchall {:try_start_214 .. :try_end_25c} :catchall_208

    goto :goto_204

    :goto_25d
    return-object v8

    :goto_25e
    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v17 .. v17}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method
