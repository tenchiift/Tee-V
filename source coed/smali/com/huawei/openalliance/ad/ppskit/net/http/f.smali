###### Class com.huawei.openalliance.ad.ppskit.net.http.f (com.huawei.openalliance.ad.ppskit.net.http.f)
.class Lcom/huawei/openalliance/ad/ppskit/net/http/f;
.super Lcom/huawei/openalliance/ad/ppskit/net/http/b;


# static fields
.field private static final b:Ljava/lang/String; = "HttpUrlConnectionCaller"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ZLcom/huawei/openalliance/ad/ppskit/net/http/d;)Ljava/net/HttpURLConnection;
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "HttpUrlConnectionCaller"

    const-string v2, "createConnection: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iget-boolean v0, p4, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->g:Z

    iget-boolean v1, p4, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->i:Z

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Ljava/net/HttpURLConnection;ZZ)V

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->f:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    iget v0, p4, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget p4, p4, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c:I

    invoke-virtual {p1, p4}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {p1, p3}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/f;->a(Ljava/net/HttpURLConnection;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)V

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/net/http/a;Ljava/net/HttpURLConnection;)V
    .registers 5

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    if-eqz v0, :cond_b

    const-string v0, "Content-Encoding"

    const-string v1, "gzip"

    invoke-virtual {p2, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->h:Ljava/lang/String;

    if-eqz v0, :cond_14

    const-string v1, "Content-Type"

    invoke-virtual {p2, v1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    if-eqz p1, :cond_22

    array-length p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Content-Length"

    invoke-virtual {p2, v0, p1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method private a(Ljava/net/HttpURLConnection;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)V
    .registers 5

    const-string v0, "Accept-Encoding"

    const-string v1, "gzip"

    invoke-virtual {p1, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->i:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "User-Agent"

    invoke-virtual {p1, v1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->g:Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    if-eqz p2, :cond_49

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :cond_49
    return-void
.end method

.method private a(Ljava/net/URLConnection;)Z
    .registers 3

    const-string v0, "Content-Encoding"

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12

    const-string v0, "gzip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    const-string v9, "http execute encounter %s - http code: %d"

    const-string v10, "close connection"

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->a()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    :cond_13
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;-><init>()V

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object v0

    iget-object v2, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->j:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c()Ljava/lang/String;

    move-result-object v0

    :goto_2e
    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v11, "HttpUrlConnectionCaller"

    if-eqz v2, :cond_41

    const-string v0, "Server url is empty"

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_41
    iget-object v2, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    if-eqz v2, :cond_4a

    array-length v2, v2

    if-lez v2, :cond_4a

    const/4 v2, 0x1

    goto :goto_4b

    :cond_4a
    const/4 v2, 0x0

    :goto_4b
    const/4 v14, 0x2

    move-object/from16 v6, p1

    :try_start_4e
    invoke-direct {v1, v0, v3, v2, v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/f;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ZLcom/huawei/openalliance/ad/ppskit/net/http/d;)Ljava/net/HttpURLConnection;

    move-result-object v7
    :try_end_52
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_4e .. :try_end_52} :catch_2c3
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_52} :catch_294
    .catchall {:try_start_4e .. :try_end_52} :catchall_24e

    const/16 v17, 0x0

    const/16 v18, 0x1

    :try_start_56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12
    :try_end_5a
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_56 .. :try_end_5a} :catch_246
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5a} :catch_23e
    .catchall {:try_start_56 .. :try_end_5a} :catchall_236

    if-eqz v2, :cond_a8

    :try_start_5c
    invoke-direct {v1, v3, v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/f;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/a;Ljava/net/HttpURLConnection;)V

    new-instance v2, Ljava/io/BufferedOutputStream;

    invoke-virtual {v7}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_68
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_5c .. :try_end_68} :catch_a4
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_68} :catch_a0
    .catchall {:try_start_5c .. :try_end_68} :catchall_9c

    :try_start_68
    iget-object v0, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->k:[B

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_70
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_68 .. :try_end_70} :catch_8f
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_70} :catch_81
    .catchall {:try_start_68 .. :try_end_70} :catchall_73

    move-object/from16 v19, v2

    goto :goto_aa

    :catchall_73
    move-exception v0

    move-object v4, v2

    move-object v15, v7

    :goto_76
    const/4 v5, -0x1

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    goto/16 :goto_25b

    :catch_81
    move-exception v0

    move-object v4, v2

    move-object v15, v7

    :goto_84
    const/4 v5, -0x1

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    goto/16 :goto_2a2

    :catch_8f
    move-exception v0

    move-object v4, v2

    move-object v15, v7

    :goto_92
    const/16 v16, 0x0

    :goto_94
    const/16 v20, 0x0

    :goto_96
    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    goto/16 :goto_2cc

    :catchall_9c
    move-exception v0

    move-object v15, v7

    const/4 v4, 0x0

    goto :goto_76

    :catch_a0
    move-exception v0

    move-object v15, v7

    const/4 v4, 0x0

    goto :goto_84

    :catch_a4
    move-exception v0

    move-object v15, v7

    const/4 v4, 0x0

    goto :goto_92

    :cond_a8
    const/16 v19, 0x0

    :goto_aa
    :try_start_aa
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_ac
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_aa .. :try_end_ac} :catch_21d
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_ac} :catch_22e
    .catchall {:try_start_aa .. :try_end_ac} :catchall_226

    const/16 v2, 0x18

    if-lt v0, v2, :cond_c7

    :try_start_b0
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(J)V
    :try_end_b7
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_b0 .. :try_end_b7} :catch_c2
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_b7} :catch_bd
    .catchall {:try_start_b0 .. :try_end_b7} :catchall_b8

    goto :goto_cf

    :catchall_b8
    move-exception v0

    move-object v15, v7

    move-object/from16 v4, v19

    goto :goto_76

    :catch_bd
    move-exception v0

    move-object v15, v7

    move-object/from16 v4, v19

    goto :goto_84

    :catch_c2
    move-exception v0

    move-object v15, v7

    move-object/from16 v4, v19

    goto :goto_92

    :cond_c7
    :try_start_c7
    invoke-virtual {v7}, Ljava/net/URLConnection;->getContentLength()I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(J)V

    :goto_cf
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4
    :try_end_d3
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_c7 .. :try_end_d3} :catch_21d
    .catch Ljava/io/IOException; {:try_start_c7 .. :try_end_d3} :catch_22e
    .catchall {:try_start_c7 .. :try_end_d3} :catchall_226

    :try_start_d3
    invoke-virtual {v8, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-virtual {v7}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_da
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_d3 .. :try_end_da} :catch_21d
    .catch Ljava/io/IOException; {:try_start_d3 .. :try_end_da} :catch_213
    .catchall {:try_start_d3 .. :try_end_da} :catchall_209

    :try_start_da
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v8, v12, v13, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V

    invoke-direct {v1, v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/f;->a(Ljava/net/URLConnection;)Z

    move-result v0
    :try_end_e5
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_da .. :try_end_e5} :catch_1fe
    .catch Ljava/io/IOException; {:try_start_da .. :try_end_e5} :catch_1f2
    .catchall {:try_start_da .. :try_end_e5} :catchall_1e6

    if-eqz v0, :cond_113

    :try_start_e7
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v0, v5}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_ec
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_e7 .. :try_end_ec} :catch_10c
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_ec} :catch_fd
    .catchall {:try_start_e7 .. :try_end_ec} :catchall_ee

    move-object v2, v0

    goto :goto_114

    :catchall_ee
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    const/16 v20, 0x0

    :goto_f4
    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    :goto_f8
    move v5, v4

    move-object/from16 v4, v19

    goto/16 :goto_25b

    :catch_fd
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    const/16 v20, 0x0

    :goto_103
    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    :goto_107
    move v5, v4

    move-object/from16 v4, v19

    goto/16 :goto_2a2

    :catch_10c
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    move-object/from16 v4, v19

    goto :goto_94

    :cond_113
    const/4 v2, 0x0

    :goto_114
    if-eqz v2, :cond_137

    :try_start_116
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_11b
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_116 .. :try_end_11b} :catch_12d
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_11b} :catch_126
    .catchall {:try_start_116 .. :try_end_11b} :catchall_11f

    :goto_11b
    move-object v3, v0

    move-object/from16 v20, v7

    goto :goto_13d

    :catchall_11f
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    goto :goto_f4

    :catch_126
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    goto :goto_103

    :catch_12d
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    move-object/from16 v4, v19

    goto/16 :goto_96

    :cond_137
    :try_start_137
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_13c
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_137 .. :try_end_13c} :catch_1d8
    .catch Ljava/io/IOException; {:try_start_137 .. :try_end_13c} :catch_1c9
    .catchall {:try_start_137 .. :try_end_13c} :catchall_1ba

    goto :goto_11b

    :goto_13d
    :try_start_13d
    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c()J

    move-result-wide v6
    :try_end_141
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_13d .. :try_end_141} :catch_1af
    .catch Ljava/io/IOException; {:try_start_13d .. :try_end_141} :catch_1a4
    .catchall {:try_start_13d .. :try_end_141} :catchall_199

    move-object/from16 v16, v5

    move-object/from16 v15, v20

    const-wide/16 v22, 0x0

    move-object/from16 v20, v2

    move-object v5, v3

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    :try_start_14e
    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/net/http/Response;)J

    move-result-wide v6

    sub-long v0, v6, v12

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v6

    invoke-virtual {v8, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->e(J)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;-><init>()V

    const-string v1, "dl-from"

    invoke-virtual {v15, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;->a(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    iget-boolean v0, v3, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->l:Z

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(Z)V
    :try_end_175
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_14e .. :try_end_175} :catch_192
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_175} :catch_18d
    .catchall {:try_start_14e .. :try_end_175} :catchall_188

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v16 .. v16}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v20 .. v20}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/net/HttpURLConnection;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :catchall_188
    move-exception v0

    :goto_189
    move-object/from16 v21, v5

    goto/16 :goto_f8

    :catch_18d
    move-exception v0

    :goto_18e
    move-object/from16 v21, v5

    goto/16 :goto_107

    :catch_192
    move-exception v0

    :goto_193
    move-object/from16 v21, v5

    move-object/from16 v4, v19

    goto/16 :goto_2cc

    :catchall_199
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v15, v20

    const-wide/16 v22, 0x0

    move-object/from16 v20, v2

    move-object v5, v3

    goto :goto_189

    :catch_1a4
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v15, v20

    const-wide/16 v22, 0x0

    move-object/from16 v20, v2

    move-object v5, v3

    goto :goto_18e

    :catch_1af
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v15, v20

    const-wide/16 v22, 0x0

    move-object/from16 v20, v2

    move-object v5, v3

    goto :goto_193

    :catchall_1ba
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_1c5
    const/16 v21, 0x0

    goto/16 :goto_25b

    :catch_1c9
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_1d4
    const/16 v21, 0x0

    goto/16 :goto_2a2

    :catch_1d8
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-object/from16 v4, v19

    :goto_1e2
    const/16 v21, 0x0

    goto/16 :goto_2cc

    :catchall_1e6
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_1ef
    const/16 v20, 0x0

    goto :goto_1c5

    :catch_1f2
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_1fb
    const/16 v20, 0x0

    goto :goto_1d4

    :catch_1fe
    move-exception v0

    move-object/from16 v16, v5

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-object/from16 v4, v19

    :goto_206
    const/16 v20, 0x0

    goto :goto_1e2

    :catchall_209
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_210
    const/16 v16, 0x0

    goto :goto_1ef

    :catch_213
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move v5, v4

    move-object/from16 v4, v19

    :goto_21a
    const/16 v16, 0x0

    goto :goto_1fb

    :catch_21d
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-object/from16 v4, v19

    :goto_223
    const/16 v16, 0x0

    goto :goto_206

    :catchall_226
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-object/from16 v4, v19

    :goto_22c
    const/4 v5, -0x1

    goto :goto_210

    :catch_22e
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-object/from16 v4, v19

    :goto_234
    const/4 v5, -0x1

    goto :goto_21a

    :catchall_236
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    goto :goto_22c

    :catch_23e
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    goto :goto_234

    :catch_246
    move-exception v0

    move-object v15, v7

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    goto :goto_223

    :catchall_24e
    move-exception v0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v15, 0x0

    goto :goto_210

    :goto_25b
    :try_start_25b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v14, [Ljava/lang/Object;

    aput-object v1, v3, v17

    aput-object v2, v3, v18

    invoke-static {v11, v9, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v12, v22

    if-lez v0, :cond_281

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :goto_27b
    invoke-virtual {v8, v12, v13, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(JJ)V
    :try_end_27e
    .catchall {:try_start_25b .. :try_end_27e} :catchall_27f

    goto :goto_281

    :catchall_27f
    move-exception v0

    goto :goto_2de

    :cond_281
    :goto_281
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v16 .. v16}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v20 .. v20}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v21 .. v21}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/net/HttpURLConnection;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2dd

    :catch_294
    move-exception v0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v15, 0x0

    goto/16 :goto_21a

    :goto_2a2
    :try_start_2a2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v14, [Ljava/lang/Object;

    aput-object v1, v3, v17

    aput-object v2, v3, v18

    invoke-static {v11, v9, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v12, v22

    if-lez v0, :cond_281

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_27b

    :catch_2c3
    move-exception v0

    const-wide/16 v22, 0x0

    move-wide/from16 v12, v22

    const/4 v4, 0x0

    const/4 v15, 0x0

    goto/16 :goto_223

    :goto_2cc
    const-string v1, "http execute encounter SSLConfigException"

    invoke-static {v11, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    cmp-long v0, v12, v22

    if-lez v0, :cond_281

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0
    :try_end_2dc
    .catchall {:try_start_2a2 .. :try_end_2dc} :catchall_27f

    goto :goto_27b

    :goto_2dd
    return-object v8

    :goto_2de
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v16 .. v16}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v20 .. v20}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v21 .. v21}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/net/HttpURLConnection;)V

    invoke-static {v11, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method
