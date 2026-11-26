###### Class com.huawei.openalliance.ad.ppskit.utils.cu (com.huawei.openalliance.ad.ppskit.utils.cu)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "SSLContextUtil"

.field private static final b:Ljava/lang/String; = "TLSv1.3"

.field private static final c:Ljava/lang/String; = "TLSv1.2"

.field private static final d:Ljava/lang/String; = "TLS"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljavax/net/ssl/SSLContext;
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const-string v2, "SSLContextUtil"

    if-lt v0, v1, :cond_14

    const-string v0, "use tls 1.3"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TLSv1.3"

    :goto_f
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "use tls 1.2"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TLSv1.2"

    goto :goto_f
.end method
