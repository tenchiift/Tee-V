###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Writer (com.applovin.shadow.okhttp3.internal.http2.Http2Writer)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;

.field private static final logger:Ljava/util/logging/Logger;


# instance fields
.field private final client:Z

.field private closed:Z

.field private final hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

.field private final hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

.field private maxFrameSize:I

.field private final sink:Lcom/applovin/shadow/okio/BufferedSink;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;

    const-class v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lcom/applovin/shadow/okio/BufferedSink;Z)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->client:Z

    new-instance v3, Lcom/applovin/shadow/okio/Buffer;

    invoke-direct {v3}, Lcom/applovin/shadow/okio/Buffer;-><init>()V

    iput-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    const/16 p1, 0x4000

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;-><init>(IZLcom/applovin/shadow/okio/Buffer;ILkotlin/jvm/internal/g;)V

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    return-void
.end method

.method private final writeContinuationFrames(IJ)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_21

    iget v2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    int-to-long v2, v2

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    sub-long/2addr p2, v2

    long-to-int v4, v2

    cmp-long v5, p2, v0

    if-nez v5, :cond_15

    const/4 v0, 0x4

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    const/16 v1, 0x9

    nop

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    invoke-interface {v0, v1, v2, v3}, Lcom/applovin/shadow/okio/Sink;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    goto :goto_0

    :cond_21
    return-void
.end method


