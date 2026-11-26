###### Class ff.k (ff.k)
.class public final Lff/k;
.super Ljava/lang/Object;

# interfaces
.implements Lff/b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lff/k;->a:Landroid/content/Context;

    iput-object p3, p0, Lff/k;->b:Ljava/lang/String;

    iput p2, p0, Lff/k;->c:I

    return-void
.end method

.method public static b(Ljava/net/HttpURLConnection;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p1, v0, :cond_b

    invoke-static {}, Landroid/net/TrafficStats;->getThreadStatsTag()I

    move-result v1

    invoke-static {p1}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    goto :goto_c

    :cond_b
    const/4 v1, -0x1

    :goto_c
    const/16 p1, 0x17

    :try_start_e
    invoke-virtual {p0}, Ljava/net/URLConnection;->connect()V
    :try_end_11
    .catch Ljava/lang/SecurityException; {:try_start_e .. :try_end_11} :catch_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_11} :catch_31
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_11} :catch_19
    .catchall {:try_start_e .. :try_end_11} :catchall_17

    if-eq v1, v0, :cond_16

    invoke-static {v1}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    :cond_16
    return-void

    :catchall_17
    move-exception p0

    goto :goto_70

    :catch_19
    move-exception p0

    :try_start_1a
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v2, p1, :cond_30

    const-string p1, "ssl_session == null"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_30
    throw p0

    :catch_31
    move-exception p0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v2, p1, :cond_48

    const-string p1, "timeout < 0"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_48

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_48
    throw p0

    :catch_49
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_6f

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "libcore.io.GaiException"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_69

    const-string v2, "android.system.GaiException"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    throw p0

    :cond_69
    new-instance p0, Ljava/net/UnknownHostException;

    invoke-direct {p0}, Ljava/net/UnknownHostException;-><init>()V

    throw p0

    :cond_6f
    throw p0
    :try_end_70
    .catchall {:try_start_1a .. :try_end_70} :catchall_17

    :goto_70
    if-eq v1, v0, :cond_75

    invoke-static {v1}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    :cond_75
    throw p0
.end method


