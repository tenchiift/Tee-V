###### Class com.ctc.wstx.io.UTF8Writer (com.ctc.wstx.io.UTF8Writer)
.class public final Lcom/ctc/wstx/io/UTF8Writer;
.super Ljava/io/Writer;

# interfaces
.implements Lcom/ctc/wstx/io/CompletelyCloseable;


# static fields
.field private static final DEFAULT_BUF_LEN:I = 0xfa0

.field static final SURR1_FIRST:I = 0xd800

.field static final SURR1_LAST:I = 0xdbff

.field static final SURR2_FIRST:I = 0xdc00

.field static final SURR2_LAST:I = 0xdfff


# instance fields
.field final mAutoCloseOutput:Z

.field final mConfig:Lcom/ctc/wstx/api/WriterConfig;

.field final mOut:Ljava/io/OutputStream;

.field mOutBuffer:[B

.field final mOutBufferLast:I

.field mOutPtr:I

.field mSurrogate:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/WriterConfig;Ljava/io/OutputStream;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    iput-object p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    iput-boolean p3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mAutoCloseOutput:Z

    iput-object p2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    const/16 p2, 0xfa0

    if-nez p1, :cond_13

    new-array p1, p2, [B

    goto :goto_17

    :cond_13
    invoke-virtual {p1, p2}, Lcom/ctc/wstx/api/WriterConfig;->allocFullBBuffer(I)[B

    move-result-object p1

    :goto_17
    iput-object p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    array-length p1, p1

    add-int/lit8 p1, p1, -0x4

    iput p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBufferLast:I

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    return-void
.end method

.method private final _close(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    if-lez v2, :cond_13

    iget-object v3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    invoke-virtual {v3, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    iput v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    :cond_13
    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    if-eqz v2, :cond_1a

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/api/WriterConfig;->freeFullBBuffer([B)V

    :cond_1a
    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_21
    iget p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lez p1, :cond_2a

    iput v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    invoke-direct {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_2a
    return-void
.end method

.method private final _convertSurrogate(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    const v1, 0xdc00

    if-lt p1, v1, :cond_1b

    const v2, 0xdfff

    if-gt p1, v2, :cond_1b

    const v2, 0xd800

    sub-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0xa

    const/high16 v2, 0x10000

    add-int/2addr v0, v2

    sub-int/2addr p1, v1

    add-int/2addr p1, v0

    return p1

    :cond_1b
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Broken surrogate pair: first char 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", second 0x"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; illegal combination"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private throwIllegal(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x10ffff

    const-string v1, "Illegal character point (0x"

    if-gt p1, v0, :cond_64

    const v0, 0xd800

    if-lt p1, v0, :cond_49

    const v0, 0xdbff

    const-string v1, ")"

    if-gt p1, v0, :cond_2e

    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unmatched first part of surrogate pair (0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unmatched second part of surrogate pair (0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_49
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") to output"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_64
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") to output; max is 0x10FFFF as per RFC 3629"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mAutoCloseOutput:Z

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/UTF8Writer;->_close(Z)V

    return-void
.end method

.method public closeCompletely()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/UTF8Writer;->_close(Z)V

    return-void
.end method

.method public flush()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    if-lez v0, :cond_10

    iget-object v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    if-eqz v1, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    iput v3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lez v0, :cond_9

    invoke-direct {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->_convertSurrogate(I)I

    move-result p1

    goto :goto_1e

    :cond_9
    const v0, 0xd800

    if-lt p1, v0, :cond_1e

    const v0, 0xdfff

    if-gt p1, v0, :cond_1e

    const v0, 0xdbff

    if-le p1, v0, :cond_1b

    invoke-direct {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_1b
    iput p1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    return-void

    :cond_1e
    :goto_1e
    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBufferLast:I

    if-lt v0, v1, :cond_2e

    iget-object v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    iput v3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    :cond_2e
    const/16 v0, 0x80

    if-ge p1, v0, :cond_3e

    iget-object v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void

    :cond_3e
    iget v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    const/16 v2, 0x800

    if-ge p1, v2, :cond_58

    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    add-int/lit8 v3, v1, 0x1

    shr-int/lit8 v4, p1, 0x6

    or-int/lit16 v4, v4, 0xc0

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v2, v3

    goto :goto_aa

    :cond_58
    const v2, 0xffff

    if-gt p1, v2, :cond_7b

    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    add-int/lit8 v3, v1, 0x1

    shr-int/lit8 v4, p1, 0xc

    or-int/lit16 v4, v4, 0xe0

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    add-int/lit8 v4, v1, 0x2

    shr-int/lit8 v5, p1, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v0

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    add-int/lit8 v1, v1, 0x3

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v2, v4

    goto :goto_aa

    :cond_7b
    const v2, 0x10ffff

    if-le p1, v2, :cond_83

    invoke-direct {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_83
    iget-object v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    add-int/lit8 v3, v1, 0x1

    shr-int/lit8 v4, p1, 0x12

    or-int/lit16 v4, v4, 0xf0

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    add-int/lit8 v4, v1, 0x2

    shr-int/lit8 v5, p1, 0xc

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v0

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    add-int/lit8 v3, v1, 0x3

    shr-int/lit8 v5, p1, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v0

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v1, v1, 0x4

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v2, v3

    :goto_aa
    iput v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/io/UTF8Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    if-ge p3, v0, :cond_e

    const/4 v0, 0x1

    if-ne p3, v0, :cond_d

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->write(I)V

    :cond_d
    return-void

    :cond_e
    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lez v0, :cond_22

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    add-int/lit8 p3, p3, -0x1

    invoke-direct {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->_convertSurrogate(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->write(I)V

    move p2, v0

    :cond_22
    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBufferLast:I

    add-int/2addr p3, p2

    :goto_29
    if-ge p2, p3, :cond_e9

    if-lt v0, v2, :cond_34

    iget-object v3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4, v0}, Ljava/io/OutputStream;->write([BII)V

    const/4 v0, 0x0

    :cond_34
    add-int/lit8 v3, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v4, 0x80

    if-ge p2, v4, :cond_60

    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    aput-byte p2, v1, v0

    sub-int p2, p3, v3

    sub-int v0, v2, v5

    if-le p2, v0, :cond_4a

    move p2, v0

    :cond_4a
    add-int v6, p2, v3

    :goto_4c
    move p2, v3

    move v0, v5

    if-lt p2, v6, :cond_51

    goto :goto_29

    :cond_51
    add-int/lit8 v3, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-lt p2, v4, :cond_5a

    goto :goto_60

    :cond_5a
    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    aput-byte p2, v1, v0

    goto :goto_4c

    :cond_60
    :goto_60
    const/16 v5, 0x800

    if-ge p2, v5, :cond_76

    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, p2, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v0, v0, 0x2

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    aput-byte p2, v1, v5

    goto :goto_e6

    :cond_76
    const v5, 0xd800

    if-lt p2, v5, :cond_cb

    const v5, 0xdfff

    if-le p2, v5, :cond_81

    goto :goto_cb

    :cond_81
    const v5, 0xdbff

    if-le p2, v5, :cond_8b

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    invoke-direct {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_8b
    iput p2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lt v3, p3, :cond_90

    goto :goto_e9

    :cond_90
    add-int/lit8 p2, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/UTF8Writer;->_convertSurrogate(I)I

    move-result v3

    const v5, 0x10ffff

    if-le v3, v5, :cond_a4

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_a4
    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, v3, 0x12

    or-int/lit16 v6, v6, 0xf0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v6, v0, 0x2

    shr-int/lit8 v7, v3, 0xc

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v5

    add-int/lit8 v5, v0, 0x3

    shr-int/lit8 v7, v3, 0x6

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v6

    add-int/lit8 v0, v0, 0x4

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v5

    goto/16 :goto_29

    :cond_cb
    :goto_cb
    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, p2, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v6, v0, 0x2

    shr-int/lit8 v7, p2, 0x6

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v5

    add-int/lit8 v0, v0, 0x3

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    aput-byte p2, v1, v6

    :goto_e6
    move p2, v3

    goto/16 :goto_29

    :cond_e9
    :goto_e9
    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    return-void
.end method

.method public write([C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/io/UTF8Writer;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    if-ge p3, v0, :cond_c

    const/4 v0, 0x1

    if-ne p3, v0, :cond_b

    aget-char p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/UTF8Writer;->write(I)V

    :cond_b
    return-void

    :cond_c
    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lez v0, :cond_1e

    add-int/lit8 v0, p2, 0x1

    aget-char p2, p1, p2

    add-int/lit8 p3, p3, -0x1

    invoke-direct {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->_convertSurrogate(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->write(I)V

    move p2, v0

    :cond_1e
    iget v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutBufferLast:I

    add-int/2addr p3, p2

    :goto_25
    if-ge p2, p3, :cond_df

    if-lt v0, v2, :cond_30

    iget-object v3, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOut:Ljava/io/OutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4, v0}, Ljava/io/OutputStream;->write([BII)V

    const/4 v0, 0x0

    :cond_30
    add-int/lit8 v3, p2, 0x1

    aget-char p2, p1, p2

    const/16 v4, 0x80

    if-ge p2, v4, :cond_58

    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    aput-byte p2, v1, v0

    sub-int p2, p3, v3

    sub-int v0, v2, v5

    if-le p2, v0, :cond_44

    move p2, v0

    :cond_44
    add-int v6, p2, v3

    :goto_46
    move p2, v3

    move v0, v5

    if-lt p2, v6, :cond_4b

    goto :goto_25

    :cond_4b
    add-int/lit8 v3, p2, 0x1

    aget-char p2, p1, p2

    if-lt p2, v4, :cond_52

    goto :goto_58

    :cond_52
    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    aput-byte p2, v1, v0

    goto :goto_46

    :cond_58
    :goto_58
    const/16 v5, 0x800

    if-ge p2, v5, :cond_6e

    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, p2, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v0, v0, 0x2

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    aput-byte p2, v1, v5

    goto :goto_dc

    :cond_6e
    const v5, 0xd800

    if-lt p2, v5, :cond_c1

    const v5, 0xdfff

    if-le p2, v5, :cond_79

    goto :goto_c1

    :cond_79
    const v5, 0xdbff

    if-le p2, v5, :cond_83

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    invoke-direct {p0, p2}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_83
    iput p2, p0, Lcom/ctc/wstx/io/UTF8Writer;->mSurrogate:I

    if-lt v3, p3, :cond_88

    goto :goto_df

    :cond_88
    add-int/lit8 p2, v3, 0x1

    aget-char v3, p1, v3

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/UTF8Writer;->_convertSurrogate(I)I

    move-result v3

    const v5, 0x10ffff

    if-le v3, v5, :cond_9a

    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/UTF8Writer;->throwIllegal(I)V

    :cond_9a
    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, v3, 0x12

    or-int/lit16 v6, v6, 0xf0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v6, v0, 0x2

    shr-int/lit8 v7, v3, 0xc

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v5

    add-int/lit8 v5, v0, 0x3

    shr-int/lit8 v7, v3, 0x6

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v6

    add-int/lit8 v0, v0, 0x4

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v5

    goto/16 :goto_25

    :cond_c1
    :goto_c1
    add-int/lit8 v5, v0, 0x1

    shr-int/lit8 v6, p2, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    aput-byte v6, v1, v0

    add-int/lit8 v6, v0, 0x2

    shr-int/lit8 v7, p2, 0x6

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v4

    int-to-byte v7, v7

    aput-byte v7, v1, v5

    add-int/lit8 v0, v0, 0x3

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    aput-byte p2, v1, v6

    :goto_dc
    move p2, v3

    goto/16 :goto_25

    :cond_df
    :goto_df
    iput v0, p0, Lcom/ctc/wstx/io/UTF8Writer;->mOutPtr:I

    return-void
.end method
