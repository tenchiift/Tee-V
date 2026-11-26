###### Class com.huawei.openalliance.ad.ppskit.pm (com.huawei.openalliance.ad.ppskit.pm)
.class public Lcom/huawei/openalliance/ad/ppskit/pm;
.super Lorg/apache/http/conn/ssl/SSLSocketFactory;


# static fields
.field public static final a:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

.field public static final b:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

.field private static final c:[Ljava/lang/String;

.field private static final d:[Ljava/lang/String;

.field private static volatile e:Lcom/huawei/openalliance/ad/ppskit/pm;


# instance fields
.field private f:Ljavax/net/ssl/SSLContext;

.field private g:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Lorg/apache/http/conn/ssl/BrowserCompatHostnameVerifier;

    invoke-direct {v0}, Lorg/apache/http/conn/ssl/BrowserCompatHostnameVerifier;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->a:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    new-instance v0, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;

    invoke-direct {v0}, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->b:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    const-string v17, "eNULL"

    const-string v18, "CBC"

    const-string v1, "TEA"

    const-string v2, "SHA0"

    const-string v3, "MD2"

    const-string v4, "MD4"

    const-string v5, "RIPEMD"

    const-string v6, "NULL"

    const-string v7, "RC4"

    const-string v8, "DES"

    const-string v9, "DESX"

    const-string v10, "DES40"

    const-string v11, "RC2"

    const-string v12, "MD5"

    const-string v13, "ANON"

    const-string v14, "TLS_EMPTY_RENEGOTIATION_INFO_SCSV"

    const-string v15, "TLS_RSA"

    const-string v16, "aNULL"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->c:[Ljava/lang/String;

    const-string v16, "aNULL"

    const-string v17, "eNULL"

    const-string v1, "TEA"

    const-string v2, "SHA0"

    const-string v3, "MD2"

    const-string v4, "MD4"

    const-string v5, "RIPEMD"

    const-string v6, "NULL"

    const-string v7, "RC4"

    const-string v8, "DES"

    const-string v9, "DESX"

    const-string v10, "DES40"

    const-string v11, "RC2"

    const-string v12, "MD5"

    const-string v13, "ANON"

    const-string v14, "TLS_EMPTY_RENEGOTIATION_INFO_SCSV"

    const-string v15, "TLS_RSA"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->d:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->e:Lcom/huawei/openalliance/ad/ppskit/pm;

    return-void
.end method

.method private constructor <init>(Ljava/security/KeyStore;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/apache/http/conn/ssl/SSLSocketFactory;-><init>(Ljava/security/KeyStore;)V

    return-void
.end method

.method private constructor <init>(Ljava/security/KeyStore;Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lorg/apache/http/conn/ssl/SSLSocketFactory;-><init>(Ljava/security/KeyStore;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->g:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cu;->a()Ljavax/net/ssl/SSLContext;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/po;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->g:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/po;-><init>(Landroid/content/Context;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_23

    :try_start_18
    invoke-static {}, Ljava/security/SecureRandom;->getInstanceStrong()Ljava/security/SecureRandom;

    move-result-object p2
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_1d

    goto :goto_28

    :catch_1d
    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    goto :goto_28

    :cond_23
    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    :goto_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/X509TrustManager;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    return-void
.end method

.method public constructor <init>(Ljava/security/KeyStore;Ljava/io/InputStream;Ljava/lang/String;)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0, p1}, Lorg/apache/http/conn/ssl/SSLSocketFactory;-><init>(Ljava/security/KeyStore;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cu;->a()Ljavax/net/ssl/SSLContext;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/pl;

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/pl;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1a

    if-lt p2, p3, :cond_1f

    :try_start_14
    invoke-static {}, Ljava/security/SecureRandom;->getInstanceStrong()Ljava/security/SecureRandom;

    move-result-object p2
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_18} :catch_19

    goto :goto_24

    :catch_19
    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    goto :goto_24

    :cond_1f
    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    :goto_24
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/X509TrustManager;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x0

    invoke-virtual {p3, p1, v0, p2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    return-void
.end method

.method public static a(Ljava/security/KeyStore;Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/pm;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pm;->e:Lcom/huawei/openalliance/ad/ppskit/pm;

    if-nez v0, :cond_19

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/pm;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/pm;->e:Lcom/huawei/openalliance/ad/ppskit/pm;

    if-nez v1, :cond_15

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/pm;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pm;-><init>(Ljava/security/KeyStore;Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/pm;->e:Lcom/huawei/openalliance/ad/ppskit/pm;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit v0

    goto :goto_19

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_13

    throw p0

    :cond_19
    :goto_19
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/pm;->e:Lcom/huawei/openalliance/ad/ppskit/pm;

    return-object p0
.end method

.method private a(Ljava/net/Socket;)V
    .registers 3

    if-eqz p1, :cond_e

    instance-of v0, p1, Ljavax/net/ssl/SSLSocket;

    if-eqz v0, :cond_e

    check-cast p1, Ljavax/net/ssl/SSLSocket;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pm;->b(Ljavax/net/ssl/SSLSocket;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/pm;->a(Ljavax/net/ssl/SSLSocket;)V

    :cond_e
    return-void
.end method

.method private static a(Ljavax/net/ssl/SSLSocket;)V
    .registers 13

    if-nez p0, :cond_3

    goto :goto_4c

    :cond_3
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4c

    array-length v1, v0

    if-nez v1, :cond_d

    goto :goto_4c

    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_15
    if-ge v4, v2, :cond_3d

    aget-object v5, v0, v4

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/huawei/openalliance/ad/ppskit/pm;->c:[Ljava/lang/String;

    array-length v8, v7

    const/4 v9, 0x0

    :goto_23
    if-ge v9, v8, :cond_37

    aget-object v10, v7, v9

    sget-object v11, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_34

    goto :goto_3a

    :cond_34
    add-int/lit8 v9, v9, 0x1

    goto :goto_23

    :cond_37
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3a
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_3d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledCipherSuites([Ljava/lang/String;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method private b(Ljavax/net/ssl/SSLSocket;)V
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


# virtual methods
.method public createSocket()Ljava/net/Socket;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/pm;->a(Ljava/net/Socket;)V

    return-object v0
.end method

.method public createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pm;->f:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pm;->a(Ljava/net/Socket;)V

    return-object p1
.end method
