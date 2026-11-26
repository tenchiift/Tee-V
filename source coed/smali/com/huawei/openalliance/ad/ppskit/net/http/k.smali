###### Class com.huawei.openalliance.ad.ppskit.net.http.k (com.huawei.openalliance.ad.ppskit.net.http.k)
.class public final Lcom/huawei/openalliance/ad/ppskit/net/http/k;
.super Ljavax/net/ssl/SSLSocketFactory;


# static fields
.field private static final a:Ljava/lang/String; = "k"

.field private static c:Ljavax/net/ssl/SSLSocketFactory;

.field private static final d:[B


# instance fields
.field private final b:Ljavax/net/ssl/SSLContext;

.field private e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->d:[B

    return-void
.end method

.method private constructor <init>(Z)V
    .registers 4

    invoke-direct {p0}, Ljavax/net/ssl/SSLSocketFactory;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->e:Z

    if-eqz p1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cu;->a()Ljavax/net/ssl/SSLContext;

    move-result-object v0

    :goto_c
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    goto :goto_16

    :cond_f
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    goto :goto_c

    :goto_16
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->e:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a()[Ljavax/net/ssl/TrustManager;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_21

    move-object p1, v1

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0, v1, p1, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    return-void
.end method

.method public static a(Z)Ljavax/net/ssl/SSLSocketFactory;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->c:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/net/http/k;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;-><init>(Z)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->c:Ljavax/net/ssl/SSLSocketFactory;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_34

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->c:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_13
    .catch Ljava/security/KeyManagementException; {:try_start_3 .. :try_end_13} :catch_2c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_13} :catch_27
    .catch Ljava/security/KeyStoreException; {:try_start_3 .. :try_end_13} :catch_22
    .catch Ljava/security/GeneralSecurityException; {:try_start_3 .. :try_end_13} :catch_1a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_13} :catch_15
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    :try_start_13
    monitor-exit v0

    return-object p0

    :catch_15
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a:Ljava/lang/String;

    const-string v1, "Failed to new SSLSocketFactory instance. IOException"

    goto :goto_1e

    :catch_1a
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a:Ljava/lang/String;

    const-string v1, "Failed to new SSLSocketFactory instance. GeneralSecurityException"

    :goto_1e
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    :catch_22
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a:Ljava/lang/String;

    const-string v1, "Failed to new SSLSocketFactory instance. KeyStoreException"

    goto :goto_1e

    :catch_27
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a:Ljava/lang/String;

    const-string v1, "Failed to new SSLSocketFactory instance. NoSuchAlgorithmException"

    goto :goto_1e

    :catch_2c
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a:Ljava/lang/String;

    const-string v1, "Failed to new SSLSocketFactory instance. KeyManagementException"

    goto :goto_1e

    :goto_31
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_13 .. :try_end_35} :catchall_f

    throw p0
.end method

.method private a(Ljava/net/Socket;)V
    .registers 3

    instance-of v0, p1, Ljavax/net/ssl/SSLSocket;

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->e:Z

    if-eqz v0, :cond_10

    check-cast p1, Ljavax/net/ssl/SSLSocket;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljavax/net/ssl/SSLSocket;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b(Ljavax/net/ssl/SSLSocket;)V

    :cond_10
    return-void
.end method

.method private a(Ljavax/net/ssl/SSLSocket;)V
    .registers 5

    if-eqz p1, :cond_1d

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "TLSv1.2"

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_14

    const-string v0, "TLSv1.3"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    return-void

    :cond_14
    if-ge v0, v2, :cond_1d

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method private static b(Ljavax/net/ssl/SSLSocket;)V
    .registers 7

    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_30

    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_21

    aget-object v4, v0, v3

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_21
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledCipherSuites([Ljava/lang/String;)V

    :cond_30
    :goto_30
    return-void
.end method


# virtual methods
.method public createSocket(Ljava/lang/String;I)Ljava/net/Socket;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljavax/net/SocketFactory;->createSocket(Ljava/lang/String;I)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljava/net/Socket;)V

    return-object p1
.end method

.method public createSocket(Ljava/lang/String;ILjava/net/InetAddress;I)Ljava/net/Socket;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/net/SocketFactory;->createSocket(Ljava/lang/String;ILjava/net/InetAddress;I)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljava/net/Socket;)V

    return-object p1
.end method

.method public createSocket(Ljava/net/InetAddress;I)Ljava/net/Socket;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljavax/net/SocketFactory;->createSocket(Ljava/net/InetAddress;I)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljava/net/Socket;)V

    return-object p1
.end method

.method public createSocket(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Ljava/net/Socket;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/net/SocketFactory;->createSocket(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljava/net/Socket;)V

    return-object p1
.end method

.method public createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/k;->a(Ljava/net/Socket;)V

    return-object p1
.end method

.method public getDefaultCipherSuites()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getSupportedCipherSuites()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method
