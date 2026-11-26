###### Class com.huawei.openalliance.ad.ppskit.views.web.i (com.huawei.openalliance.ad.ppskit.views.web.i)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/i;
.super Ljava/lang/Thread;


# static fields
.field private static final a:Ljava/lang/String; = "WebViewSSLCheckThread"


# instance fields
.field private b:Ljavax/net/ssl/SSLSocketFactory;

.field private c:Ljavax/net/ssl/HostnameVerifier;

.field private d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

.field private e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

.field private f:Landroid/webkit/SslErrorHandler;

.field private g:Ljava/lang/String;

.field private h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

.field private i:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Landroid/content/Context;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/pn;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/pn;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljavax/net/ssl/SSLSocketFactory;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/pn;->b:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    :try_start_19
    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/pm;->a(Ljava/security/KeyStore;Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/pm;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Lorg/apache/http/conn/ssl/SSLSocketFactory;)V
    :try_end_20
    .catch Ljava/security/UnrecoverableKeyException; {:try_start_19 .. :try_end_20} :catch_21

    goto :goto_44

    :catch_21
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const-string p2, "WebViewSSLCheckThread"

    const-string v0, "WebViewSSLCheckThread: UnrecoverableKeyException : %s"

    invoke-static {p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "WebViewSSLCheckThread: UnrecoverableKeyException : "

    invoke-virtual {p3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_44
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/pm;->b:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Lorg/apache/http/conn/ssl/X509HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/HostnameVerifier;)V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljavax/net/ssl/SSLSocketFactory;)V

    invoke-virtual {p0, p4}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Lorg/apache/http/conn/ssl/SSLSocketFactory;Lorg/apache/http/conn/ssl/X509HostnameVerifier;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Lorg/apache/http/conn/ssl/SSLSocketFactory;)V

    invoke-virtual {p0, p4}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Lorg/apache/http/conn/ssl/X509HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Lorg/apache/http/conn/ssl/SSLSocketFactory;Lorg/apache/http/conn/ssl/X509HostnameVerifier;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Landroid/content/Context;)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;)V

    return-void
.end method

