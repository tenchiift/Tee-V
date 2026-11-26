###### Class okhttp3.internal.ws.WebSocketWriter (okhttp3.internal.ws.WebSocketWriter)
.class public final Lokhttp3/internal/ws/WebSocketWriter;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final isClient:Z

.field private final maskCursor:Lvd/e$a;

.field private final maskKey:[B

.field private final messageBuffer:Lvd/e;

.field private messageDeflater:Lokhttp3/internal/ws/MessageDeflater;

.field private final minimumDeflateSize:J

.field private final noContextTakeover:Z

.field private final perMessageDeflate:Z

.field private final random:Ljava/util/Random;

.field private final sink:Lvd/f;

.field private final sinkBuffer:Lvd/e;

.field private writerClosed:Z


# direct methods
.method public constructor <init>(ZLvd/f;Ljava/util/Random;ZZJ)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->isClient:Z

    iput-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->sink:Lvd/f;

    iput-object p3, p0, Lokhttp3/internal/ws/WebSocketWriter;->random:Ljava/util/Random;

    iput-boolean p4, p0, Lokhttp3/internal/ws/WebSocketWriter;->perMessageDeflate:Z

    iput-boolean p5, p0, Lokhttp3/internal/ws/WebSocketWriter;->noContextTakeover:Z

    iput-wide p6, p0, Lokhttp3/internal/ws/WebSocketWriter;->minimumDeflateSize:J

    new-instance p3, Lvd/e;

    invoke-direct {p3}, Lvd/e;-><init>()V

    iput-object p3, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    invoke-interface {p2}, Lvd/f;->getBuffer()Lvd/e;

    move-result-object p2

    iput-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    const/4 p2, 0x0

    if-eqz p1, :cond_23

    const/4 p3, 0x4

    new-array p3, p3, [B

    goto :goto_24

    :cond_23
    move-object p3, p2

    :goto_24
    iput-object p3, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    if-eqz p1, :cond_2d

    new-instance p2, Lvd/e$a;

    invoke-direct {p2}, Lvd/e$a;-><init>()V

    :cond_2d
    iput-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    return-void
.end method

.method private final writeControlFrame(ILvd/h;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->writerClosed:Z

    if-nez v0, :cond_7b

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result v0

    int-to-long v1, v0

    const-wide/16 v3, 0x7d

    cmp-long v5, v1, v3

    if-gtz v5, :cond_73

    or-int/lit16 p1, p1, 0x80

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v1, p1}, Lvd/e;->r(I)V

    iget-boolean p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->isClient:Z

    if-eqz p1, :cond_5c

    or-int/lit16 p1, v0, 0x80

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v1, p1}, Lvd/e;->r(I)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->random:Ljava/util/Random;

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextBytes([B)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {p1, v1, v2, v3}, Lvd/e;->write([BII)V

    if-lez v0, :cond_6d

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    iget-wide v0, p1, Lvd/e;->b:J

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result v2

    invoke-virtual {p2, v2, p1}, Lvd/h;->F(ILvd/e;)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    iget-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {p1, p2}, Lvd/e;->l(Lvd/e$a;)Lvd/e$a;

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {p1, v0, v1}, Lvd/e$a;->b(J)I

    sget-object p1, Lokhttp3/internal/ws/WebSocketProtocol;->INSTANCE:Lokhttp3/internal/ws/WebSocketProtocol;

    iget-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {p1, p2, v0}, Lokhttp3/internal/ws/WebSocketProtocol;->toggleMask(Lvd/e$a;[B)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {p1}, Lvd/e$a;->close()V

    goto :goto_6d

    :cond_5c
    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {p1, v0}, Lvd/e;->r(I)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result v0

    invoke-virtual {p2, v0, p1}, Lvd/h;->F(ILvd/e;)V

    :cond_6d
    :goto_6d
    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sink:Lvd/f;

    invoke-interface {p1}, Lvd/f;->flush()V

    return-void

    :cond_73
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Payload size must be less than or equal to 125"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageDeflater:Lokhttp3/internal/ws/MessageDeflater;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lokhttp3/internal/ws/MessageDeflater;->close()V

    :cond_7
    return-void
.end method

.method public final getRandom()Ljava/util/Random;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->random:Ljava/util/Random;

    return-object v0
.end method

.method public final getSink()Lvd/f;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->sink:Lvd/f;

    return-object v0
.end method

.method public final writeClose(ILvd/h;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_8

    if-eqz p2, :cond_5

    goto :goto_8

    :cond_5
    sget-object p1, Lvd/h;->d:Lvd/h;

    goto :goto_26

    :cond_8
    :goto_8
    if-eqz p1, :cond_f

    sget-object v0, Lokhttp3/internal/ws/WebSocketProtocol;->INSTANCE:Lokhttp3/internal/ws/WebSocketProtocol;

    invoke-virtual {v0, p1}, Lokhttp3/internal/ws/WebSocketProtocol;->validateCloseCode(I)V

    :cond_f
    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, p1}, Lvd/e;->x(I)V

    if-eqz p2, :cond_20

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result p1

    invoke-virtual {p2, p1, v0}, Lvd/h;->F(ILvd/e;)V

    :cond_20
    iget-wide p1, v0, Lvd/e;->b:J

    invoke-virtual {v0, p1, p2}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object p1

    :goto_26
    const/16 p2, 0x8

    const/4 v0, 0x1

    :try_start_29
    invoke-direct {p0, p2, p1}, Lokhttp3/internal/ws/WebSocketWriter;->writeControlFrame(ILvd/h;)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2f

    iput-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->writerClosed:Z

    return-void

    :catchall_2f
    move-exception p1

    iput-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->writerClosed:Z

    throw p1
.end method

.method public final writeMessageFrame(ILvd/h;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->writerClosed:Z

    if-nez v0, :cond_b2

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    invoke-virtual {v0, p2}, Lvd/e;->q(Lvd/h;)V

    or-int/lit16 v0, p1, 0x80

    iget-boolean v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->perMessageDeflate:Z

    if-eqz v1, :cond_2e

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result p2

    int-to-long v1, p2

    iget-wide v3, p0, Lokhttp3/internal/ws/WebSocketWriter;->minimumDeflateSize:J

    cmp-long p2, v1, v3

    if-ltz p2, :cond_2e

    iget-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageDeflater:Lokhttp3/internal/ws/MessageDeflater;

    if-nez p2, :cond_27

    new-instance p2, Lokhttp3/internal/ws/MessageDeflater;

    iget-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->noContextTakeover:Z

    invoke-direct {p2, v0}, Lokhttp3/internal/ws/MessageDeflater;-><init>(Z)V

    iput-object p2, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageDeflater:Lokhttp3/internal/ws/MessageDeflater;

    :cond_27
    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    invoke-virtual {p2, v0}, Lokhttp3/internal/ws/MessageDeflater;->deflate(Lvd/e;)V

    or-int/lit16 v0, p1, 0xc0

    :cond_2e
    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    iget-wide p1, p1, Lvd/e;->b:J

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v1, v0}, Lvd/e;->r(I)V

    iget-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->isClient:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    const/16 v0, 0x80

    goto :goto_40

    :cond_3f
    const/4 v0, 0x0

    :goto_40
    const-wide/16 v2, 0x7d

    cmp-long v4, p1, v2

    if-gtz v4, :cond_4e

    long-to-int v2, p1

    or-int/2addr v0, v2

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v2, v0}, Lvd/e;->r(I)V

    goto :goto_6f

    :cond_4e
    const-wide/32 v2, 0xffff

    cmp-long v4, p1, v2

    if-gtz v4, :cond_63

    or-int/lit8 v0, v0, 0x7e

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v2, v0}, Lvd/e;->r(I)V

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    long-to-int v2, p1

    invoke-virtual {v0, v2}, Lvd/e;->x(I)V

    goto :goto_6f

    :cond_63
    or-int/lit8 v0, v0, 0x7f

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v2, v0}, Lvd/e;->r(I)V

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    invoke-virtual {v0, p1, p2}, Lvd/e;->w(J)V

    :goto_6f
    iget-boolean v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->isClient:Z

    if-eqz v0, :cond_a5

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->random:Ljava/util/Random;

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextBytes([B)V

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v3, v2

    invoke-virtual {v0, v2, v1, v3}, Lvd/e;->write([BII)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_a5

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    iget-object v3, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {v2, v3}, Lvd/e;->l(Lvd/e$a;)Lvd/e$a;

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {v2, v0, v1}, Lvd/e$a;->b(J)I

    sget-object v0, Lokhttp3/internal/ws/WebSocketProtocol;->INSTANCE:Lokhttp3/internal/ws/WebSocketProtocol;

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    iget-object v2, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskKey:[B

    invoke-virtual {v0, v1, v2}, Lokhttp3/internal/ws/WebSocketProtocol;->toggleMask(Lvd/e$a;[B)V

    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->maskCursor:Lvd/e$a;

    invoke-virtual {v0}, Lvd/e$a;->close()V

    :cond_a5
    iget-object v0, p0, Lokhttp3/internal/ws/WebSocketWriter;->sinkBuffer:Lvd/e;

    iget-object v1, p0, Lokhttp3/internal/ws/WebSocketWriter;->messageBuffer:Lvd/e;

    invoke-virtual {v0, v1, p1, p2}, Lvd/e;->write(Lvd/e;J)V

    iget-object p1, p0, Lokhttp3/internal/ws/WebSocketWriter;->sink:Lvd/f;

    invoke-interface {p1}, Lvd/f;->emit()Lvd/f;

    return-void

    :cond_b2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writePing(Lvd/h;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    invoke-direct {p0, v0, p1}, Lokhttp3/internal/ws/WebSocketWriter;->writeControlFrame(ILvd/h;)V

    return-void
.end method

.method public final writePong(Lvd/h;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xa

    invoke-direct {p0, v0, p1}, Lokhttp3/internal/ws/WebSocketWriter;->writeControlFrame(ILvd/h;)V

    return-void
.end method
