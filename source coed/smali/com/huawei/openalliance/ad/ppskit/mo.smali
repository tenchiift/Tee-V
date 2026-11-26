###### Class com.huawei.openalliance.ad.ppskit.mo (com.huawei.openalliance.ad.ppskit.mo)
.class public Lcom/huawei/openalliance/ad/ppskit/mo;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "CustomHttpsConfig"

.field private static b:Ljavax/net/ssl/SSLSocketFactory;

.field private static c:Ljavax/net/ssl/X509TrustManager;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljavax/net/ssl/SSLSocketFactory;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mo;->b:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/mo;->b(Landroid/content/Context;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mo;->d()V

    return-void
.end method

.method public static b()Ljavax/net/ssl/X509TrustManager;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mo;->c:Ljavax/net/ssl/X509TrustManager;

    return-object v0
.end method

.method private static b(Landroid/content/Context;)V
    .registers 5

    const-string v0, "SecureSSLSocketFactory create fail "

    const-string v1, "CustomHttpsConfig"

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_6
    invoke-static {p0}, Lia/a;->a(Landroid/content/Context;)Lia/a;

    move-result-object p0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/mo;->b:Ljavax/net/ssl/SSLSocketFactory;

    iget-object p0, p0, Lia/a;->d:Lia/e;

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/mo;->c:Ljavax/net/ssl/X509TrustManager;
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_10} :catch_13
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p0

    goto :goto_15

    :catch_13
    move-exception p0

    goto :goto_1d

    :goto_15
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_24

    :goto_1d
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_24
    return-void
.end method

.method public static c()Ljavax/net/ssl/HostnameVerifier;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static d()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mo;->b:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v0, :cond_7

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    :cond_7
    return-void
.end method