.method public static a(Landroid/webkit/SslErrorHandler;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;)V
    .registers 10

    const-string v0, "WebViewSSLCheckThread"

    if-eqz p0, :cond_8f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8f

    if-nez p2, :cond_e

    goto/16 :goto_8f

    :cond_e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->g()Z

    move-result v1

    if-nez v1, :cond_1a

    const-string p0, "checkServerCertificateWithOK, okHttp not available."

    :goto_16
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_1c
    new-instance v3, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v3}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/pn;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/pn;

    move-result-object v4

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/po;

    invoke-direct {v5, p2}, Lcom/huawei/openalliance/ad/ppskit/po;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4, v5}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/pn;->b:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    invoke-virtual {v3, v4}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    invoke-virtual {v3}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v3

    invoke-virtual {v3, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;

    invoke-direct {v4, p0, p3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;-><init>(Landroid/webkit/SslErrorHandler;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_4f} :catch_52
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_4f} :catch_50

    return-void

    :catch_50
    move-exception p1

    goto :goto_54

    :catch_52
    move-exception p1

    goto :goto_76

    :goto_54
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p2, p3, v1

    const-string p2, "checkServerCertificateWithOK: exception : %s"

    invoke-static {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "checkServerCertificateWithOK: exception : "

    :goto_6b
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/webkit/SslErrorHandler;->cancel()V

    goto :goto_8e

    :goto_76
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p2, p3, v1

    const-string p2, "IOException checkServerCertificateWithOK: exception : %s"

    invoke-static {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "IOException checkServerCertificateWithOK: exception : "

    goto :goto_6b

    :goto_8e
    return-void

    :cond_8f
    :goto_8f
    const-string p0, "checkServerCertificateWithOK: handler or url or context is null"

    goto :goto_16
.end method

.method private a(Ljava/io/Closeable;)V
    .registers 3

    if-eqz p1, :cond_d

    :try_start_2
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    return-void

    :catch_6
    const-string p1, "WebViewSSLCheckThread"

    const-string v0, "closeSecure IOException"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method private a(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Closeable;)V

    return-void
.end method

.method private a(Ljava/io/Reader;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Closeable;)V

    return-void
.end method

.method private i()V
    .registers 4

    const-string v0, "callbackCancel: "

    const-string v1, "WebViewSSLCheckThread"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    if-eqz v0, :cond_15

    const-string v0, "callbackCancel 2: "

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    invoke-virtual {v0}, Landroid/webkit/SslErrorHandler;->cancel()V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    if-eqz v0, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->b(Landroid/content/Context;Ljava/lang/String;)V

    :cond_20
    return-void
.end method

.method private j()V
    .registers 4

    const-string v0, "WebViewSSLCheckThread"

    const-string v1, "callbackProceed: "

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/webkit/SslErrorHandler;->proceed()V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_19
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    return-object v0
.end method

.method public a(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i:Landroid/content/Context;

    return-void
.end method

.method public a(Landroid/webkit/SslErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    return-void
.end method

.method public a(Ljavax/net/ssl/HostnameVerifier;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->c:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public a(Ljavax/net/ssl/SSLSocketFactory;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->b:Ljavax/net/ssl/SSLSocketFactory;

    return-void
.end method

.method public a(Lorg/apache/http/conn/ssl/SSLSocketFactory;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    return-void
.end method

.method public a(Lorg/apache/http/conn/ssl/X509HostnameVerifier;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    return-void
.end method

.method public b()Landroid/webkit/SslErrorHandler;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    return-object v0
.end method

.method public c()Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->h:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    return-object v0
.end method

.method public d()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i:Landroid/content/Context;

    return-object v0
.end method

.method public e()Lorg/apache/http/conn/ssl/SSLSocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public f()Lorg/apache/http/conn/ssl/X509HostnameVerifier;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    return-object v0
.end method

.method public g()Ljavax/net/ssl/SSLSocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->b:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public h()Ljavax/net/ssl/HostnameVerifier;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->c:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public run()V
    .registers 14

    const-string v0, "IOException : "

    const-string v1, "exception : "

    const-string v2, "apache IOException  exception : "

    const-string v3, "apache run: exception : "

    const-string v4, "status code is : "

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v8, 0x2710

    const/4 v9, 0x0

    const-string v10, "WebViewSSLCheckThread"

    if-eqz v5, :cond_f3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    if-eqz v5, :cond_f3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->f:Landroid/webkit/SslErrorHandler;

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto/16 :goto_ea

    :cond_2a
    :try_start_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->e:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    invoke-virtual {v0, v1}, Lorg/apache/http/conn/ssl/SSLSocketFactory;->setHostnameVerifier(Lorg/apache/http/conn/ssl/X509HostnameVerifier;)V

    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    invoke-static {v0, v8}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    invoke-static {v0, v8}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    new-instance v1, Lorg/apache/http/conn/scheme/SchemeRegistry;

    invoke-direct {v1}, Lorg/apache/http/conn/scheme/SchemeRegistry;-><init>()V

    new-instance v5, Lorg/apache/http/conn/scheme/Scheme;

    const-string v8, "https"

    iget-object v11, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->d:Lorg/apache/http/conn/ssl/SSLSocketFactory;

    const/16 v12, 0x1bb

    invoke-direct {v5, v8, v11, v12}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v1, v5}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    new-instance v5, Lorg/apache/http/conn/scheme/Scheme;

    const-string v8, "http"

    invoke-static {}, Lorg/apache/http/conn/scheme/PlainSocketFactory;->getSocketFactory()Lorg/apache/http/conn/scheme/PlainSocketFactory;

    move-result-object v11

    const/16 v12, 0x50

    invoke-direct {v5, v8, v11, v12}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v1, v5}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    new-instance v5, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;

    invoke-direct {v5, v0, v1}, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;-><init>(Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v5, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/conn/ClientConnectionManager;Lorg/apache/http/params/HttpParams;)V

    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpGet;-><init>()V

    new-instance v5, Ljava/net/URI;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    invoke-direct {v5, v8}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lorg/apache/http/client/methods/HttpGet;->setURI(Ljava/net/URI;)V

    invoke-interface {v1, v0}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_93
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_93} :catch_9c
    .catchall {:try_start_2a .. :try_end_93} :catchall_9a

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Reader;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->j()V

    return-void

    :catchall_9a
    move-exception v0

    goto :goto_9e

    :catch_9c
    move-exception v0

    goto :goto_c3

    :goto_9e
    :try_start_9e
    const-string v1, "apache run: exception : %s"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v2, v4, v6

    invoke-static {v10, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V
    :try_end_bd
    .catchall {:try_start_9e .. :try_end_bd} :catchall_c1

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Reader;)V

    return-void

    :catchall_c1
    move-exception v0

    goto :goto_e6

    :goto_c3
    :try_start_c3
    const-string v1, "apache IOException  exception : %s"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v3, v4, v6

    invoke-static {v10, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V
    :try_end_e2
    .catchall {:try_start_c3 .. :try_end_e2} :catchall_c1

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Reader;)V

    return-void

    :goto_e6
    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/Reader;)V

    throw v0

    :cond_ea
    :goto_ea
    const-string v0, "sslErrorHandler or url is null"

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V

    return-void

    :cond_f3
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->b:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v2, :cond_1a3

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->c:Ljavax/net/ssl/HostnameVerifier;

    if-eqz v2, :cond_1a3

    :try_start_fb
    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->g:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    instance-of v3, v2, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v3, :cond_13d

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_10c
    .catch Ljava/io/IOException; {:try_start_fb .. :try_end_10c} :catch_13a
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_10c} :catch_137
    .catchall {:try_start_fb .. :try_end_10c} :catchall_134

    :try_start_10c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->b:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->c:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    const-string v3, "GET"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_12a
    .catch Ljava/io/IOException; {:try_start_10c .. :try_end_12a} :catch_132
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_12a} :catch_130
    .catchall {:try_start_10c .. :try_end_12a} :catchall_12d

    move-object v0, v9

    move-object v9, v2

    goto :goto_13e

    :catchall_12d
    move-exception v0

    goto/16 :goto_19a

    :catch_130
    move-exception v0

    goto :goto_14a

    :catch_132
    move-exception v1

    goto :goto_172

    :catchall_134
    move-exception v0

    move-object v2, v9

    goto :goto_19a

    :catch_137
    move-exception v0

    move-object v2, v9

    goto :goto_14a

    :catch_13a
    move-exception v1

    move-object v2, v9

    goto :goto_172

    :cond_13d
    move-object v0, v9

    :goto_13e
    if-eqz v9, :cond_143

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_143
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/InputStream;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->j()V

    return-void

    :goto_14a
    :try_start_14a
    const-string v3, "exception : %s"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-array v5, v7, [Ljava/lang/Object;

    aput-object v4, v5, v6

    invoke-static {v10, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V
    :try_end_169
    .catchall {:try_start_14a .. :try_end_169} :catchall_12d

    if-eqz v2, :cond_16e

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_16e
    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/InputStream;)V

    return-void

    :goto_172
    :try_start_172
    const-string v3, "IOException : %s"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-array v5, v7, [Ljava/lang/Object;

    aput-object v4, v5, v6

    invoke-static {v10, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V
    :try_end_191
    .catchall {:try_start_172 .. :try_end_191} :catchall_12d

    if-eqz v2, :cond_196

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_196
    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/InputStream;)V

    return-void

    :goto_19a
    if-eqz v2, :cond_19f

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_19f
    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->a(Ljava/io/InputStream;)V

    throw v0

    :cond_1a3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i;->i()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.i.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.i$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/webkit/SslErrorHandler;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/webkit/SslErrorHandler;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->a:Landroid/webkit/SslErrorHandler;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->c:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 5

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "WebViewSSLCheckThread"

    const-string v1, "onFailure , IO Exception : %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "onFailure , IO Exception : "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->a:Landroid/webkit/SslErrorHandler;

    invoke-virtual {p1}, Landroid/webkit/SslErrorHandler;->cancel()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    if-eqz p1, :cond_32

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->c:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->d:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->b(Landroid/content/Context;Ljava/lang/String;)V

    :cond_32
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 4

    const-string p1, "WebViewSSLCheckThread"

    const-string p2, "onResponse . proceed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->a:Landroid/webkit/SslErrorHandler;

    invoke-virtual {p1}, Landroid/webkit/SslErrorHandler;->proceed()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;

    if-eqz p1, :cond_17

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->c:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/i$1;->d:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.i.a (com.huawei.openalliance.ad.ppskit.views.web.i$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;Ljava/lang/String;)V
.end method

.method public abstract b(Landroid/content/Context;Ljava/lang/String;)V
.end method
