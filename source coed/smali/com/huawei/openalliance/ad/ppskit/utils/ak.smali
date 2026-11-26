###### Class com.huawei.openalliance.ad.ppskit.utils.ak (com.huawei.openalliance.ad.ppskit.utils.ak)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ak;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x8

.field private static final c:I = 0xa


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)I
    .registers 2

    const/16 v0, 0x194

    if-ne p0, v0, :cond_7

    const/16 p0, 0x8

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/io/IOException;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :goto_5
    if-eqz p0, :cond_1a

    const/16 v2, 0xa

    if-ge v1, v2, :cond_1a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ak;->a(Ljava/lang/Throwable;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1a
    return v0
.end method

.method private static a(Ljava/lang/Throwable;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p0, Ljava/net/PortUnreachableException;

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    return v2

    :cond_a
    instance-of v1, p0, Ljava/net/ConnectException;

    if-nez v1, :cond_46

    instance-of v1, p0, Ljava/net/HttpRetryException;

    if-eqz v1, :cond_13

    goto :goto_46

    :cond_13
    instance-of v1, p0, Ljava/net/SocketTimeoutException;

    if-eqz v1, :cond_18

    return v2

    :cond_18
    instance-of v1, p0, Ljava/net/UnknownHostException;

    if-eqz v1, :cond_1d

    return v2

    :cond_1d
    instance-of v1, p0, Ljava/net/NoRouteToHostException;

    if-eqz v1, :cond_22

    return v2

    :cond_22
    instance-of v1, p0, Ljava/net/UnknownServiceException;

    if-eqz v1, :cond_27

    return v2

    :cond_27
    instance-of v1, p0, Ljava/net/ProtocolException;

    if-eqz v1, :cond_2c

    return v2

    :cond_2c
    instance-of v1, p0, Ljavax/net/ssl/SSLKeyException;

    if-eqz v1, :cond_31

    return v2

    :cond_31
    instance-of v1, p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v1, :cond_36

    return v2

    :cond_36
    instance-of v1, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz v1, :cond_3b

    return v2

    :cond_3b
    instance-of v1, p0, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v1, :cond_40

    return v2

    :cond_40
    instance-of p0, p0, Ljavax/net/ssl/SSLException;

    if-eqz p0, :cond_45

    return v2

    :cond_45
    return v0

    :cond_46
    :goto_46
    return v2
.end method
