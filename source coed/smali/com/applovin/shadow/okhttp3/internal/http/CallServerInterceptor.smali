###### Class com.applovin.shadow.okhttp3.internal.http.CallServerInterceptor (com.applovin.shadow.okhttp3.internal.http.CallServerInterceptor)
.class public final Lcom/applovin/shadow/okhttp3/internal/http/CallServerInterceptor;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/shadow/okhttp3/Interceptor;


# instance fields
.field private final forWebSocket:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/applovin/shadow/okhttp3/internal/http/CallServerInterceptor;->forWebSocket:Z

    return-void
.end method

.method private final shouldIgnoreAndWaitForRealResponse(I)Z
    .registers 4

    const/16 v0, 0x64

    const/4 v1, 0x1

    if-ne p1, v0, :cond_6

    return v1

    :cond_6
    const/16 v0, 0x66

    if-gt v0, p1, :cond_f

    const/16 v0, 0xc8

    if-ge p1, v0, :cond_f

    return v1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public intercept(Lcom/applovin/shadow/okhttp3/Interceptor$Chain;)Lcom/applovin/shadow/okhttp3/Response;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Connection"

    const-string v1, "close"

    const-string v2, "HTTP "

    check-cast p1, Lcom/applovin/shadow/okhttp3/internal/http/RealInterceptorChain;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http/RealInterceptorChain;->getExchange$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;

    move-result-object v3

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http/RealInterceptorChain;->getRequest$okhttp()Lcom/applovin/shadow/okhttp3/Request;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Request;->body()Lcom/applovin/shadow/okhttp3/RequestBody;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    :try_start_1b
    nop

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Request;->method()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/applovin/shadow/okhttp3/internal/http/HttpMethod;->permitsRequestBody(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7e

    if-eqz v4, :cond_7e

    const-string v10, "100-continue"

    const-string v11, "Expect"

    invoke-virtual {p1, v11}, Lcom/applovin/shadow/okhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_43

    nop

    invoke-virtual {v3, v8}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_3b} :catch_40

    :try_start_3b
    nop
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3c} :catch_3e

    const/4 v11, 0x0

    goto :goto_45

    :catch_3e
    move-exception v4

    goto :goto_8d

    :catch_40
    move-exception v4

    move-object v10, v9

    goto :goto_8d

    :cond_43
    move-object v10, v9

    const/4 v11, 0x1

    :goto_45
    if-nez v10, :cond_6c

    :try_start_47
    invoke-virtual {v4}, Lcom/applovin/shadow/okhttp3/RequestBody;->isDuplex()Z

    move-result v12

    if-eqz v12, :cond_5d

    nop

    invoke-virtual {v3, p1, v8}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->createRequestBody(Lcom/applovin/shadow/okhttp3/Request;Z)Lcom/applovin/shadow/okio/Sink;

    move-result-object v8

    invoke-static {v8}, Lcom/applovin/shadow/okio/Okio;->buffer(Lcom/applovin/shadow/okio/Sink;)Lcom/applovin/shadow/okio/BufferedSink;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/applovin/shadow/okhttp3/RequestBody;->writeTo(Lcom/applovin/shadow/okio/BufferedSink;)V

    goto :goto_7c

    :catch_5a
    move-exception v4

    move v8, v11

    goto :goto_8d

    :cond_5d
    invoke-virtual {v3, p1, v7}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->createRequestBody(Lcom/applovin/shadow/okhttp3/Request;Z)Lcom/applovin/shadow/okio/Sink;

    move-result-object v8

    invoke-static {v8}, Lcom/applovin/shadow/okio/Okio;->buffer(Lcom/applovin/shadow/okio/Sink;)Lcom/applovin/shadow/okio/BufferedSink;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/applovin/shadow/okhttp3/RequestBody;->writeTo(Lcom/applovin/shadow/okio/BufferedSink;)V

    invoke-interface {v8}, Lcom/applovin/shadow/okio/Sink;->close()V

    goto :goto_7c

    :cond_6c
    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->noRequestBody()V

    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getConnection$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v8

    invoke-virtual {v8}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->isMultiplexed$okhttp()Z

    move-result v8

    if-nez v8, :cond_7c

    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->noNewExchangesOnConnection()V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_7c} :catch_5a

    :cond_7c
    :goto_7c
    move v8, v11

    goto :goto_82

    :cond_7e
    :try_start_7e
    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->noRequestBody()V
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_81} :catch_40

    move-object v10, v9

    :goto_82
    if-eqz v4, :cond_8a

    :try_start_84
    invoke-virtual {v4}, Lcom/applovin/shadow/okhttp3/RequestBody;->isDuplex()Z

    move-result v4

    if-nez v4, :cond_8b

    :cond_8a
    nop
    :try_end_8b
    .catch Ljava/io/IOException; {:try_start_84 .. :try_end_8b} :catch_3e

    :cond_8b
    move-object v4, v9

    goto :goto_97

    :goto_8d
    instance-of v11, v4, Lcom/applovin/shadow/okhttp3/internal/http2/ConnectionShutdownException;

    if-nez v11, :cond_18a

    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getHasFailure$okhttp()Z

    move-result v11

    if-eqz v11, :cond_189

    :goto_97
    if-nez v10, :cond_a5

    :try_start_99
    invoke-virtual {v3, v7}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10

    if-eqz v8, :cond_a5

    nop

    const/4 v8, 0x0

    goto :goto_a5

    :catch_a2
    move-exception p1

    goto/16 :goto_182

    :cond_a5
    :goto_a5
    invoke-virtual {v10, p1}, Lcom/applovin/shadow/okhttp3/Response$Builder;->request(Lcom/applovin/shadow/okhttp3/Request;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getConnection$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v11

    invoke-virtual {v11}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->handshake()Lcom/applovin/shadow/okhttp3/Handshake;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/applovin/shadow/okhttp3/Response$Builder;->handshake(Lcom/applovin/shadow/okhttp3/Handshake;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10

    invoke-virtual {v10, v5, v6}, Lcom/applovin/shadow/okhttp3/Response$Builder;->sentRequestAtMillis(J)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Lcom/applovin/shadow/okhttp3/Response$Builder;->receivedResponseAtMillis(J)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v10

    invoke-virtual {v10}, Lcom/applovin/shadow/okhttp3/Response$Builder;->build()Lcom/applovin/shadow/okhttp3/Response;

    move-result-object v10

    invoke-virtual {v10}, Lcom/applovin/shadow/okhttp3/Response;->code()I

    move-result v11

    invoke-direct {p0, v11}, Lcom/applovin/shadow/okhttp3/internal/http/CallServerInterceptor;->shouldIgnoreAndWaitForRealResponse(I)Z

    move-result v12

    if-eqz v12, :cond_fa

    invoke-virtual {v3, v7}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object v7

    if-eqz v8, :cond_d6

    nop

    :cond_d6
    invoke-virtual {v7, p1}, Lcom/applovin/shadow/okhttp3/Response$Builder;->request(Lcom/applovin/shadow/okhttp3/Request;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->getConnection$okhttp()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;

    move-result-object v7

    invoke-virtual {v7}, Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;->handshake()Lcom/applovin/shadow/okhttp3/Handshake;

    move-result-object v7

    invoke-virtual {p1, v7}, Lcom/applovin/shadow/okhttp3/Response$Builder;->handshake(Lcom/applovin/shadow/okhttp3/Handshake;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Lcom/applovin/shadow/okhttp3/Response$Builder;->sentRequestAtMillis(J)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {p1, v5, v6}, Lcom/applovin/shadow/okhttp3/Response$Builder;->receivedResponseAtMillis(J)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response$Builder;->build()Lcom/applovin/shadow/okhttp3/Response;

    move-result-object v10

    invoke-virtual {v10}, Lcom/applovin/shadow/okhttp3/Response;->code()I

    move-result v11

    :cond_fa
    nop

    iget-boolean p1, p0, Lcom/applovin/shadow/okhttp3/internal/http/CallServerInterceptor;->forWebSocket:Z

    if-eqz p1, :cond_112

    const/16 p1, 0x65

    if-ne v11, p1, :cond_112

    invoke-virtual {v10}, Lcom/applovin/shadow/okhttp3/Response;->newBuilder()Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    sget-object v5, Lcom/applovin/shadow/okhttp3/internal/Util;->EMPTY_RESPONSE:Lcom/applovin/shadow/okhttp3/ResponseBody;

    invoke-virtual {p1, v5}, Lcom/applovin/shadow/okhttp3/Response$Builder;->body(Lcom/applovin/shadow/okhttp3/ResponseBody;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response$Builder;->build()Lcom/applovin/shadow/okhttp3/Response;

    move-result-object p1

    goto :goto_122

    :cond_112
    invoke-virtual {v10}, Lcom/applovin/shadow/okhttp3/Response;->newBuilder()Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {v3, v10}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->openResponseBody(Lcom/applovin/shadow/okhttp3/Response;)Lcom/applovin/shadow/okhttp3/ResponseBody;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/applovin/shadow/okhttp3/Response$Builder;->body(Lcom/applovin/shadow/okhttp3/ResponseBody;)Lcom/applovin/shadow/okhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response$Builder;->build()Lcom/applovin/shadow/okhttp3/Response;

    move-result-object p1

    :goto_122
    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response;->request()Lcom/applovin/shadow/okhttp3/Request;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/applovin/shadow/okhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_13b

    const/4 v5, 0x2

    invoke-static {p1, v0, v9, v5, v9}, Lcom/applovin/shadow/okhttp3/Response;->header$default(Lcom/applovin/shadow/okhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13e

    :cond_13b
    invoke-virtual {v3}, Lcom/applovin/shadow/okhttp3/internal/connection/Exchange;->noNewExchangesOnConnection()V

    :cond_13e
    const/16 v0, 0xcc

    if-eq v11, v0, :cond_146

    const/16 v0, 0xcd

    if-ne v11, v0, :cond_181

    :cond_146
    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response;->body()Lcom/applovin/shadow/okhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_151

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    goto :goto_153

    :cond_151
    const-wide/16 v0, -0x1

    :goto_153
    const-wide/16 v5, 0x0

    cmp-long v3, v0, v5

    if-lez v3, :cond_181

    new-instance v0, Ljava/net/ProtocolException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " had non-zero Content-Length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/Response;->body()Lcom/applovin/shadow/okhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_176

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/ResponseBody;->contentLength()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    :cond_176
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_181
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_181} :catch_a2

    :cond_181
    return-object p1

    :goto_182
    if-eqz v4, :cond_188

    invoke-static {v4, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v4

    :cond_188
    throw p1

    :cond_189
    throw v4

    :cond_18a
    throw v4
.end method
