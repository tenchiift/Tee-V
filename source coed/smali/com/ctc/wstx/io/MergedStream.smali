###### Class com.ctc.wstx.io.MergedStream (com.ctc.wstx.io.MergedStream)
.class public final Lcom/ctc/wstx/io/MergedStream;
.super Ljava/io/InputStream;


# instance fields
.field private final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field private mData:[B

.field private final mEnd:I

.field private final mIn:Ljava/io/InputStream;

.field private mPtr:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BII)V
    .registers 6

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    if-eqz p2, :cond_10

    iput-object p1, p0, Lcom/ctc/wstx/io/MergedStream;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iput-object p2, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    iput p4, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    iput p5, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    return-void

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "InputStream `in` should not be `null`"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private freeMergedBuffer()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-eqz v0, :cond_e

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    iget-object v1, p0, Lcom/ctc/wstx/io/MergedStream;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    if-eqz v1, :cond_e

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/api/ReaderConfig;->freeFullBBuffer([B)V

    :cond_e
    return-void
.end method


# virtual methods
.method public available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    sub-int/2addr v0, v1

    return v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedStream;->freeMergedBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public declared-synchronized mark(I)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_f

    :cond_d
    :goto_d
    monitor-exit p0

    return-void

    :goto_f
    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_b

    throw p1
.end method

.method public markSupported()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-eqz v0, :cond_16

    iget v1, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iget v1, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    if-lt v2, v1, :cond_15

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedStream;->freeMergedBuffer()V

    :cond_15
    return v0

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/io/MergedStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-eqz v0, :cond_1c

    iget v1, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    sub-int/2addr v1, v2

    if-le p3, v1, :cond_c

    move p3, v1

    :cond_c
    invoke-static {v0, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    iget p2, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    if-lt p1, p2, :cond_1b

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedStream;->freeMergedBuffer()V

    :cond_1b
    return p3

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public declared-synchronized reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception v0

    goto :goto_f

    :cond_d
    :goto_d
    monitor-exit p0

    return-void

    :goto_f
    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_b

    throw v0
.end method

.method public skip(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mData:[B

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/ctc/wstx/io/MergedStream;->mEnd:I

    iget v3, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    sub-int/2addr v0, v3

    int-to-long v4, v0

    cmp-long v0, v4, p1

    if-lez v0, :cond_15

    long-to-int v0, p1

    add-int/2addr v3, v0

    iput v3, p0, Lcom/ctc/wstx/io/MergedStream;->mPtr:I

    return-wide p1

    :cond_15
    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedStream;->freeMergedBuffer()V

    sub-long/2addr p1, v4

    goto :goto_1b

    :cond_1a
    move-wide v4, v1

    :goto_1b
    cmp-long v0, p1, v1

    if-lez v0, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedStream;->mIn:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    add-long/2addr p1, v4

    return-wide p1

    :cond_27
    return-wide v4
.end method
