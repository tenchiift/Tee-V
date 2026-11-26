###### Class com.applovin.shadow.okio.Okio__OkioKt (com.applovin.shadow.okio.Okio__OkioKt)
.class final synthetic Lcom/applovin/shadow/okio/Okio__OkioKt;
.super Ljava/lang/Object;


# direct methods
.method public static final blackhole()Lcom/applovin/shadow/okio/Sink;
    .registers 1

    new-instance v0, Lcom/applovin/shadow/okio/BlackholeSink;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/BlackholeSink;-><init>()V

    return-object v0
.end method

.method public static final buffer(Lcom/applovin/shadow/okio/Sink;)Lcom/applovin/shadow/okio/BufferedSink;
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okio/RealBufferedSink;

    invoke-direct {v0, p0}, Lcom/applovin/shadow/okio/RealBufferedSink;-><init>(Lcom/applovin/shadow/okio/Sink;)V

    return-object v0
.end method

.method public static final buffer(Lcom/applovin/shadow/okio/Source;)Lcom/applovin/shadow/okio/BufferedSource;
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okio/RealBufferedSource;

    invoke-direct {v0, p0}, Lcom/applovin/shadow/okio/RealBufferedSource;-><init>(Lcom/applovin/shadow/okio/Source;)V

    return-object v0
.end method

.method public static final use(Ljava/io/Closeable;Lpc/l;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/io/Closeable;",
            "R:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Lpc/l<",
            "-TT;+TR;>;)TR;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_d

    if-eqz p0, :cond_1b

    :try_start_7
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_1b

    :catchall_b
    move-exception v0

    goto :goto_1b

    :catchall_d
    move-exception p1

    if-eqz p0, :cond_18

    :try_start_10
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception p0

    invoke-static {p1, p0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_18
    :goto_18
    move-object v1, v0

    move-object v0, p1

    move-object p1, v1

    :cond_1b
    :goto_1b
    if-nez v0, :cond_1e

    return-object p1

    :cond_1e
    throw v0
.end method
