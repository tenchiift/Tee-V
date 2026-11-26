###### Class com.huawei.openalliance.ad.ppskit.download.m (com.huawei.openalliance.ad.ppskit.download.m)
.class public Lcom/huawei/openalliance/ad/ppskit/download/m;
.super Lcom/huawei/openalliance/ad/ppskit/download/f;


# instance fields
.field private b:Ljava/net/HttpURLConnection;


# direct methods
.method public constructor <init>(Ljava/lang/String;J)V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/f;-><init>()V

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpsConfig;->a(Ljava/net/HttpURLConnection;ZZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {p1, v1}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-lez p1, :cond_3b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    const-string v0, "bytes="

    const-string v1, "-"

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "Range"

    invoke-virtual {p1, p3, p2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    const-string p2, "Accept-Encoding"

    const-string p3, "identity"

    invoke-virtual {p1, p2, p3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    return-void
.end method


# virtual methods
.method public a()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    return v0
.end method

.method public c()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getContentLength()I

    move-result v0

    return v0
.end method

.method public close()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/m;->b:Ljava/net/HttpURLConnection;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/net/HttpURLConnection;)V

    return-void
.end method
