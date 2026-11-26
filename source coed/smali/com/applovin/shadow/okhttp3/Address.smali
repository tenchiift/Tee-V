###### Class com.applovin.shadow.okhttp3.Address (com.applovin.shadow.okhttp3.Address)
.class public final Lcom/applovin/shadow/okhttp3/Address;
.super Ljava/lang/Object;


# instance fields
.field private final certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

.field private final connectionSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/ConnectionSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final dns:Lcom/applovin/shadow/okhttp3/Dns;

.field private final hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private final protocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Protocol;",
            ">;"
        }
    .end annotation
.end field

.field private final proxy:Ljava/net/Proxy;

.field private final proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

.field private final proxySelector:Ljava/net/ProxySelector;

.field private final socketFactory:Ljavax/net/SocketFactory;

.field private final sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

.field private final url:Lcom/applovin/shadow/okhttp3/HttpUrl;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILcom/applovin/shadow/okhttp3/Dns;Ljavax/net/SocketFactory;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/HostnameVerifier;Lcom/applovin/shadow/okhttp3/CertificatePinner;Lcom/applovin/shadow/okhttp3/Authenticator;Ljava/net/Proxy;Ljava/util/List;Ljava/util/List;Ljava/net/ProxySelector;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/applovin/shadow/okhttp3/Dns;",
            "Ljavax/net/SocketFactory;",
            "Ljavax/net/ssl/SSLSocketFactory;",
            "Ljavax/net/ssl/HostnameVerifier;",
            "Lcom/applovin/shadow/okhttp3/CertificatePinner;",
            "Lcom/applovin/shadow/okhttp3/Authenticator;",
            "Ljava/net/Proxy;",
            "Ljava/util/List<",
            "+",
            "Lcom/applovin/shadow/okhttp3/Protocol;",
            ">;",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/ConnectionSpec;",
            ">;",
            "Ljava/net/ProxySelector;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    iput-object p4, p0, Lcom/applovin/shadow/okhttp3/Address;->socketFactory:Ljavax/net/SocketFactory;

    iput-object p5, p0, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    iput-object p6, p0, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iput-object p7, p0, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    iput-object p8, p0, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    iput-object p9, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    iput-object p12, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    new-instance p3, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;

    invoke-direct {p3}, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;-><init>()V

    if-eqz p5, :cond_1d

    const-string p4, "https"

    goto :goto_1f

    :cond_1d
    const-string p4, "http"

    :goto_1f
    invoke-virtual {p3, p4}, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;->scheme(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;->host(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;->port(I)Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl$Builder;->build()Lcom/applovin/shadow/okhttp3/HttpUrl;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-static {p10}, Lcom/applovin/shadow/okhttp3/internal/Util;->toImmutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    invoke-static {p11}, Lcom/applovin/shadow/okhttp3/internal/Util;->toImmutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final -deprecated_certificatePinner()Lcom/applovin/shadow/okhttp3/CertificatePinner;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    return-object v0
.end method

.method public final -deprecated_connectionSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/ConnectionSpec;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    return-object v0
.end method

.method public final -deprecated_dns()Lcom/applovin/shadow/okhttp3/Dns;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    return-object v0
.end method

.method public final -deprecated_hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public final -deprecated_protocols()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Protocol;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    return-object v0
.end method

.method public final -deprecated_proxy()Ljava/net/Proxy;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    return-object v0
.end method

.method public final -deprecated_proxyAuthenticator()Lcom/applovin/shadow/okhttp3/Authenticator;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    return-object v0
.end method

.method public final -deprecated_proxySelector()Ljava/net/ProxySelector;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    return-object v0
.end method

.method public final -deprecated_socketFactory()Ljavax/net/SocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->socketFactory:Ljavax/net/SocketFactory;

    return-object v0
.end method

.method public final -deprecated_sslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public final -deprecated_url()Lcom/applovin/shadow/okhttp3/HttpUrl;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    return-object v0
.end method

.method public final certificatePinner()Lcom/applovin/shadow/okhttp3/CertificatePinner;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    return-object v0
.end method

.method public final connectionSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/ConnectionSpec;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    return-object v0
.end method

.method public final dns()Lcom/applovin/shadow/okhttp3/Dns;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Lcom/applovin/shadow/okhttp3/Address;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    check-cast p1, Lcom/applovin/shadow/okhttp3/Address;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p0, p1}, Lcom/applovin/shadow/okhttp3/Address;->equalsNonHost$okhttp(Lcom/applovin/shadow/okhttp3/Address;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public final equalsNonHost$okhttp(Lcom/applovin/shadow/okhttp3/Address;)Z
    .registers 4

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    iget-object v1, p1, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/HttpUrl;->port()I

    move-result v0

    iget-object p1, p1, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->port()I

    move-result p1

    if-ne v0, p1, :cond_6a

    const/4 p1, 0x1

    return p1

    :cond_6a
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/HttpUrl;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->dns:Lcom/applovin/shadow/okhttp3/Dns;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->connectionSpecs:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    invoke-static {v0}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    invoke-static {v1}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    invoke-static {v0}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->certificatePinner:Lcom/applovin/shadow/okhttp3/CertificatePinner;

    invoke-static {v1}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public final protocols()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Protocol;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->protocols:Ljava/util/List;

    return-object v0
.end method

.method public final proxy()Ljava/net/Proxy;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    return-object v0
.end method

.method public final proxyAuthenticator()Lcom/applovin/shadow/okhttp3/Authenticator;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxyAuthenticator:Lcom/applovin/shadow/okhttp3/Authenticator;

    return-object v0
.end method

.method public final proxySelector()Ljava/net/ProxySelector;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    return-object v0
.end method

.method public final socketFactory()Ljavax/net/SocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->socketFactory:Ljavax/net/SocketFactory;

    return-object v0
.end method

.method public final sslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Address{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->port()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    if-eqz v1, :cond_38

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "proxy="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/Address;->proxy:Ljava/net/Proxy;

    :goto_30
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_42

    :cond_38
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "proxySelector="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/Address;->proxySelector:Ljava/net/ProxySelector;

    goto :goto_30

    :goto_42
    const/16 v2, 0x7d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/x;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final url()Lcom/applovin/shadow/okhttp3/HttpUrl;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Address;->url:Lcom/applovin/shadow/okhttp3/HttpUrl;

    return-object v0
.end method
