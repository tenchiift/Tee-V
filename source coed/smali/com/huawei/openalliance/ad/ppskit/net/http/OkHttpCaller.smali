###### Class com.huawei.openalliance.ad.ppskit.net.http.OkHttpCaller (com.huawei.openalliance.ad.ppskit.net.http.OkHttpCaller)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;
.super Lcom/huawei/openalliance/ad/ppskit/net/http/b;


# static fields
.field private static final b:Ljava/lang/String; = "OkHttpCaller"

.field private static volatile c:Lokhttp3/OkHttpClient;

.field private static volatile d:Lokhttp3/OkHttpClient;

.field private static volatile e:Lokhttp3/OkHttpClient;

.field private static final f:[B

.field private static volatile g:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->f:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Z)Lokhttp3/OkHttpClient;
    .registers 9

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->c:Lokhttp3/OkHttpClient;

    if-eqz v1, :cond_13

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->e:Lokhttp3/OkHttpClient;

    if-eqz v1, :cond_13

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->d:Lokhttp3/OkHttpClient;

    if-nez v1, :cond_88

    goto :goto_13

    :catchall_10
    move-exception p0

    goto/16 :goto_98

    :cond_13
    :goto_13
    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    new-instance v2, Lokhttp3/ConnectionPool;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const/16 v4, 0x8

    const-wide/16 v5, 0xa

    invoke-direct {v2, v4, v5, v6, v3}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c:I

    int-to-long v2, v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3, v4}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    sget-object v2, Lokhttp3/Protocol;->HTTP_2:Lokhttp3/Protocol;

    const/4 v3, 0x2

    new-array v3, v3, [Lokhttp3/Protocol;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    sget-object v5, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    const/4 v6, 0x1

    aput-object v5, v3, v6

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, Lokhttp3/OkHttpClient$Builder;->protocols(Ljava/util/List;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->i:Z

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Lokhttp3/OkHttpClient$Builder;ZZ)V
    :try_end_55
    .catchall {:try_start_3 .. :try_end_55} :catchall_10

    :try_start_55
    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->createDispatcher(Lokhttp3/Protocol;)Lokhttp3/Dispatcher;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;
    :try_end_5c
    .catchall {:try_start_55 .. :try_end_5c} :catchall_5d

    goto :goto_64

    :catchall_5d
    :try_start_5d
    const-string v2, "OkHttpCaller"

    const-string v3, "createDispatcher encounter exception"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_64
    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v2

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->c:Lokhttp3/OkHttpClient;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/j;

    invoke-direct {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/j;-><init>(Z)V

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->dns(Lokhttp3/Dns;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->d:Lokhttp3/OkHttpClient;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->c:Lokhttp3/OkHttpClient;

    invoke-virtual {v1}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    invoke-static {v1, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Lokhttp3/OkHttpClient$Builder;ZZ)V

    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->e:Lokhttp3/OkHttpClient;

    :cond_88
    if-eqz p1, :cond_8d

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->d:Lokhttp3/OkHttpClient;

    goto :goto_96

    :cond_8d
    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->g:Z

    if-eqz p0, :cond_94

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->e:Lokhttp3/OkHttpClient;

    goto :goto_96

    :cond_94
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->c:Lokhttp3/OkHttpClient;

    :goto_96
    monitor-exit v0

    return-object p0

    :goto_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_5d .. :try_end_99} :catchall_10

    throw p0
.end method

.method public static a()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->c:Lokhttp3/OkHttpClient;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lokhttp3/OkHttpClient;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->d:Lokhttp3/OkHttpClient;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lokhttp3/OkHttpClient;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->e:Lokhttp3/OkHttpClient;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lokhttp3/OkHttpClient;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/net/http/a;Lokhttp3/Request$Builder;)V
    .registers 6

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    if-eqz v0, :cond_f

    const-string v0, "Content-Encoding"

    invoke-virtual {p2, v0}, Lokhttp3/Request$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    const-string v2, "gzip"

    invoke-virtual {v1, v0, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_f
    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->h:Ljava/lang/String;

    if-eqz v0, :cond_18

    const-string v1, "Content-Type"

    invoke-virtual {p2, v1, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_18
    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    if-eqz p1, :cond_26

    array-length p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Content-Length"

    invoke-virtual {p2, v0, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_26
    return-void
.end method

.method private static a(Lokhttp3/OkHttpClient;)V
    .registers 1

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lokhttp3/OkHttpClient;->connectionPool()Lokhttp3/ConnectionPool;

    move-result-object p0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lokhttp3/ConnectionPool;->evictAll()V

    :cond_b
    return-void
.end method

.method private a(Lokhttp3/Request$Builder;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)V
    .registers 6

    const-string v0, "Accept-Encoding"

    const-string v1, "gzip"

    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    iget v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->i:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "User-Agent"

    invoke-virtual {p1, v1}, Lokhttp3/Request$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_21
    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->g:Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    if-eqz p2, :cond_4d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_31
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_31

    :cond_4d
    return-void
.end method

.method public static a(Z)V
    .registers 1

    sput-boolean p0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    return-void
.end method

.method private a(Lokhttp3/Response;)Z
    .registers 3

    const-string v0, "Content-Encoding"

    invoke-virtual {p1, v0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "gzip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;Z)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 28

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    const-string v9, "dns error"

    const-string v10, "http execute encounter %s - http code: %d"

    const-string v11, "end request"

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->a()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    :cond_15
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;-><init>()V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object v0

    iget-object v2, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->j:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c()Ljava/lang/String;

    move-result-object v0

    :goto_30
    iget-object v2, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    const/4 v13, 0x1

    if-eqz v2, :cond_3a

    array-length v2, v2

    if-lez v2, :cond_3a

    const/4 v2, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v2, 0x0

    :goto_3b
    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v14, "OkHttpCaller"

    if-eqz v4, :cond_4e

    const-string v0, "Server url is empty"

    invoke-static {v14, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_4e
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-direct {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lokhttp3/Request$Builder;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)V

    if-eqz v2, :cond_6e

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/a;Lokhttp3/Request$Builder;)V

    iget-object v5, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->h:Ljava/lang/String;

    invoke-static {v5}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v5

    iget-object v6, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    invoke-static {v5, v6}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object v5

    invoke-virtual {v4, v5}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    :cond_6e
    const/4 v15, 0x2

    const-wide/16 v16, 0x0

    :try_start_71
    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v7
    :try_end_79
    .catch Ljava/net/UnknownHostException; {:try_start_71 .. :try_end_79} :catch_2f5
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_71 .. :try_end_79} :catch_b5
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_79} :catch_2ef
    .catchall {:try_start_71 .. :try_end_79} :catchall_2e9

    if-eqz v7, :cond_eb

    :try_start_7b
    const-string v7, "execute, url:%s, headers:%s, bodyGzip:%s, body:%s"

    invoke-virtual {v4}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lokhttp3/Headers;->toMultimap()Ljava/util/Map;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v18

    iget-boolean v5, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    if-eqz v2, :cond_d8

    new-instance v2, Ljava/lang/String;

    iget-object v6, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B
    :try_end_95
    .catch Ljava/net/UnknownHostException; {:try_start_7b .. :try_end_95} :catch_d4
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_7b .. :try_end_95} :catch_b5
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_95} :catch_d0
    .catchall {:try_start_7b .. :try_end_95} :catchall_cc

    const/16 v20, 0x0

    :try_start_97
    const-string v12, "UTF-8"

    invoke-direct {v2, v6, v12}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_db

    :catchall_9d
    move-exception v0

    :goto_9e
    move-object v15, v14

    :goto_9f
    move-wide/from16 v5, v16

    :goto_a1
    const/4 v1, 0x0

    const/4 v4, -0x1

    const/4 v12, 0x0

    :goto_a4
    const/4 v13, 0x0

    :goto_a5
    const/16 v19, 0x0

    goto/16 :goto_2fb

    :catch_a9
    move-exception v0

    :goto_aa
    move-object v15, v14

    :goto_ab
    move-wide/from16 v5, v16

    :goto_ad
    const/4 v1, 0x0

    const/4 v4, -0x1

    const/4 v12, 0x0

    :goto_b0
    const/4 v13, 0x0

    :goto_b1
    const/16 v19, 0x0

    goto/16 :goto_33d

    :catch_b5
    move-exception v0

    move-object v15, v14

    move-wide/from16 v5, v16

    :goto_b9
    const/4 v1, 0x0

    const/4 v12, 0x0

    :goto_bb
    const/4 v13, 0x0

    :goto_bc
    const/16 v19, 0x0

    goto/16 :goto_381

    :catch_c0
    move-exception v0

    :goto_c1
    move-object v15, v14

    :goto_c2
    move-wide/from16 v5, v16

    :goto_c4
    const/4 v1, 0x0

    const/4 v4, -0x1

    const/4 v12, 0x0

    :goto_c7
    const/4 v13, 0x0

    :goto_c8
    const/16 v19, 0x0

    goto/16 :goto_3a5

    :catchall_cc
    move-exception v0

    const/16 v20, 0x0

    goto :goto_9e

    :catch_d0
    move-exception v0

    const/16 v20, 0x0

    goto :goto_aa

    :catch_d4
    move-exception v0

    const/16 v20, 0x0

    goto :goto_c1

    :cond_d8
    const/16 v20, 0x0

    const/4 v2, 0x0

    :goto_db
    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v0, v6, v20

    aput-object v18, v6, v13

    aput-object v5, v6, v15

    const/4 v0, 0x3

    aput-object v2, v6, v0

    invoke-static {v14, v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_ed

    :cond_eb
    const/16 v20, 0x0

    :goto_ed
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_f1
    .catch Ljava/net/UnknownHostException; {:try_start_97 .. :try_end_f1} :catch_c0
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_97 .. :try_end_f1} :catch_b5
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_f1} :catch_a9
    .catchall {:try_start_97 .. :try_end_f1} :catchall_9d

    move-object/from16 v2, p1

    move/from16 v0, p3

    :try_start_f5
    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Z)Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v12
    :try_end_101
    .catch Ljava/net/UnknownHostException; {:try_start_f5 .. :try_end_101} :catch_2e3
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_f5 .. :try_end_101} :catch_2dd
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_101} :catch_2d7
    .catchall {:try_start_f5 .. :try_end_101} :catchall_2d1

    :try_start_101
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0
    :try_end_105
    .catch Ljava/net/UnknownHostException; {:try_start_101 .. :try_end_105} :catch_2cc
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_101 .. :try_end_105} :catch_2c7
    .catch Ljava/io/IOException; {:try_start_101 .. :try_end_105} :catch_2c2
    .catchall {:try_start_101 .. :try_end_105} :catchall_2bd

    if-eqz v0, :cond_124

    :try_start_107
    const-string v0, "okResponse: %s"

    new-array v4, v13, [Ljava/lang/Object;

    aput-object v12, v4, v20

    invoke-static {v14, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_110
    .catch Ljava/net/UnknownHostException; {:try_start_107 .. :try_end_110} :catch_11f
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_107 .. :try_end_110} :catch_11b
    .catch Ljava/io/IOException; {:try_start_107 .. :try_end_110} :catch_116
    .catchall {:try_start_107 .. :try_end_110} :catchall_111

    goto :goto_124

    :catchall_111
    move-exception v0

    :goto_112
    move-object v15, v14

    :goto_113
    const/4 v1, 0x0

    const/4 v4, -0x1

    goto :goto_a4

    :catch_116
    move-exception v0

    :goto_117
    move-object v15, v14

    :goto_118
    const/4 v1, 0x0

    const/4 v4, -0x1

    goto :goto_b0

    :catch_11b
    move-exception v0

    :goto_11c
    move-object v15, v14

    :goto_11d
    const/4 v1, 0x0

    goto :goto_bb

    :catch_11f
    move-exception v0

    :goto_120
    move-object v15, v14

    :goto_121
    const/4 v1, 0x0

    const/4 v4, -0x1

    goto :goto_c7

    :cond_124
    :goto_124
    :try_start_124
    invoke-virtual {v12}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_128
    .catch Ljava/net/UnknownHostException; {:try_start_124 .. :try_end_128} :catch_2cc
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_124 .. :try_end_128} :catch_2c7
    .catch Ljava/io/IOException; {:try_start_124 .. :try_end_128} :catch_2c2
    .catchall {:try_start_124 .. :try_end_128} :catchall_2bd

    move-object/from16 v18, v14

    :try_start_12a
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v13

    invoke-virtual {v8, v13, v14}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(J)V

    invoke-virtual {v12}, Lokhttp3/Response;->code()I

    move-result v4
    :try_end_135
    .catch Ljava/net/UnknownHostException; {:try_start_12a .. :try_end_135} :catch_2b6
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_12a .. :try_end_135} :catch_29e
    .catch Ljava/io/IOException; {:try_start_12a .. :try_end_135} :catch_2af
    .catchall {:try_start_12a .. :try_end_135} :catchall_2a8

    :try_start_135
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(I)I

    move-result v7
    :try_end_139
    .catch Ljava/net/UnknownHostException; {:try_start_135 .. :try_end_139} :catch_2a3
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_135 .. :try_end_139} :catch_29e
    .catch Ljava/io/IOException; {:try_start_135 .. :try_end_139} :catch_299
    .catchall {:try_start_135 .. :try_end_139} :catchall_294

    const/16 v13, 0x8

    if-ne v13, v7, :cond_158

    const/4 v7, 0x1

    :try_start_13e
    invoke-virtual {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Z)V
    :try_end_141
    .catch Ljava/net/UnknownHostException; {:try_start_13e .. :try_end_141} :catch_152
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_13e .. :try_end_141} :catch_14e
    .catch Ljava/io/IOException; {:try_start_13e .. :try_end_141} :catch_148
    .catchall {:try_start_13e .. :try_end_141} :catchall_142

    goto :goto_158

    :catchall_142
    move-exception v0

    :goto_143
    move-object/from16 v15, v18

    const/4 v1, 0x0

    goto/16 :goto_a4

    :catch_148
    move-exception v0

    :goto_149
    move-object/from16 v15, v18

    const/4 v1, 0x0

    goto/16 :goto_b0

    :catch_14e
    move-exception v0

    :goto_14f
    move-object/from16 v15, v18

    goto :goto_11d

    :catch_152
    move-exception v0

    :goto_153
    move-object/from16 v15, v18

    const/4 v1, 0x0

    goto/16 :goto_c7

    :cond_158
    :goto_158
    :try_start_158
    invoke-virtual {v8, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v13
    :try_end_15f
    .catch Ljava/net/UnknownHostException; {:try_start_158 .. :try_end_15f} :catch_2a3
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_158 .. :try_end_15f} :catch_29e
    .catch Ljava/io/IOException; {:try_start_158 .. :try_end_15f} :catch_299
    .catchall {:try_start_158 .. :try_end_15f} :catchall_294

    :try_start_15f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v5, v6, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    invoke-direct {v1, v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lokhttp3/Response;)Z

    move-result v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2
    :try_end_16e
    .catch Ljava/net/UnknownHostException; {:try_start_15f .. :try_end_16e} :catch_28d
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_15f .. :try_end_16e} :catch_286
    .catch Ljava/io/IOException; {:try_start_15f .. :try_end_16e} :catch_27f
    .catchall {:try_start_15f .. :try_end_16e} :catchall_278

    if-eqz v2, :cond_1a5

    :try_start_170
    const-string v2, "isGzipInput: %s"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v7, 0x1

    new-array v14, v7, [Ljava/lang/Object;

    aput-object v3, v14, v20
    :try_end_17b
    .catch Ljava/net/UnknownHostException; {:try_start_170 .. :try_end_17b} :catch_1a1
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_170 .. :try_end_17b} :catch_19d
    .catch Ljava/io/IOException; {:try_start_170 .. :try_end_17b} :catch_199
    .catchall {:try_start_170 .. :try_end_17b} :catchall_195

    move-object/from16 v3, v18

    :try_start_17d
    invoke-static {v3, v2, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1a7

    :catchall_181
    move-exception v0

    :goto_182
    move-object v15, v3

    :goto_183
    const/4 v1, 0x0

    goto/16 :goto_a5

    :catch_186
    move-exception v0

    :goto_187
    move-object v15, v3

    :goto_188
    const/4 v1, 0x0

    goto/16 :goto_b1

    :catch_18b
    move-exception v0

    :goto_18c
    move-object v15, v3

    :goto_18d
    const/4 v1, 0x0

    goto/16 :goto_bc

    :catch_190
    move-exception v0

    :goto_191
    move-object v15, v3

    :goto_192
    const/4 v1, 0x0

    goto/16 :goto_c8

    :catchall_195
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_182

    :catch_199
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_187

    :catch_19d
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_18c

    :catch_1a1
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_191

    :cond_1a5
    move-object/from16 v3, v18

    :goto_1a7
    if-eqz v0, :cond_1b0

    new-instance v0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v0, v13}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1ae
    .catch Ljava/net/UnknownHostException; {:try_start_17d .. :try_end_1ae} :catch_190
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_17d .. :try_end_1ae} :catch_18b
    .catch Ljava/io/IOException; {:try_start_17d .. :try_end_1ae} :catch_186
    .catchall {:try_start_17d .. :try_end_1ae} :catchall_181

    move-object v14, v0

    goto :goto_1b1

    :cond_1b0
    const/4 v14, 0x0

    :goto_1b1
    if-eqz v14, :cond_1d8

    :try_start_1b3
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, v14}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1b8
    .catch Ljava/net/UnknownHostException; {:try_start_1b3 .. :try_end_1b8} :catch_1d1
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_1b3 .. :try_end_1b8} :catch_1ca
    .catch Ljava/io/IOException; {:try_start_1b3 .. :try_end_1b8} :catch_1c3
    .catchall {:try_start_1b3 .. :try_end_1b8} :catchall_1bc

    :goto_1b8
    move-object v2, v0

    move-wide/from16 v18, v5

    goto :goto_1de

    :catchall_1bc
    move-exception v0

    move-object v15, v3

    :goto_1be
    move-object/from16 v19, v14

    const/4 v1, 0x0

    goto/16 :goto_2fb

    :catch_1c3
    move-exception v0

    move-object v15, v3

    :goto_1c5
    move-object/from16 v19, v14

    const/4 v1, 0x0

    goto/16 :goto_33d

    :catch_1ca
    move-exception v0

    move-object v15, v3

    :goto_1cc
    move-object/from16 v19, v14

    const/4 v1, 0x0

    goto/16 :goto_381

    :catch_1d1
    move-exception v0

    move-object v15, v3

    :goto_1d3
    move-object/from16 v19, v14

    const/4 v1, 0x0

    goto/16 :goto_3a5

    :cond_1d8
    :try_start_1d8
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1dd
    .catch Ljava/net/UnknownHostException; {:try_start_1d8 .. :try_end_1dd} :catch_272
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_1d8 .. :try_end_1dd} :catch_26c
    .catch Ljava/io/IOException; {:try_start_1d8 .. :try_end_1dd} :catch_266
    .catchall {:try_start_1d8 .. :try_end_1dd} :catchall_260

    goto :goto_1b8

    :goto_1de
    :try_start_1de
    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c()J

    move-result-wide v6
    :try_end_1e2
    .catch Ljava/net/UnknownHostException; {:try_start_1de .. :try_end_1e2} :catch_25a
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_1de .. :try_end_1e2} :catch_254
    .catch Ljava/io/IOException; {:try_start_1de .. :try_end_1e2} :catch_24e
    .catchall {:try_start_1de .. :try_end_1e2} :catchall_248

    move-object v5, v2

    move-object v15, v3

    move-wide/from16 v22, v18

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    :try_start_1ea
    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/net/http/Response;)J

    move-result-wide v6

    sub-long v0, v6, v22

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v6

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->e(J)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;-><init>()V

    const-string v1, "dl-from"

    invoke-virtual {v12, v1}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;->a(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    iget-boolean v0, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(Z)V
    :try_end_211
    .catch Ljava/net/UnknownHostException; {:try_start_1ea .. :try_end_211} :catch_240
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_1ea .. :try_end_211} :catch_238
    .catch Ljava/io/IOException; {:try_start_1ea .. :try_end_211} :catch_230
    .catchall {:try_start_1ea .. :try_end_211} :catchall_228

    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v14}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v0, :cond_224

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a()V

    :cond_224
    invoke-static {v15, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :catchall_228
    move-exception v0

    :goto_229
    move-object v1, v5

    move-object/from16 v19, v14

    move-wide/from16 v5, v22

    goto/16 :goto_2fb

    :catch_230
    move-exception v0

    :goto_231
    move-object v1, v5

    move-object/from16 v19, v14

    move-wide/from16 v5, v22

    goto/16 :goto_33d

    :catch_238
    move-exception v0

    :goto_239
    move-object v1, v5

    move-object/from16 v19, v14

    move-wide/from16 v5, v22

    goto/16 :goto_381

    :catch_240
    move-exception v0

    :goto_241
    move-object v1, v5

    move-object/from16 v19, v14

    move-wide/from16 v5, v22

    goto/16 :goto_3a5

    :catchall_248
    move-exception v0

    move-object v5, v2

    move-object v15, v3

    move-wide/from16 v22, v18

    goto :goto_229

    :catch_24e
    move-exception v0

    move-object v5, v2

    move-object v15, v3

    move-wide/from16 v22, v18

    goto :goto_231

    :catch_254
    move-exception v0

    move-object v5, v2

    move-object v15, v3

    move-wide/from16 v22, v18

    goto :goto_239

    :catch_25a
    move-exception v0

    move-object v5, v2

    move-object v15, v3

    move-wide/from16 v22, v18

    goto :goto_241

    :catchall_260
    move-exception v0

    move-object v15, v3

    move-wide/from16 v22, v5

    goto/16 :goto_1be

    :catch_266
    move-exception v0

    move-object v15, v3

    move-wide/from16 v22, v5

    goto/16 :goto_1c5

    :catch_26c
    move-exception v0

    move-object v15, v3

    move-wide/from16 v22, v5

    goto/16 :goto_1cc

    :catch_272
    move-exception v0

    move-object v15, v3

    move-wide/from16 v22, v5

    goto/16 :goto_1d3

    :catchall_278
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_183

    :catch_27f
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_188

    :catch_286
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_18d

    :catch_28d
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_192

    :catchall_294
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_143

    :catch_299
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_149

    :catch_29e
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_14f

    :catch_2a3
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_153

    :catchall_2a8
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_113

    :catch_2af
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_118

    :catch_2b6
    move-exception v0

    move-wide/from16 v22, v5

    move-object/from16 v15, v18

    goto/16 :goto_121

    :catchall_2bd
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_112

    :catch_2c2
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_117

    :catch_2c7
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_11c

    :catch_2cc
    move-exception v0

    move-wide/from16 v22, v5

    goto/16 :goto_120

    :catchall_2d1
    move-exception v0

    move-wide/from16 v22, v5

    move-object v15, v14

    goto/16 :goto_a1

    :catch_2d7
    move-exception v0

    move-wide/from16 v22, v5

    move-object v15, v14

    goto/16 :goto_ad

    :catch_2dd
    move-exception v0

    move-wide/from16 v22, v5

    move-object v15, v14

    goto/16 :goto_b9

    :catch_2e3
    move-exception v0

    move-wide/from16 v22, v5

    move-object v15, v14

    goto/16 :goto_c4

    :catchall_2e9
    move-exception v0

    move-object v15, v14

    const/16 v20, 0x0

    goto/16 :goto_9f

    :catch_2ef
    move-exception v0

    move-object v15, v14

    const/16 v20, 0x0

    goto/16 :goto_ab

    :catch_2f5
    move-exception v0

    move-object v15, v14

    const/16 v20, 0x0

    goto/16 :goto_c2

    :goto_2fb
    :try_start_2fb
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v20

    const/16 v21, 0x1

    aput-object v3, v4, v21

    invoke-static {v15, v10, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v5, v16

    if-lez v0, :cond_325

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v5, v6, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V
    :try_end_321
    .catchall {:try_start_2fb .. :try_end_321} :catchall_322

    goto :goto_325

    :catchall_322
    move-exception v0

    goto/16 :goto_3f3

    :cond_325
    :goto_325
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v0, :cond_338

    :goto_335
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a()V

    :cond_338
    invoke-static {v15, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3f2

    :goto_33d
    :try_start_33d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v20

    const/16 v21, 0x1

    aput-object v3, v4, v21

    invoke-static {v15, v10, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v2, v5, v16

    if-lez v2, :cond_363

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v5, v6, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    :cond_363
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_370

    invoke-static {v15, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-virtual {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Z)V
    :try_end_370
    .catchall {:try_start_33d .. :try_end_370} :catchall_322

    :cond_370
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v0, :cond_338

    goto :goto_335

    :goto_381
    :try_start_381
    const-string v2, "http execute encounter SSLConfigException"

    invoke-static {v15, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v5, v16

    if-lez v0, :cond_394

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v5, v6, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V
    :try_end_394
    .catchall {:try_start_381 .. :try_end_394} :catchall_322

    :cond_394
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v0, :cond_338

    goto :goto_335

    :goto_3a5
    :try_start_3a5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v20

    const/16 v21, 0x1

    aput-object v3, v4, v21

    invoke-static {v15, v10, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(Ljava/lang/String;)V

    cmp-long v2, v5, v16

    if-lez v2, :cond_3d3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v5, v6, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    :cond_3d3
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_3e0

    invoke-static {v15, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-virtual {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Z)V
    :try_end_3e0
    .catchall {:try_start_3a5 .. :try_end_3e0} :catchall_322

    :cond_3e0
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v0, :cond_338

    goto/16 :goto_335

    :goto_3f2
    return-object v8

    :goto_3f3
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-boolean v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->g:Z

    if-eqz v1, :cond_406

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a()V

    :cond_406
    invoke-static {v15, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;Z)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->e()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;Z)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(I)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->e()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->a()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->b()Ljava/lang/String;

    move-result-object p2

    goto :goto_46

    :cond_2b
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;-><init>()V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object v0

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->j:Ljava/util/List;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c()Ljava/lang/String;

    move-result-object p2

    :goto_46
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a(Ljava/lang/String;)V

    :cond_51
    return-object p1

    :cond_52
    return-object v0
.end method
