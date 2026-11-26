###### Class com.applovin.shadow.okhttp3.internal.connection.Exchange (com.applovin.shadow.okhttp3.internal.connection.Exchange)
.class public final Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;
.super Ljava/lang/Object;


# instance fields
.field private final call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

.field private final codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

.field private final connection:Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

.field private final eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

.field private final finder:Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;

.field private hasFailure:Z

.field private isDuplex:Z


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;Lcom/applovin/shadow/okhttp3/EventListener;Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    iput-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iput-object p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->finder:Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;

    iput-object p4, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {p4}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->getConnection()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->connection:Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    return-void
.end method

.method private final trackFailure(Ljava/io/IOException;)V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->hasFailure:Z

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->finder:Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;

    invoke-virtual {v0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;->trackFailure(Ljava/io/IOException;)V

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->getConnection()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0, v1, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->trackFailure$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;Ljava/io/IOException;)V

    return-void
.end method


# virtual methods
.method public final bodyComplete(JZZLjava/io/IOException;)Ljava/io/IOException;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/io/IOException;",
            ">(JZZTE;)TE;"
        }
    .end annotation

    if-eqz p5, :cond_5

    invoke-direct {p0, p5}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    :cond_5
    if-eqz p4, :cond_16

    if-eqz p5, :cond_11

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0, v1, p5}, Lcom/applovin/shadow/okhttp3/EventListener;->requestFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    goto :goto_16

    :cond_11
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    :cond_16
    :goto_16
    if-eqz p3, :cond_27

    if-eqz p5, :cond_22

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {p1, p2, p5}, Lcom/applovin/shadow/okhttp3/EventListener;->responseFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    goto :goto_27

    :cond_22
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    :cond_27
    :goto_27
    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {p1, p0, p4, p3, p5}, Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;->messageDone$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;ZZLjava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    return-object p1
.end method

.method public final cancel()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->cancel()V

    return-void
.end method

.method public final createRequestBody(Lcom/applovin/shadow/okhttp3/Request;Z)Lcom/applovin/shadow/okio/Sink;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->isDuplex:Z

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Request;->body()Lcom/applovin/shadow/okhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/shadow/okhttp3/RequestBody;->contentLength()J

    move-result-wide v0

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {p2, p1, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->createRequestBody(Lcom/applovin/shadow/okhttp3/Request;J)Lcom/applovin/shadow/okio/Sink;

    move-result-object p1

    new-instance p2, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;

    invoke-direct {p2, p0, p1, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;-><init>(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;Lcom/applovin/shadow/okio/Sink;J)V

    return-object p2
.end method

.method public final detachWithViolence()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->cancel()V

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v1, v2}, Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;->messageDone$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;ZZLjava/io/IOException;)Ljava/io/IOException;

    return-void
.end method

.method public final finishRequest()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    nop
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v1, v2, v0}, Lcom/applovin/shadow/okhttp3/EventListener;->requestFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    invoke-direct {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw v0
.end method

.method public final flushRequest()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    nop
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v1, v2, v0}, Lcom/applovin/shadow/okhttp3/EventListener;->requestFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    invoke-direct {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw v0
.end method

.method public final getCall$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    return-object v0
.end method

.method public final getConnection$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->connection:Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    return-object v0
.end method

.method public final getEventListener$okhttp()Lcom/applovin/shadow/okhttp3/EventListener;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    return-object v0
.end method

.method public final getFinder$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->finder:Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;

    return-object v0
.end method

.method public final getHasFailure$okhttp()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->hasFailure:Z

    return v0
.end method

.method public final isCoalescedConnection$okhttp()Z
    .registers 3

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->finder:Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/internal/connection/ExchangeFinder;->getAddress$okhttp()Lcom/applovin/shadow/okhttp3/Address;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/Address;->url()Lcom/applovin/shadow/okhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->connection:Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->route()Lcom/applovin/shadow/okhttp3/Route;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/Route;->address()Lcom/applovin/shadow/okhttp3/Address;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/Address;->url()Lcom/applovin/shadow/okhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final isDuplex$okhttp()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->isDuplex:Z

    return v0
.end method

.method public final newWebSocketStreams()Lcom/applovin/shadow/okhttp3/internal/ws/RealWebSocket$Streams;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;->timeoutEarlyExit()V

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->getConnection()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->newWebSocketStreams$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;)Lcom/applovin/shadow/okhttp3/internal/ws/RealWebSocket$Streams;

    move-result-object v0

    return-object v0
.end method

