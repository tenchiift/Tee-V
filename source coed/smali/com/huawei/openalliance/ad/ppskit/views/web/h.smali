###### Class com.huawei.openalliance.ad.ppskit.views.web.h (com.huawei.openalliance.ad.ppskit.views.web.h)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/h;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "WebViewSSLCheck"

.field private static final b:Ljava/lang/String; = "hiadincas.bks"

.field private static final c:Ljava/lang/String; = ""

.field private static final d:Ljava/lang/String; = "X509"

.field private static final e:Ljava/lang/String; = "bks"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljavax/net/ssl/X509TrustManager;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    const-string v2, "X509"

    invoke-static {v2}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v2

    const-string v3, "bks"

    invoke-static {v3}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v4, "hiadincas.bks"

    invoke-virtual {p0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->reset()V

    const-string p0, ""

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-virtual {v3, v1, p0}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    invoke-virtual {v2, v3}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    invoke-virtual {v2}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_4c

    aget-object v4, p0, v3

    instance-of v5, v4, Ljavax/net/ssl/X509TrustManager;

    if-eqz v5, :cond_49

    check-cast v4, Ljavax/net/ssl/X509TrustManager;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3e
    .catch Ljava/security/KeyStoreException; {:try_start_6 .. :try_end_3e} :catch_47
    .catch Ljava/security/cert/CertificateException; {:try_start_6 .. :try_end_3e} :catch_45
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_3e} :catch_43
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_3e} :catch_41
    .catchall {:try_start_6 .. :try_end_3e} :catchall_3f

    goto :goto_49

    :catchall_3f
    move-exception p0

    goto :goto_6e

    :catch_41
    move-exception p0

    goto :goto_50

    :catch_43
    move-exception p0

    goto :goto_50

    :catch_45
    move-exception p0

    goto :goto_50

    :catch_47
    move-exception p0

    goto :goto_50

    :cond_49
    :goto_49
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    :cond_4c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :goto_50
    :try_start_50
    const-string v2, "WebViewSSLCheck"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "loadBksCA: exception : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6a
    .catchall {:try_start_50 .. :try_end_6a} :catchall_3f

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :goto_6e
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static a(Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;)V
    .registers 11

    invoke-virtual {p1}, Landroid/net/http/SslError;->getCertificate()Landroid/net/http/SslCertificate;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/a;->a(Landroid/net/http/SslCertificate;)Ljava/security/cert/X509Certificate;

    move-result-object p1

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/h;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "WebViewSSLCheck"

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/X509TrustManager;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/h;->a(Ljavax/net/ssl/X509TrustManager;)[Ljava/security/cert/X509Certificate;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    :goto_24
    if-ge v4, v3, :cond_10

    aget-object v5, v1, v4

    invoke-static {v5, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/a;->a(Ljava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;)Z

    move-result v5

    if-eqz v5, :cond_3d

    const-string p1, "checkServerCertificateNew: proceed"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p4, :cond_39

    invoke-interface {p4, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_39
    invoke-virtual {p0}, Landroid/webkit/SslErrorHandler;->proceed()V

    return-void

    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_40
    const-string p1, "checkServerCertificateNew: cancel"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p4, :cond_4b

    invoke-interface {p4, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_4b
    invoke-virtual {p0}, Landroid/webkit/SslErrorHandler;->cancel()V

    return-void
.end method

.method private static a(Ljavax/net/ssl/X509TrustManager;)[Ljava/security/cert/X509Certificate;
    .registers 1

    if-nez p0, :cond_6

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/security/cert/X509Certificate;

    return-object p0

    :cond_6
    invoke-interface {p0}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object p0

    return-object p0
.end method
