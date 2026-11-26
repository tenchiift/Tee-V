###### Class com.huawei.openalliance.ad.ppskit.net.http.Response (com.huawei.openalliance.ad.ppskit.net.http.Response)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
.super Ljava/lang/Object;


# annotations
.annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<DATA:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Response"


# instance fields
.field private contentLength:J

.field private data:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TDATA;"
        }
    .end annotation
.end field

.field private dataConverterCost:J

.field private dnserror:Z

.field private exception:Ljava/lang/String;

.field private exception1:Ljava/lang/String;

.field private httpCode:I

.field private httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private infoCost:J

.field private netDuration1:J

.field private netDuration2:J

.field private netEndTS:J

.field private netStartTS:J

.field private origData:Ljava/lang/String;

.field private recEngineCost:J

.field private reqBodyGzipped:Z

.field private requestType:I

.field private throwable:Ljava/lang/Throwable;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private useHuaweiDNS:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpCode:I

    const-string v0, ""

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception1:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dnserror:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->requestType:I

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpCode:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpCode:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->contentLength:J

    return-void
.end method

.method public a(JJ)V
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_27

    cmp-long v0, p1, p3

    if-ltz v0, :cond_b

    goto :goto_27

    :cond_b
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netStartTS:J

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netEndTS:J

    sub-long/2addr p3, p1

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "setNetDuration1 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Response"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_27
    :goto_27
    return-void
.end method

.method public a(Landroid/util/Pair;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "TDATA;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_c

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->data:Ljava/lang/Object;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->origData:Ljava/lang/String;

    :cond_c
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->contentLength:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->contentLength:J

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dataConverterCost:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dataConverterCost:J

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dnserror:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dnserror:Z

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception1:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception1:Ljava/lang/String;

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpCode:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpCode:I

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->infoCost:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->infoCost:J

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration2:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration2:J

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netEndTS:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netEndTS:J

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netStartTS:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netStartTS:J

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->reqBodyGzipped:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->reqBodyGzipped:Z

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->requestType:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->requestType:I

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->throwable:Ljava/lang/Throwable;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->throwable:Ljava/lang/Throwable;

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->useHuaweiDNS:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->useHuaweiDNS:I

    iget-wide v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->recEngineCost:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->recEngineCost:J

    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDATA;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->data:Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->origData:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/Throwable;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dnserror:Z

    return-void
.end method

.method public b()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TDATA;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->data:Ljava/lang/Object;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->useHuaweiDNS:I

    return-void
.end method

.method public b(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setNetDuration1 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Response"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    return-void
.end method

.method public b(Ljava/lang/Throwable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->reqBodyGzipped:Z

    return-void
.end method

.method public c()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->contentLength:J

    return-wide v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->requestType:I

    return-void
.end method

.method public c(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration2:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setNetDuration2 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Response"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception1:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception:Ljava/lang/String;

    return-object v0
.end method

.method public d(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->infoCost:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setInfoCost "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Response"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dataConverterCost:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setDataConverterCost "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Response"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dnserror:Z

    return v0
.end method

.method public f()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration1:J

    return-wide v0
.end method

.method public f(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netStartTS:J

    return-void
.end method

.method public g()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netDuration2:J

    return-wide v0
.end method

.method public g(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netEndTS:J

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->exception1:Ljava/lang/String;

    return-object v0
.end method

.method public h(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->recEngineCost:J

    return-void
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->useHuaweiDNS:I

    return v0
.end method

.method public j()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->infoCost:J

    return-wide v0
.end method

.method public k()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->dataConverterCost:J

    return-wide v0
.end method

.method public l()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-object v0
.end method

.method public m()Ljava/lang/Throwable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public n()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->reqBodyGzipped:Z

    return v0
.end method

.method public o()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netStartTS:J

    return-wide v0
.end method

.method public p()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->netEndTS:J

    return-wide v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->requestType:I

    return v0
.end method

.method public r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->origData:Ljava/lang/String;

    return-object v0
.end method

.method public s()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->recEngineCost:J

    return-wide v0
.end method