.method public final noNewExchangesOnConnection()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->getConnection()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->noNewExchanges$okhttp()V

    return-void
.end method

.method public final noRequestBody()V
    .registers 5

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, p0, v3, v1, v2}, Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;->messageDone$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;ZZLjava/io/IOException;)Ljava/io/IOException;

    return-void
.end method

.method public final openResponseBody(Lcom/applovin/shadow/okhttp3/Response;)Lcom/applovin/shadow/okhttp3/ResponseBody;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    const-string v0, "Content-Type"

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1, v2}, Lcom/applovin/shadow/okhttp3/Response;->header$default(Lcom/applovin/shadow/okhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v1, p1}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->reportedContentLength(Lcom/applovin/shadow/okhttp3/Response;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v3, p1}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->openResponseBodySource(Lcom/applovin/shadow/okhttp3/Response;)Lcom/applovin/shadow/okio/Source;

    move-result-object p1

    new-instance v3, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;

    invoke-direct {v3, p0, p1, v1, v2}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;-><init>(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;Lcom/applovin/shadow/okio/Source;J)V

    new-instance p1, Lcom/applovin/shadow/okhttp3/internal/http/RealResponseBody;

    invoke-static {v3}, Lcom/applovin/shadow/okio/Okio;->buffer(Lcom/applovin/shadow/okio/Source;)Lcom/applovin/shadow/okio/BufferedSource;

    move-result-object v3

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/applovin/shadow/okhttp3/internal/http/RealResponseBody;-><init>(Ljava/lang/String;JLcom/applovin/shadow/okio/BufferedSource;)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_22} :catch_23

    return-object p1

    :catch_23
    move-exception p1

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0, v1, p1}, Lcom/applovin/shadow/okhttp3/EventListener;->responseFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw p1
.end method

.method public final readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0, p1}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-virtual {p1, p0}, Lcom/applovin/shadow/okhttp3/Response$Builder;->initExchange$okhttp(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p1

    :catch_c
    move-exception p1

    goto :goto_f

    :cond_e
    return-object p1

    :goto_f
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0, v1, p1}, Lcom/applovin/shadow/okhttp3/EventListener;->responseFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw p1
.end method