# virtual methods
.method public final a(Lff/h;)Lff/j;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Content-Type"

    iget-object v1, p1, Lff/h;->a:Ljava/lang/String;

    iget-object v2, p1, Lff/h;->b:Ljava/lang/String;

    iget-object p1, p1, Lff/h;->c:Lff/i;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    instance-of v3, v2, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v3, :cond_a1

    move-object v3, v2

    check-cast v3, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {}, Ljavax/net/ssl/KeyManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    invoke-virtual {v7}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v7

    invoke-static {v7}, Ldc/k;->w([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljavax/net/ssl/X509TrustManager;

    iget-object v8, p0, Lff/k;->a:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f120004

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v10

    :try_start_43
    const-string v11, "X509"

    invoke-static {v11}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v11
    :try_end_4d
    .catchall {:try_start_43 .. :try_end_4d} :catchall_9a

    invoke-static {v10, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    check-cast v11, Ljava/security/cert/X509Certificate;

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v9

    invoke-virtual {v9, v6, v6}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    invoke-virtual {v9, v8, v11}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    invoke-static {}, Ljavax/net/ssl/KeyManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    invoke-virtual {v8}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v8

    invoke-static {v8}, Ldc/k;->w([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/net/ssl/X509TrustManager;

    const/4 v9, 0x2

    new-array v9, v9, [Ljavax/net/ssl/X509TrustManager;

    aput-object v7, v9, v5

    aput-object v8, v9, v4

    new-instance v7, Lbf/a;

    invoke-direct {v7, v9}, Lbf/a;-><init>([Ljavax/net/ssl/X509TrustManager;)V

    const-string v8, "SSL"

    invoke-static {v8}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v8

    new-array v9, v4, [Ljavax/net/ssl/TrustManager;

    aput-object v7, v9, v5

    invoke-virtual {v8, v6, v9, v6}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v8}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_a1

    :catchall_9a
    move-exception p1

    :try_start_9b
    throw p1
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9c

    :catchall_9c
    move-exception v0

    invoke-static {v10, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_a1
    :goto_a1
    :try_start_a1
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    iget-object v1, p0, Lff/k;->b:Ljava/lang/String;

    if-eqz v1, :cond_b1

    const-string v3, "User-Agent"

    invoke-virtual {v2, v3, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b1

    :catch_ae
    move-exception p1

    goto/16 :goto_175

    :cond_b1
    :goto_b1
    invoke-interface {p1}, Lff/i;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-interface {p1}, Lff/i;->getContentLength()J

    move-result-wide v3

    const-wide/16 v7, 0x0

    cmp-long v1, v3, v7

    if-ltz v1, :cond_cd

    invoke-interface {p1}, Lff/i;->getContentLength()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    goto :goto_d2

    :cond_cd
    const/16 v1, 0x1000

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    :goto_d2
    iget v1, p0, Lff/k;->c:I

    invoke-static {v2, v1}, Lff/k;->b(Ljava/net/HttpURLConnection;I)V

    invoke-virtual {v2}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_db
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_db} :catch_ae

    :try_start_db
    invoke-interface {p1, v1}, Lff/i;->writeTo(Ljava/io/OutputStream;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_e0
    .catchall {:try_start_db .. :try_end_e0} :catchall_16e

    :try_start_e0
    invoke-static {v1, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_e3
    .catch Ljava/io/IOException; {:try_start_e0 .. :try_end_e3} :catch_ae

    :try_start_e3
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_e7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_e3 .. :try_end_e7} :catch_167
    .catch Ljava/lang/NullPointerException; {:try_start_e3 .. :try_end_e7} :catch_151
    .catch Ljava/io/IOException; {:try_start_e3 .. :try_end_e7} :catch_ae

    :try_start_e7
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_ff

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_101

    :cond_ff
    const-string v0, "application/octet-stream"

    :cond_101
    const/16 v3, 0x190

    const/16 v4, 0x2000

    if-ge p1, v3, :cond_127

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    instance-of v5, v3, Ljava/io/BufferedInputStream;

    if-eqz v5, :cond_112

    check-cast v3, Ljava/io/BufferedInputStream;

    goto :goto_118

    :cond_112
    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-direct {v5, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_117
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_117} :catch_ae

    move-object v3, v5

    :goto_118
    :try_start_118
    invoke-static {v3}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object v4
    :try_end_11c
    .catchall {:try_start_118 .. :try_end_11c} :catchall_120

    :try_start_11c
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_11f
    .catch Ljava/io/IOException; {:try_start_11c .. :try_end_11f} :catch_ae

    goto :goto_13f

    :catchall_120
    move-exception p1

    :try_start_121
    throw p1
    :try_end_122
    .catchall {:try_start_121 .. :try_end_122} :catchall_122

    :catchall_122
    move-exception v0

    :try_start_123
    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_127
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    instance-of v5, v3, Ljava/io/BufferedInputStream;

    if-eqz v5, :cond_132

    check-cast v3, Ljava/io/BufferedInputStream;

    goto :goto_138

    :cond_132
    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-direct {v5, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_137
    .catch Ljava/io/IOException; {:try_start_123 .. :try_end_137} :catch_ae

    move-object v3, v5

    :goto_138
    :try_start_138
    invoke-static {v3}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object v4
    :try_end_13c
    .catchall {:try_start_138 .. :try_end_13c} :catchall_14a

    :try_start_13c
    invoke-interface {v3}, Ljava/io/Closeable;->close()V

    :goto_13f
    new-instance v3, Lff/j;

    new-instance v5, Lff/a;

    invoke-direct {v5, v0, v4}, Lff/a;-><init>(Ljava/lang/String;[B)V

    invoke-direct {v3, p1, v1, v5}, Lff/j;-><init>(ILjava/lang/String;Lff/a;)V
    :try_end_149
    .catch Ljava/io/IOException; {:try_start_13c .. :try_end_149} :catch_ae

    return-object v3

    :catchall_14a
    move-exception p1

    :try_start_14b
    throw p1
    :try_end_14c
    .catchall {:try_start_14b .. :try_end_14c} :catchall_14c

    :catchall_14c
    move-exception v0

    :try_start_14d
    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :catch_151
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_166

    const-string v1, "Attempt to read from field \'int com.android.okhttp.okio.Segment.limit\'"

    invoke-static {v0, v1, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_166

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_166
    throw p1

    :catch_167
    move-exception p1

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_16e
    .catch Ljava/io/IOException; {:try_start_14d .. :try_end_16e} :catch_ae

    :catchall_16e
    move-exception p1

    :try_start_16f
    throw p1
    :try_end_170
    .catchall {:try_start_16f .. :try_end_170} :catchall_170

    :catchall_170
    move-exception v0

    :try_start_171
    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_175
    .catch Ljava/io/IOException; {:try_start_171 .. :try_end_175} :catch_ae

    :goto_175
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method
