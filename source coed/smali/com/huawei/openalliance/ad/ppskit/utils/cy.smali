###### Class com.huawei.openalliance.ad.ppskit.utils.cy (com.huawei.openalliance.ad.ppskit.utils.cy)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cy;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "SecurityHttpsConfig"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 4

    const-string v0, "SecureSSLSocketFactory create fail "

    const-string v1, "SecurityHttpsConfig"

    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/pn;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/pn;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Ljavax/net/ssl/SSLSocketFactory;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/po;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/po;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Ljavax/net/ssl/X509TrustManager;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_17} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    goto :goto_1b

    :catch_1a
    move-exception p0

    :goto_1b
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
