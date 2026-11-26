###### Class com.huawei.openalliance.ad.ppskit.mt (com.huawei.openalliance.ad.ppskit.mt)
.class public Lcom/huawei/openalliance/ad/ppskit/mt;
.super Ljava/net/ProxySelector;


# static fields
.field private static final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/Proxy;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final b:Ljava/net/ProxySelector;

.field private final c:Ljava/lang/String;

.field private final d:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mt;->a:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Ljava/net/ProxySelector;Ljava/lang/String;I)V
    .registers 4

    invoke-direct {p0}, Ljava/net/ProxySelector;-><init>()V

    if-eqz p1, :cond_e

    if-eqz p2, :cond_e

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->b:Ljava/net/ProxySelector;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->c:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->d:I

    return-void

    :cond_e
    const/4 p1, 0x0

    throw p1
.end method

.method public static a(Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mt;

    invoke-direct {v1, v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mt;-><init>(Ljava/net/ProxySelector;Ljava/lang/String;I)V

    invoke-static {v1}, Ljava/net/ProxySelector;->setDefault(Ljava/net/ProxySelector;)V

    return-void
.end method


# virtual methods
.method public connectFailed(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->b:Ljava/net/ProxySelector;

    invoke-virtual {v0, p1, p2, p3}, Ljava/net/ProxySelector;->connectFailed(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V

    return-void
.end method

.method public select(Ljava/net/URI;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URI;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/Proxy;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->d:I

    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v1

    if-ne v0, v1, :cond_17

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/mt;->a:Ljava/util/List;

    return-object p1

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mt;->b:Ljava/net/ProxySelector;

    invoke-virtual {v0, p1}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