.method public final responseHeadersEnd(Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    return-void
.end method

.method public final responseHeadersStart()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    return-void
.end method

.method public final trailers()Lcom/applovin/shadow/okhttp3/Headers;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    invoke-interface {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->trailers()Lcom/applovin/shadow/okhttp3/Headers;

    move-result-object v0

    return-object v0
.end method

.method public final webSocketUpgradeFailed()V
    .registers 7

    const/4 v4, 0x1

    const/4 v5, 0x0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->bodyComplete(JZZLjava/io/IOException;)Ljava/io/IOException;

    return-void
.end method

.method public final writeRequestHeaders(Lcom/applovin/shadow/okhttp3/Request;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->codec:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;

    nop

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    nop
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p1

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->eventListener:Lcom/applovin/shadow/okhttp3/EventListener;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->call:Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    invoke-virtual {v0, v1, p1}, Lcom/applovin/shadow/okhttp3/EventListener;->requestFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw p1
.end method

###### Class com.applovin.shadow.okhttp3.internal.connection.Exchange.RequestBodySink (com.applovin.shadow.okhttp3.internal.connection.Exchange$RequestBodySink)
.class final Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;
.super Lcom/applovin/shadow/okio/ForwardingSink;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "RequestBodySink"
.end annotation


# instance fields
.field private bytesReceived:J

.field private closed:Z

.field private completed:Z

.field private final contentLength:J

.field final synthetic this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;Lcom/applovin/shadow/okio/Sink;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okio/Sink;",
            "J)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-direct {p0, p2}, Lcom/applovin/shadow/okio/ForwardingSink;-><init>(Lcom/applovin/shadow/okio/Sink;)V

    iput-wide p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->contentLength:J

    return-void
.end method

.method private final complete(Ljava/io/IOException;)Ljava/io/IOException;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/io/IOException;",
            ">(TE;)TE;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->completed:Z

    if-eqz v0, :cond_5

    return-object p1

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->completed:Z

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    iget-wide v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->bodyComplete(JZZLjava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->closed:Z

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->contentLength:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1f

    iget-wide v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_17

    goto :goto_1f

    :cond_17
    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "unexpected end of stream"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    :goto_1f
    :try_start_1f
    invoke-super {p0}, Lcom/applovin/shadow/okio/ForwardingSink;->close()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->complete(Ljava/io/IOException;)Ljava/io/IOException;
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception v0

    invoke-direct {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-super {p0}, Lcom/applovin/shadow/okio/ForwardingSink;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    invoke-direct {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public write(Lcom/applovin/shadow/okio/Buffer;J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->closed:Z

    if-nez v0, :cond_44

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->contentLength:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_35

    iget-wide v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J

    add-long/2addr v2, p2

    cmp-long v4, v2, v0

    if-gtz v4, :cond_14

    goto :goto_35

    :cond_14
    new-instance p1, Ljava/net/ProtocolException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->contentLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " bytes but received "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J

    add-long/2addr v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_35
    :goto_35
    :try_start_35
    invoke-super {p0, p1, p2, p3}, Lcom/applovin/shadow/okio/ForwardingSink;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->bytesReceived:J
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    move-exception p1

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$RequestBodySink;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_44
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.applovin.shadow.okhttp3.internal.connection.Exchange.ResponseBodySource (com.applovin.shadow.okhttp3.internal.connection.Exchange$ResponseBodySource)
.class public final Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;
.super Lcom/applovin/shadow/okio/ForwardingSource;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ResponseBodySource"
.end annotation


# instance fields
.field private bytesReceived:J

.field private closed:Z

.field private completed:Z

.field private final contentLength:J

.field private invokeStartEvent:Z

.field final synthetic this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;Lcom/applovin/shadow/okio/Source;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okio/Source;",
            "J)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-direct {p0, p2}, Lcom/applovin/shadow/okio/ForwardingSource;-><init>(Lcom/applovin/shadow/okio/Source;)V

    iput-wide p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->contentLength:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->invokeStartEvent:Z

    const-wide/16 p1, 0x0

    cmp-long v0, p3, p1

    if-nez v0, :cond_14

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    :cond_14
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->closed:Z

    :try_start_8
    invoke-super {p0}, Lcom/applovin/shadow/okio/ForwardingSource;->close()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public final complete(Ljava/io/IOException;)Ljava/io/IOException;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/io/IOException;",
            ">(TE;)TE;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->completed:Z

    if-eqz v0, :cond_5

    return-object p1

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->completed:Z

    if-nez p1, :cond_1e

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->invokeStartEvent:Z

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->invokeStartEvent:Z

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getEventListener$okhttp()Lcom/applovin/shadow/okhttp3/EventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getCall$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    move-result-object v1

    nop

    :cond_1e
    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    iget-wide v3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->bytesReceived:J

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->bodyComplete(JZZLjava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    return-object p1
.end method

.method public read(Lcom/applovin/shadow/okio/Buffer;J)J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "expected "

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->closed:Z

    if-nez v1, :cond_69

    :try_start_6
    invoke-virtual {p0}, Lcom/applovin/shadow/okio/ForwardingSource;->delegate()Lcom/applovin/shadow/okio/Source;

    move-result-object v1

    invoke-interface {v1, p1, p2, p3}, Lcom/applovin/shadow/okio/Source;->read(Lcom/applovin/shadow/okio/Buffer;J)J

    move-result-wide p1

    iget-boolean p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->invokeStartEvent:Z

    if-eqz p3, :cond_25

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->invokeStartEvent:Z

    iget-object p3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-virtual {p3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getEventListener$okhttp()Lcom/applovin/shadow/okhttp3/EventListener;

    move-result-object p3

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->this$0:Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getCall$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealCall;

    move-result-object v1

    nop

    goto :goto_25

    :catch_23
    move-exception p1

    goto :goto_64

    :cond_25
    :goto_25
    const/4 p3, 0x0

    const-wide/16 v1, -0x1

    cmp-long v3, p1, v1

    if-nez v3, :cond_30

    invoke-virtual {p0, p3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    return-wide v1

    :cond_30
    iget-wide v3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->bytesReceived:J

    add-long/2addr v3, p1

    iget-wide v5, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->contentLength:J

    cmp-long v7, v5, v1

    if-eqz v7, :cond_5a

    cmp-long v1, v3, v5

    if-gtz v1, :cond_3e

    goto :goto_5a

    :cond_3e
    new-instance p1, Ljava/net/ProtocolException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->contentLength:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " bytes but received "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5a
    :goto_5a
    iput-wide v3, p0, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->bytesReceived:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_63

    invoke-virtual {p0, p3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_63} :catch_23

    :cond_63
    return-wide p1

    :goto_64
    invoke-virtual {p0, p1}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange$ResponseBodySource;->complete(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_69
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
