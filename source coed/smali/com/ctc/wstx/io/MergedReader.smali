###### Class com.ctc.wstx.io.MergedReader (com.ctc.wstx.io.MergedReader)
.class public final Lcom/ctc/wstx/io/MergedReader;
.super Ljava/io/Reader;


# instance fields
.field final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field mData:[C

.field final mEnd:I

.field final mIn:Ljava/io/Reader;

.field mPtr:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/Reader;[CII)V
    .registers 7

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/io/MergedReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iput-object p2, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    iput-object p3, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    iput p4, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    iput p5, p0, Lcom/ctc/wstx/io/MergedReader;->mEnd:I

    if-eqz p3, :cond_22

    if-ge p4, p5, :cond_12

    goto :goto_22

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, ", end "

    const-string p3, ")"

    const-string v0, "Trying to construct MergedReader with empty contents (start "

    invoke-static {v0, p4, p2, p5, p3}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    :goto_22
    return-void
.end method

.method private freeMergedBuffer()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-eqz v0, :cond_e

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    iget-object v1, p0, Lcom/ctc/wstx/io/MergedReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    if-eqz v1, :cond_e

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/api/ReaderConfig;->freeSmallCBuffer([C)V

    :cond_e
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

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedReader;->freeMergedBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method public mark(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->mark(I)V

    :cond_9
    return-void
.end method

.method public markSupported()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->markSupported()Z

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

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-eqz v0, :cond_16

    iget v1, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    aget-char v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iget v1, p0, Lcom/ctc/wstx/io/MergedReader;->mEnd:I

    if-lt v2, v1, :cond_15

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedReader;->freeMergedBuffer()V

    :cond_15
    return v0

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    return v0
.end method

.method public read([C)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/io/MergedReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-eqz v0, :cond_1c

    iget v1, p0, Lcom/ctc/wstx/io/MergedReader;->mEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    sub-int/2addr v1, v2

    if-le p3, v1, :cond_c

    move p3, v1

    :cond_c
    invoke-static {v0, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    iget p2, p0, Lcom/ctc/wstx/io/MergedReader;->mEnd:I

    if-lt p1, p2, :cond_1b

    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedReader;->freeMergedBuffer()V

    :cond_1b
    return p3

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p1

    return p1
.end method

.method public ready()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method public reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->reset()V

    :cond_9
    return-void
.end method

.method public skip(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mData:[C

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/ctc/wstx/io/MergedReader;->mEnd:I

    iget v3, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    sub-int/2addr v0, v3

    int-to-long v4, v0

    cmp-long v0, v4, p1

    if-lez v0, :cond_15

    long-to-int p2, p1

    add-int/2addr v3, p2

    iput v3, p0, Lcom/ctc/wstx/io/MergedReader;->mPtr:I

    return-wide v4

    :cond_15
    invoke-direct {p0}, Lcom/ctc/wstx/io/MergedReader;->freeMergedBuffer()V

    sub-long/2addr p1, v4

    goto :goto_1b

    :cond_1a
    move-wide v4, v1

    :goto_1b
    cmp-long v0, p1, v1

    if-lez v0, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/io/MergedReader;->mIn:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    add-long/2addr p1, v4

    return-wide p1

    :cond_27
    return-wide v4
.end method