# virtual methods
.method public final declared-synchronized applyAndAckSettings(Lcom/applovin/shadow/okhttp3/internal/http2/Settings;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_29

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    invoke-virtual {p1, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->getMaxFrameSize(I)I

    move-result v0

    iput v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->getHeaderTableSize()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1e

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->getHeaderTableSize()I

    move-result p1

    nop

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_31

    :cond_1e
    :goto_1e
    const/4 p1, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x0

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_1c

    monitor-exit p0

    return-void

    :cond_29
    :try_start_29
    new-instance p1, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_1c

    throw p1
.end method

.method public declared-synchronized close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/Sink;->close()V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-void

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public final declared-synchronized connectionPreface()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ">> CONNECTION "

    monitor-enter p0

    :try_start_3
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v1, :cond_44

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->client:Z
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_34

    if-nez v1, :cond_d

    monitor-exit p0

    return-void

    :cond_d
    :try_start_d
    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_36

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->CONNECTION_PREFACE:Lcom/applovin/shadow/okio/ByteString;

    invoke-virtual {v0}, Lcom/applovin/shadow/okio/ByteString;->hex()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_36

    :catchall_34
    move-exception v0

    goto :goto_4c

    :cond_36
    :goto_36
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->CONNECTION_PREFACE:Lcom/applovin/shadow/okio/ByteString;

    invoke-interface {v0, v1}, Lcom/applovin/shadow/okio/BufferedSink;->write(Lcom/applovin/shadow/okio/ByteString;)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_42
    .catchall {:try_start_d .. :try_end_42} :catchall_34

    monitor-exit p0

    return-void

    :cond_44
    :try_start_44
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_4c
    monitor-exit p0
    :try_end_4d
    .catchall {:try_start_44 .. :try_end_4d} :catchall_34

    throw v0
.end method

.method public final declared-synchronized data(ZILcom/applovin/shadow/okio/Buffer;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_c

    invoke-virtual {p0, p2, p1, p3, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->dataFrame(IILcom/applovin/shadow/okio/Buffer;I)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    goto :goto_14

    :cond_c
    :try_start_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_a

    throw p1
.end method

.method public final dataFrame(IILcom/applovin/shadow/okio/Buffer;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    nop

    if-lez p4, :cond_a

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    int-to-long v0, p4

    invoke-interface {p1, p3, v0, v1}, Lcom/applovin/shadow/okio/Sink;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    :cond_a
    return-void
.end method

.method public final declared-synchronized flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    goto :goto_16

    :cond_e
    :try_start_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_c

    throw v0
.end method

.method public final frameHeader(IIII)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->logger:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_19

    sget-object v2, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    const/4 v3, 0x0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->frameLog(ZIIII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_1d

    :cond_19
    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    :goto_1d
    iget p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    if-gt v5, p1, :cond_53

    const/high16 p1, -0x80000000

    and-int/2addr p1, v4

    if-nez p1, :cond_43

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-static {p1, v5}, Lcom/applovin/shadow/okhttp3/internal/Util;->writeMedium(Lcom/applovin/shadow/okio/BufferedSink;I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    and-int/lit16 p2, v6, 0xff

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeByte(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    and-int/lit16 p2, v7, 0xff

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeByte(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    const p2, 0x7fffffff

    and-int/2addr p2, v4

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    return-void

    :cond_43
    const-string p1, "reserved bit set: "

    invoke-static {v4, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_53
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "FRAME_SIZE_ERROR length > "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final getHpackWriter()Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    return-object v0
.end method

.method public final declared-synchronized goAway(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_3d

    invoke-virtual {p2}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->getHttpCode()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_35

    array-length v0, p3

    add-int/lit8 v0, v0, 0x8

    const/4 v1, 0x7

    const/4 v2, 0x0

    nop

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {v0, p1}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-virtual {p2}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->getHttpCode()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    array-length p1, p3

    if-nez p1, :cond_24

    const/4 v2, 0x1

    :cond_24
    if-nez v2, :cond_2e

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1, p3}, Lcom/applovin/shadow/okio/BufferedSink;->write([B)Lcom/applovin/shadow/okio/BufferedSink;

    goto :goto_2e

    :catchall_2c
    move-exception p1

    goto :goto_45

    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_2c

    monitor-exit p0

    return-void

    :cond_35
    :try_start_35
    const-string p1, "errorCode.httpCode == -1"

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_35 .. :try_end_46} :catchall_2c

    throw p1
.end method

.method public final declared-synchronized headers(ZILjava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/internal/http2/Header;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    nop

    iget-object p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    invoke-virtual {p3}, Lcom/applovin/shadow/okio/Buffer;->size()J

    move-result-wide v0

    iget p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    int-to-long v2, p3

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    cmp-long p3, v0, v2

    if-nez p3, :cond_1b

    const/4 v4, 0x4

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    if-eqz p1, :cond_20

    or-int/lit8 v4, v4, 0x1

    :cond_20
    long-to-int p1, v2

    const/4 v5, 0x1

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    iget-object v4, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    invoke-interface {p1, v4, v2, v3}, Lcom/applovin/shadow/okio/Sink;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    if-lez p3, :cond_33

    sub-long/2addr v0, v2

    invoke-direct {p0, p2, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->writeContinuationFrames(IJ)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_31

    goto :goto_33

    :catchall_31
    move-exception p1

    goto :goto_3d

    :cond_33
    :goto_33
    monitor-exit p0

    return-void

    :cond_35
    :try_start_35
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_35 .. :try_end_3e} :catchall_31

    throw p1
.end method

.method public final maxDataLength()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    return v0
.end method

.method public final declared-synchronized ping(ZII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_1d

    const/16 v0, 0x8

    const/4 v1, 0x6

    const/4 v2, 0x0

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1, p3}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    goto :goto_25

    :cond_1d
    :try_start_1d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_1d .. :try_end_26} :catchall_1b

    throw p1
.end method

.method public final declared-synchronized pushPromise(IILjava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/internal/http2/Header;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackWriter:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Writer;

    nop

    iget-object p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    invoke-virtual {p3}, Lcom/applovin/shadow/okio/Buffer;->size()J

    move-result-wide v0

    iget p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->maxFrameSize:I

    int-to-long v2, p3

    const-wide/16 v4, 0x4

    sub-long/2addr v2, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p3, v2

    add-int/lit8 v2, p3, 0x4

    int-to-long v3, p3

    cmp-long p3, v0, v3

    if-nez p3, :cond_22

    const/4 v5, 0x4

    goto :goto_23

    :cond_22
    const/4 v5, 0x0

    :goto_23
    const/4 v6, 0x5

    nop

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    const v5, 0x7fffffff

    and-int/2addr p2, v5

    invoke-interface {v2, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->hpackBuffer:Lcom/applovin/shadow/okio/Buffer;

    invoke-interface {p2, v2, v3, v4}, Lcom/applovin/shadow/okio/Sink;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    if-lez p3, :cond_3e

    sub-long/2addr v0, v3

    invoke-direct {p0, p1, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->writeContinuationFrames(IJ)V
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_3c

    goto :goto_3e

    :catchall_3c
    move-exception p1

    goto :goto_48

    :cond_3e
    :goto_3e
    monitor-exit p0

    return-void

    :cond_40
    :try_start_40
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_3c

    throw p1
.end method

.method public final declared-synchronized rstStream(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_2a

    invoke-virtual {p2}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->getHttpCode()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_22

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x4

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-virtual {p2}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->getHttpCode()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_20

    monitor-exit p0

    return-void

    :catchall_20
    move-exception p1

    goto :goto_32

    :cond_22
    :try_start_22
    const-string p1, "Failed requirement."

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_2a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_22 .. :try_end_33} :catchall_20

    throw p1
.end method

.method public final declared-synchronized settings(Lcom/applovin/shadow/okhttp3/internal/http2/Settings;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v0, :cond_3d

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x6

    const/4 v1, 0x4

    const/4 v2, 0x0

    nop

    :goto_e
    const/16 v0, 0xa

    if-ge v2, v0, :cond_36

    invoke-virtual {p1, v2}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_33

    if-eq v2, v1, :cond_21

    const/4 v0, 0x7

    if-eq v2, v0, :cond_1f

    move v0, v2

    goto :goto_22

    :cond_1f
    const/4 v0, 0x4

    goto :goto_22

    :cond_21
    const/4 v0, 0x3

    :goto_22
    iget-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {v3, v0}, Lcom/applovin/shadow/okio/BufferedSink;->writeShort(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-virtual {p1, v2}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->get(I)I

    move-result v3

    invoke-interface {v0, v3}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    goto :goto_33

    :catchall_31
    move-exception p1

    goto :goto_45

    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_36
    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_31

    monitor-exit p0

    return-void

    :cond_3d
    :try_start_3d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_3d .. :try_end_46} :catchall_31

    throw p1
.end method

.method public final declared-synchronized windowUpdate(IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "windowSizeIncrement == 0 || windowSizeIncrement > 0x7fffffffL: "

    monitor-enter p0

    :try_start_3
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->closed:Z

    if-nez v1, :cond_3e

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-eqz v3, :cond_28

    const-wide/32 v1, 0x7fffffff

    cmp-long v3, p2, v1

    if-gtz v3, :cond_28

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x4

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    long-to-int p3, p2

    invoke-interface {p1, p3}, Lcom/applovin/shadow/okio/BufferedSink;->writeInt(I)Lcom/applovin/shadow/okio/BufferedSink;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer;->sink:Lcom/applovin/shadow/okio/BufferedSink;

    invoke-interface {p1}, Lcom/applovin/shadow/okio/BufferedSink;->flush()V
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_26

    monitor-exit p0

    return-void

    :catchall_26
    move-exception p1

    goto :goto_46

    :cond_28
    :try_start_28
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_28 .. :try_end_47} :catchall_26

    throw p1
.end method

###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Writer.Companion (com.applovin.shadow.okhttp3.internal.http2.Http2Writer$Companion)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Writer$Companion;-><init>()V

    return-void
.end method
