###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Reader (com.applovin.shadow.okhttp3.internal.http2.Http2Reader)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

.field private static final logger:Ljava/util/logging/Logger;


# instance fields
.field private final client:Z

.field private final continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

.field private final hpackReader:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;

.field private final source:Lcom/applovin/shadow/okio/BufferedSource;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    const-class v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lcom/applovin/shadow/okio/BufferedSource;Z)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->client:Z

    new-instance v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-direct {v1, p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;-><init>(Lcom/applovin/shadow/okio/BufferedSource;)V

    iput-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v2, 0x1000

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;-><init>(Lcom/applovin/shadow/okio/Source;IIILkotlin/jvm/internal/g;)V

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->hpackReader:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;

    return-void
.end method

.method public static final synthetic access$getLogger$cp()Ljava/util/logging/Logger;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->logger:Ljava/util/logging/Logger;

    return-object v0
.end method

.method private final readData(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_38

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    and-int/lit8 v2, p3, 0x20

    if-nez v2, :cond_30

    and-int/lit8 v2, p3, 0x8

    if-eqz v2, :cond_1e

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v1

    const/16 v2, 0xff

    invoke-static {v1, v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v1

    :cond_1e
    sget-object v2, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    invoke-virtual {v2, p2, p3, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;->lengthWithoutPadding(III)I

    move-result p2

    iget-object p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p1, v0, p4, p3, p2}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->data(ZILcom/applovin/shadow/okio/BufferedSource;I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    int-to-long p2, v1

    invoke-interface {p1, p2, p3}, Lcom/applovin/shadow/okio/BufferedSource;->skip(J)V

    return-void

    :cond_30
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR: FLAG_COMPRESSED without SETTINGS_COMPRESS_DATA"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_38
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR: TYPE_DATA streamId == 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readGoAway(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p3, 0x8

    if-lt p2, p3, :cond_3e

    if-nez p4, :cond_36

    iget-object p4, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p4}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result p4

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v0

    sub-int/2addr p2, p3

    sget-object p3, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode$Companion;

    invoke-virtual {p3, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode$Companion;->fromHttp2(I)Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;

    move-result-object p3

    if-eqz p3, :cond_2a

    sget-object v0, Lcom/applovin/shadow/okio/ByteString;->EMPTY:Lcom/applovin/shadow/okio/ByteString;

    if-lez p2, :cond_26

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    int-to-long v1, p2

    invoke-interface {v0, v1, v2}, Lcom/applovin/shadow/okio/BufferedSource;->readByteString(J)Lcom/applovin/shadow/okio/ByteString;

    move-result-object v0

    :cond_26
    invoke-interface {p1, p4, p3, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->goAway(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;Lcom/applovin/shadow/okio/ByteString;)V

    return-void

    :cond_2a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_GOAWAY unexpected error code: "

    invoke-static {v0, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_36
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_GOAWAY streamId != 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3e
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_GOAWAY length < 8: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readHeaderBlock(IIII)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII)",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/internal/http2/Header;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-virtual {v0, p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->setLeft(I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->getLeft()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->setLength(I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-virtual {p1, p2}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->setPadding(I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-virtual {p1, p3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->setFlags(I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->continuation:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;

    invoke-virtual {p1, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->setStreamId(I)V

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->hpackReader:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;

    nop

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->hpackReader:Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Hpack$Reader;->getAndResetHeaderList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final readHeaders(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_30

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    and-int/lit8 v2, p3, 0x8

    if-eqz v2, :cond_1a

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v1

    const/16 v2, 0xff

    invoke-static {v1, v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v1

    :cond_1a
    and-int/lit8 v2, p3, 0x20

    if-eqz v2, :cond_23

    invoke-direct {p0, p1, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readPriority(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;I)V

    add-int/lit8 p2, p2, -0x5

    :cond_23
    sget-object v2, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    invoke-virtual {v2, p2, p3, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;->lengthWithoutPadding(III)I

    move-result p2

    invoke-direct {p0, p2, v1, p3, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readHeaderBlock(IIII)Ljava/util/List;

    move-result-object p2

    const/4 p3, -0x1

    nop

    return-void

    :cond_30
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR: TYPE_HEADERS streamId == 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readPing(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    if-ne p2, v0, :cond_24

    if-nez p4, :cond_1c

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p2}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result p2

    iget-object p4, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p4}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result p4

    const/4 v0, 0x1

    and-int/2addr p3, v0

    if-eqz p3, :cond_17

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    invoke-interface {p1, v0, p2, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->ping(ZII)V

    return-void

    :cond_1c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_PING streamId != 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_PING length != 8: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readPriority(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v0

    const/high16 v1, -0x80000000

    and-int/2addr v1, v0

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    const v3, 0x7fffffff

    and-int/2addr v0, v3

    iget-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v3}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v3

    const/16 v4, 0xff

    invoke-static {v3, v4}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v3

    add-int/2addr v3, v2

    invoke-interface {p1, p2, v0, v3, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->priority(IIIZ)V

    return-void
.end method

.method private final readPriority(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p3, 0x5

    if-ne p2, p3, :cond_11

    if-eqz p4, :cond_9

    invoke-direct {p0, p1, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readPriority(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;I)V

    return-void

    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_PRIORITY streamId == 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_PRIORITY length: "

    const-string p4, " != 5"

    invoke-static {p2, p3, p4}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readPushPromise(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_2e

    and-int/lit8 v0, p3, 0x8

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v0

    const/16 v1, 0xff

    invoke-static {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v1, v2

    sget-object v2, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    add-int/lit8 p2, p2, -0x4

    invoke-virtual {v2, p2, p3, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;->lengthWithoutPadding(III)I

    move-result p2

    invoke-direct {p0, p2, v0, p3, p4}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readHeaderBlock(IIII)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p4, v1, p2}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->pushPromise(IILjava/util/List;)V

    return-void

    :cond_2e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR: TYPE_PUSH_PROMISE streamId == 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readRstStream(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p3, 0x4

    if-ne p2, p3, :cond_2b

    if-eqz p4, :cond_23

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p2}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result p2

    sget-object p3, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode$Companion;

    invoke-virtual {p3, p2}, Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode$Companion;->fromHttp2(I)Lcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;

    move-result-object p3

    if-eqz p3, :cond_17

    invoke-interface {p1, p4, p3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->rstStream(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;)V

    return-void

    :cond_17
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_RST_STREAM unexpected error code: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_23
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_RST_STREAM streamId == 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_RST_STREAM length: "

    const-string p4, " != 4"

    invoke-static {p2, p3, p4}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readSettings(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p4, :cond_9d

    const/4 p4, 0x1

    and-int/2addr p3, p4

    if-eqz p3, :cond_14

    if-nez p2, :cond_c

    invoke-interface {p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->ackSettings()V

    return-void

    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "FRAME_SIZE_ERROR ack frame should be empty!"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_14
    rem-int/lit8 p3, p2, 0x6

    if-nez p3, :cond_91

    new-instance p3, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;

    invoke-direct {p3}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0, p2}, Luc/j;->w(II)Luc/f;

    move-result-object p2

    const/4 v1, 0x6

    invoke-static {p2, v1}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object p2

    iget v1, p2, Luc/d;->a:I

    iget v2, p2, Luc/d;->b:I

    iget p2, p2, Luc/d;->c:I

    if-lez p2, :cond_31

    if-le v1, v2, :cond_35

    :cond_31
    if-gez p2, :cond_8d

    if-gt v2, v1, :cond_8d

    :cond_35
    :goto_35
    iget-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v3}, Lcom/applovin/shadow/okio/BufferedSource;->readShort()S

    move-result v3

    const v4, 0xffff

    invoke-static {v3, v4}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(SI)I

    move-result v3

    iget-object v4, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v4}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v4

    const/4 v5, 0x2

    if-eq v3, v5, :cond_79

    const/4 v5, 0x3

    const/4 v6, 0x4

    if-eq v3, v5, :cond_77

    if-eq v3, v6, :cond_6b

    const/4 v5, 0x5

    if-eq v3, v5, :cond_55

    goto :goto_86

    :cond_55
    const/16 v5, 0x4000

    if-lt v4, v5, :cond_5f

    const v5, 0xffffff

    if-gt v4, v5, :cond_5f

    goto :goto_86

    :cond_5f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR SETTINGS_MAX_FRAME_SIZE: "

    invoke-static {v4, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6b
    if-ltz v4, :cond_6f

    const/4 v3, 0x7

    goto :goto_86

    :cond_6f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR SETTINGS_INITIAL_WINDOW_SIZE > 2^31 - 1"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_77
    const/4 v3, 0x4

    goto :goto_86

    :cond_79
    if-eqz v4, :cond_86

    if-ne v4, p4, :cond_7e

    goto :goto_86

    :cond_7e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "PROTOCOL_ERROR SETTINGS_ENABLE_PUSH != 0 or 1"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    :goto_86
    invoke-virtual {p3, v3, v4}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set(II)Lcom/applovin/shadow/okhttp3/internal/http2/Settings;

    if-eq v1, v2, :cond_8d

    add-int/2addr v1, p2

    goto :goto_35

    :cond_8d
    invoke-interface {p1, v0, p3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->settings(ZLcom/applovin/shadow/okhttp3/internal/http2/Settings;)V

    return-void

    :cond_91
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_SETTINGS length % 6 != 0: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_9d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "TYPE_SETTINGS streamId != 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readWindowUpdate(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p3, 0x4

    if-ne p2, p3, :cond_22

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {p2}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result p2

    const-wide/32 v0, 0x7fffffff

    invoke-static {p2, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(IJ)J

    move-result-wide p2

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-eqz v2, :cond_1a

    invoke-interface {p1, p4, p2, p3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;->windowUpdate(IJ)V

    return-void

    :cond_1a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "windowSizeIncrement was 0"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    new-instance p1, Ljava/io/IOException;

    const-string p3, "TYPE_WINDOW_UPDATE length !=4: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/Source;->close()V

    return-void
.end method

.method public final nextFrame(ZLcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    const-wide/16 v1, 0x9

    invoke-interface {v0, v1, v2}, Lcom/applovin/shadow/okio/BufferedSource;->require(J)V
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_7} :catch_9f

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-static {v0}, Lcom/applovin/shadow/okhttp3/internal/Util;->readMedium(Lcom/applovin/shadow/okio/BufferedSource;)I

    move-result v4

    const/16 v0, 0x4000

    if-gt v4, v0, :cond_93

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v0

    const/16 v1, 0xff

    invoke-static {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v5

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v0

    invoke-static {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v6

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v0

    const v1, 0x7fffffff

    and-int v3, v0, v1

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->logger:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_46

    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    const/4 v2, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->frameLog(ZIIII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_46
    if-eqz p1, :cond_66

    const/4 p1, 0x4

    if-ne v5, p1, :cond_4c

    goto :goto_66

    :cond_4c
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expected a SETTINGS frame but was "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    invoke-virtual {v0, v5}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->formattedType$okhttp(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_66
    :goto_66
    packed-switch v5, :pswitch_data_a2

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    int-to-long v0, v4

    invoke-interface {p1, v0, v1}, Lcom/applovin/shadow/okio/BufferedSource;->skip(J)V

    goto :goto_91

    :pswitch_70
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readWindowUpdate(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_74
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readGoAway(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_78
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readPing(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_7c
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readPushPromise(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_80
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readSettings(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_84
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readRstStream(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_88
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readPriority(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    goto :goto_91

    :pswitch_8c
    nop

    goto :goto_91

    :pswitch_8e
    invoke-direct {p0, p2, v4, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->readData(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;III)V

    :goto_91
    const/4 p1, 0x1

    return p1

    :cond_93
    new-instance p1, Ljava/io/IOException;

    const-string p2, "FRAME_SIZE_ERROR: "

    invoke-static {v4, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_9f
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_8e
        :pswitch_8c
        :pswitch_88
        :pswitch_84
        :pswitch_80
        :pswitch_7c
        :pswitch_78
        :pswitch_74
        :pswitch_70
    .end packed-switch
.end method

.method public final readConnectionPreface(Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->client:Z

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->nextFrame(ZLcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;)Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_4d

    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Required SETTINGS preface not received"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_14
    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->source:Lcom/applovin/shadow/okio/BufferedSource;

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->CONNECTION_PREFACE:Lcom/applovin/shadow/okio/ByteString;

    invoke-virtual {v0}, Lcom/applovin/shadow/okio/ByteString;->size()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v1, v2}, Lcom/applovin/shadow/okio/BufferedSource;->readByteString(J)Lcom/applovin/shadow/okio/ByteString;

    move-result-object p1

    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_47

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "<< CONNECTION "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/applovin/shadow/okio/ByteString;->hex()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/applovin/shadow/okhttp3/internal/Util;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_47
    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    :goto_4d
    return-void

    :cond_4e
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected a connection header but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/applovin/shadow/okio/ByteString;->utf8()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Reader.Companion (com.applovin.shadow.okhttp3.internal.http2.Http2Reader$Companion)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;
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

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLogger()Ljava/util/logging/Logger;
    .registers 2

    invoke-static {}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->access$getLogger$cp()Ljava/util/logging/Logger;

    move-result-object v0

    return-object v0
.end method

.method public final lengthWithoutPadding(III)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_6

    add-int/lit8 p1, p1, -0x1

    :cond_6
    if-gt p3, p1, :cond_a

    sub-int/2addr p1, p3

    return p1

    :cond_a
    new-instance p2, Ljava/io/IOException;

    const-string v0, "PROTOCOL_ERROR padding "

    const-string v1, " > remaining length "

    invoke-static {p3, v0, p1, v1}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Reader.ContinuationSource (com.applovin.shadow.okhttp3.internal.http2.Http2Reader$ContinuationSource)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/shadow/okio/Source;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ContinuationSource"
.end annotation


# instance fields
.field private flags:I

.field private left:I

.field private length:I

.field private padding:I

.field private final source:Lcom/applovin/shadow/okio/BufferedSource;

.field private streamId:I


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okio/BufferedSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    return-void
.end method

.method private final readContinuationHeader()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->streamId:I

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-static {v1}, Lcom/applovin/shadow/okhttp3/internal/Util;->readMedium(Lcom/applovin/shadow/okio/BufferedSource;)I

    move-result v1

    iput v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    iput v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->length:I

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v1

    const/16 v2, 0xff

    invoke-static {v1, v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v7

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readByte()B

    move-result v1

    invoke-static {v1, v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v1

    iput v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->flags:I

    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;->getLogger()Ljava/util/logging/Logger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Companion;->getLogger()Ljava/util/logging/Logger;

    move-result-object v1

    sget-object v3, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http2/Http2;

    iget v5, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->streamId:I

    iget v6, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->length:I

    iget v8, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->flags:I

    const/4 v4, 0x1

    invoke-virtual/range {v3 .. v8}, Lcom/applovin/shadow/okhttp3/internal/http2/Http2;->frameLog(ZIIII)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_46
    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v1}, Lcom/applovin/shadow/okio/BufferedSource;->readInt()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v1, v2

    iput v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->streamId:I

    const/16 v2, 0x9

    if-ne v7, v2, :cond_61

    if-ne v1, v0, :cond_59

    return-void

    :cond_59
    new-instance v0, Ljava/io/IOException;

    const-string v1, "TYPE_CONTINUATION streamId changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_61
    new-instance v0, Ljava/io/IOException;

    const-string v1, " != TYPE_CONTINUATION"

    invoke-static {v7, v1}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public final getFlags()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->flags:I

    return v0
.end method

.method public final getLeft()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    return v0
.end method

.method public final getLength()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->length:I

    return v0
.end method

.method public final getPadding()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->padding:I

    return v0
.end method

.method public final getStreamId()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->streamId:I

    return v0
.end method

.method public read(Lcom/applovin/shadow/okio/Buffer;J)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    const-wide/16 v1, -0x1

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    iget v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->padding:I

    int-to-long v3, v3

    invoke-interface {v0, v3, v4}, Lcom/applovin/shadow/okio/BufferedSource;->skip(J)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->padding:I

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_18

    return-wide v1

    :cond_18
    nop

    goto :goto_0

    :cond_1a
    iget-object v3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    int-to-long v4, v0

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-interface {v3, p1, p2, p3}, Lcom/applovin/shadow/okio/Source;->read(Lcom/applovin/shadow/okio/Buffer;J)J

    move-result-wide p1

    cmp-long p3, p1, v1

    if-nez p3, :cond_2a

    return-wide v1

    :cond_2a
    iget p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    long-to-int v0, p1

    sub-int/2addr p3, v0

    iput p3, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    return-wide p1
.end method

.method public final setFlags(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->flags:I

    return-void
.end method

.method public final setLeft(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->left:I

    return-void
.end method

.method public final setLength(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->length:I

    return-void
.end method

.method public final setPadding(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->padding:I

    return-void
.end method

.method public final setStreamId(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->streamId:I

    return-void
.end method

.method public timeout()Lcom/applovin/shadow/okio/Timeout;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$ContinuationSource;->source:Lcom/applovin/shadow/okio/BufferedSource;

    invoke-interface {v0}, Lcom/applovin/shadow/okio/Source;->timeout()Lcom/applovin/shadow/okio/Timeout;

    move-result-object v0

    return-object v0
.end method

###### Class com.applovin.shadow.okhttp3.internal.http2.Http2Reader.Handler (com.applovin.shadow.okhttp3.internal.http2.Http2Reader$Handler)
.class public interface abstract Lcom/applovin/shadow/okhttp3/internal/http2/Http2Reader$Handler;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Handler"
.end annotation


# virtual methods
.method public abstract ackSettings()V
.end method

.method public abstract alternateService(ILjava/lang/String;Lcom/applovin/shadow/okio/ByteString;Ljava/lang/String;IJ)V
.end method

.method public abstract data(ZILcom/applovin/shadow/okio/BufferedSource;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract goAway(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;Lcom/applovin/shadow/okio/ByteString;)V
.end method

.method public abstract headers(ZIILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZII",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/internal/http2/Header;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract ping(ZII)V
.end method

.method public abstract priority(IIIZ)V
.end method

.method public abstract pushPromise(IILjava/util/List;)V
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
.end method

.method public abstract rstStream(ILcom/applovin/shadow/okhttp3/internal/http2/ErrorCode;)V
.end method

.method public abstract settings(ZLcom/applovin/shadow/okhttp3/internal/http2/Settings;)V
.end method

.method public abstract windowUpdate(IJ)V
.end method
