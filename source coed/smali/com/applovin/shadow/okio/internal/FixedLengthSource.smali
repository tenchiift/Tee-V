###### Class com.applovin.shadow.okio.internal.FixedLengthSource (com.applovin.shadow.okio.internal.FixedLengthSource)
.class public final Lcom/applovin/shadow/okio/internal/FixedLengthSource;
.super Lcom/applovin/shadow/okio/ForwardingSource;


# instance fields
.field private bytesReceived:J

.field private final size:J

.field private final truncate:Z


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okio/Source;JZ)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okio/ForwardingSource;-><init>(Lcom/applovin/shadow/okio/Source;)V

    iput-wide p2, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->size:J

    iput-boolean p4, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->truncate:Z

    return-void
.end method

.method private final truncateToSize(Lcom/applovin/shadow/okio/Buffer;J)V
    .registers 5

    new-instance v0, Lcom/applovin/shadow/okio/Buffer;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/Buffer;-><init>()V

    invoke-virtual {v0, p1}, Lcom/applovin/shadow/okio/Buffer;->writeAll(Lcom/applovin/shadow/okio/Source;)J

    invoke-virtual {p1, v0, p2, p3}, Lcom/applovin/shadow/okio/Buffer;->write(Lcom/applovin/shadow/okio/Buffer;J)V

    invoke-virtual {v0}, Lcom/applovin/shadow/okio/Buffer;->clear()V

    return-void
.end method


# virtual methods
.method public read(Lcom/applovin/shadow/okio/Buffer;J)J
    .registers 13

    iget-wide v0, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    iget-wide v2, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->size:J

    const-wide/16 v4, -0x1

    const-wide/16 v6, 0x0

    cmp-long v8, v0, v2

    if-lez v8, :cond_e

    move-wide p2, v6

    goto :goto_1c

    :cond_e
    iget-boolean v8, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->truncate:Z

    if-eqz v8, :cond_1c

    sub-long/2addr v2, v0

    cmp-long v0, v2, v6

    if-nez v0, :cond_18

    return-wide v4

    :cond_18
    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    :cond_1c
    :goto_1c
    invoke-super {p0, p1, p2, p3}, Lcom/applovin/shadow/okio/ForwardingSource;->read(Lcom/applovin/shadow/okio/Buffer;J)J

    move-result-wide p2

    cmp-long v0, p2, v4

    if-eqz v0, :cond_29

    iget-wide v1, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    add-long/2addr v1, p2

    iput-wide v1, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    :cond_29
    iget-wide v1, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    iget-wide v3, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->size:J

    cmp-long v5, v1, v3

    if-gez v5, :cond_33

    if-eqz v0, :cond_37

    :cond_33
    cmp-long v0, v1, v3

    if-lez v0, :cond_6c

    :cond_37
    cmp-long v0, p2, v6

    if-lez v0, :cond_4c

    cmp-long p2, v1, v3

    if-lez p2, :cond_4c

    invoke-virtual {p1}, Lcom/applovin/shadow/okio/Buffer;->size()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    iget-wide v2, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->size:J

    sub-long/2addr v0, v2

    sub-long/2addr p2, v0

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->truncateToSize(Lcom/applovin/shadow/okio/Buffer;J)V

    :cond_4c
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "expected "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->size:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " bytes but got "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/applovin/shadow/okio/internal/FixedLengthSource;->bytesReceived:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    return-wide p2
.end method
