###### Class com.ctc.wstx.sw.EncodingXmlWriter (com.ctc.wstx.sw.EncodingXmlWriter)
.class public abstract Lcom/ctc/wstx/sw/EncodingXmlWriter;
.super Lcom/ctc/wstx/sw/XmlWriter;


# static fields
.field static final BYTE_A:B = 0x61t

.field static final BYTE_AMP:B = 0x26t

.field static final BYTE_APOS:B = 0x27t

.field static final BYTE_COLON:B = 0x3at

.field static final BYTE_EQ:B = 0x3dt

.field static final BYTE_G:B = 0x67t

.field static final BYTE_GT:B = 0x3et

.field static final BYTE_HASH:B = 0x23t

.field static final BYTE_HYPHEN:B = 0x2dt

.field static final BYTE_L:B = 0x6ct

.field static final BYTE_LBRACKET:B = 0x5bt

.field static final BYTE_LT:B = 0x3ct

.field static final BYTE_M:B = 0x6dt

.field static final BYTE_O:B = 0x6ft

.field static final BYTE_P:B = 0x70t

.field static final BYTE_Q:B = 0x71t

.field static final BYTE_QMARK:B = 0x3ft

.field static final BYTE_QUOT:B = 0x22t

.field static final BYTE_RBRACKET:B = 0x5dt

.field static final BYTE_S:B = 0x73t

.field static final BYTE_SEMICOLON:B = 0x3bt

.field static final BYTE_SLASH:B = 0x2ft

.field static final BYTE_SPACE:B = 0x20t

.field static final BYTE_T:B = 0x74t

.field static final BYTE_U:B = 0x75t

.field static final BYTE_X:B = 0x78t

.field static final DEFAULT_BUFFER_SIZE:I = 0xfa0


# instance fields
.field private final mOut:Ljava/io/OutputStream;

.field protected mOutputBuffer:[B

.field protected mOutputPtr:I

.field protected mSurrogate:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p2, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;-><init>(Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;Z)V

    const/4 p3, 0x0

    iput p3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    iput-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOut:Ljava/io/OutputStream;

    const/16 p1, 0xfa0

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/api/WriterConfig;->allocFullBBuffer(I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iput p3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return-void
.end method


# virtual methods
.method public final calcSurrogate(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    const v1, 0xd800

    if-lt v0, v1, :cond_f

    const v2, 0xdbff

    if-le v0, v2, :cond_12

    :cond_f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate(I)V

    :cond_12
    const v2, 0xdc00

    if-lt p1, v2, :cond_1c

    const v3, 0xdfff

    if-le p1, v3, :cond_1f

    :cond_1c
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate(I)V

    :cond_1f
    sub-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0xa

    const/high16 v1, 0x10000

    add-int/2addr v0, v1

    sub-int/2addr p1, v2

    add-int/2addr p1, v0

    const v0, 0x10ffff

    if-gt p1, v0, :cond_2d

    return p1

    :cond_2d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal surrogate character pair, resulting code 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " above legal XML character range"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/api/WriterConfig;->freeFullBBuffer([B)V

    :cond_f
    if-nez p1, :cond_17

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAutoCloseOutput:Z

    if-eqz p1, :cond_16

    goto :goto_17

    :cond_16
    return-void

    :cond_17
    :goto_17
    iget-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOut:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOut:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public final flushBuffer()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    if-lez v0, :cond_10

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    if-eqz v1, :cond_10

    const/4 v2, 0x0

    iput v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOut:Ljava/io/OutputStream;

    invoke-virtual {v3, v1, v2, v0}, Ljava/io/OutputStream;->write([BII)V

    :cond_10
    return-void
.end method

.method public getOutputPtr()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return v0
.end method

.method public final getOutputStream()Ljava/io/OutputStream;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOut:Ljava/io/OutputStream;

    return-object v0
.end method

.method public final getWriter()Ljava/io/Writer;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final throwUnpairedSurrogate()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate(I)V

    return-void
.end method

.method public final throwUnpairedSurrogate(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unpaired surrogate character (0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final writeAsEntity(I)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0xa

    array-length v3, v0

    if-lt v2, v3, :cond_e

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :cond_e
    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x26

    aput-byte v3, v0, v1

    const/16 v4, 0x100

    const/16 v5, 0x78

    const/16 v6, 0x23

    const/16 v7, 0xa

    if-ge p1, v4, :cond_b3

    const/16 v4, 0x70

    const/16 v8, 0x61

    if-ne p1, v3, :cond_34

    add-int/lit8 p1, v1, 0x2

    aput-byte v8, v0, v2

    add-int/lit8 v2, v1, 0x3

    const/16 v3, 0x6d

    aput-byte v3, v0, p1

    add-int/lit8 v1, v1, 0x4

    aput-byte v4, v0, v2

    goto/16 :goto_e5

    :cond_34
    const/16 v3, 0x3c

    const/16 v9, 0x74

    if-ne p1, v3, :cond_46

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x6c

    aput-byte v3, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-byte v9, v0, p1

    goto/16 :goto_e5

    :cond_46
    const/16 v3, 0x3e

    if-ne p1, v3, :cond_56

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x67

    aput-byte v3, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-byte v9, v0, p1

    goto/16 :goto_e5

    :cond_56
    const/16 v3, 0x27

    const/16 v10, 0x6f

    if-ne p1, v3, :cond_70

    add-int/lit8 p1, v1, 0x2

    aput-byte v8, v0, v2

    add-int/lit8 v2, v1, 0x3

    aput-byte v4, v0, p1

    add-int/lit8 p1, v1, 0x4

    aput-byte v10, v0, v2

    add-int/lit8 v1, v1, 0x5

    const/16 v2, 0x73

    aput-byte v2, v0, p1

    goto/16 :goto_e5

    :cond_70
    const/16 v3, 0x22

    if-ne p1, v3, :cond_89

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x71

    aput-byte v3, v0, v2

    add-int/lit8 v2, v1, 0x3

    const/16 v3, 0x75

    aput-byte v3, v0, p1

    add-int/lit8 p1, v1, 0x4

    aput-byte v10, v0, v2

    add-int/lit8 v1, v1, 0x5

    aput-byte v9, v0, p1

    goto :goto_e5

    :cond_89
    add-int/lit8 v3, v1, 0x2

    aput-byte v6, v0, v2

    add-int/lit8 v2, v1, 0x3

    aput-byte v5, v0, v3

    const/16 v3, 0x10

    if-lt p1, v3, :cond_a6

    shr-int/lit8 v3, p1, 0x4

    add-int/lit8 v1, v1, 0x4

    if-ge v3, v7, :cond_9e

    add-int/lit8 v3, v3, 0x30

    goto :goto_a0

    :cond_9e
    add-int/lit8 v3, v3, 0x57

    :goto_a0
    int-to-byte v3, v3

    aput-byte v3, v0, v2

    and-int/lit8 p1, p1, 0xf

    move v2, v1

    :cond_a6
    add-int/lit8 v1, v2, 0x1

    if-ge p1, v7, :cond_ad

    add-int/lit8 p1, p1, 0x30

    goto :goto_af

    :cond_ad
    add-int/lit8 p1, p1, 0x57

    :goto_af
    int-to-byte p1, p1

    aput-byte p1, v0, v2

    goto :goto_e5

    :cond_b3
    add-int/lit8 v3, v1, 0x2

    aput-byte v6, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-byte v5, v0, v3

    const/16 v2, 0x14

    move v3, v1

    :cond_be
    shr-int v4, p1, v2

    and-int/lit8 v4, v4, 0xf

    if-gtz v4, :cond_c6

    if-eq v3, v1, :cond_d3

    :cond_c6
    add-int/lit8 v5, v3, 0x1

    if-ge v4, v7, :cond_cd

    add-int/lit8 v4, v4, 0x30

    goto :goto_cf

    :cond_cd
    add-int/lit8 v4, v4, 0x57

    :goto_cf
    int-to-byte v4, v4

    aput-byte v4, v0, v3

    move v3, v5

    :cond_d3
    add-int/lit8 v2, v2, -0x4

    if-gtz v2, :cond_be

    and-int/lit8 p1, p1, 0xf

    add-int/lit8 v1, v3, 0x1

    if-ge p1, v7, :cond_e0

    add-int/lit8 p1, p1, 0x30

    goto :goto_e2

    :cond_e0
    add-int/lit8 p1, p1, 0x57

    :goto_e2
    int-to-byte p1, p1

    aput-byte p1, v0, v3

    :goto_e5
    add-int/lit8 p1, v1, 0x1

    const/16 v2, 0x3b

    aput-byte v2, v0, v1

    iput p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return p1
.end method

.method public final writeAscii(B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v1

    if-lt v0, v1, :cond_11

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    :cond_11
    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public final writeAscii(BB)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v1

    if-lt v0, v1, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    aput-byte p1, v0, v1

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    aput-byte p2, v0, v2

    return-void
.end method

.method public final writeAscii(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    iget-object v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int v3, v1, v0

    array-length v4, v2

    const/4 v5, 0x0

    if-lt v3, v4, :cond_21

    array-length v1, v2

    if-le v0, v1, :cond_1c

    invoke-virtual {p0, p1, v5, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void

    :cond_1c
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :cond_21
    iget v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :goto_26
    if-ge v5, v0, :cond_35

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    add-int/lit8 v5, v5, 0x1

    move v1, v3

    goto :goto_26

    :cond_35
    return-void
.end method

.method public abstract writeAttrValue(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeAttrValue([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 v0, 0x22

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_21

    iget-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz v1, :cond_1e

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    goto :goto_21

    :cond_1e
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAttrValue(Ljava/lang/String;)V

    :cond_21
    :goto_21
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 p2, 0x22

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_29

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz v0, :cond_26

    const/4 v1, 0x0

    invoke-virtual {v0, p3, v1, p1}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    goto :goto_29

    :cond_26
    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAttrValue(Ljava/lang/String;)V

    :cond_29
    :goto_29
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 p2, 0x22

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    if-lez p5, :cond_24

    iget-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz p1, :cond_21

    invoke-virtual {p1, p3, p4, p5}, Ljava/io/Writer;->write([CII)V

    goto :goto_24

    :cond_21
    invoke-virtual {p0, p3, p4, p5}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAttrValue([CII)V

    :cond_24
    :goto_24
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;[CII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 v0, 0x22

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    if-lez p4, :cond_1c

    iget-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz p1, :cond_19

    invoke-virtual {p1, p2, p3, p4}, Ljava/io/Writer;->write([CII)V

    goto :goto_1c

    :cond_19
    invoke-virtual {p0, p2, p3, p4}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAttrValue([CII)V

    :cond_1c
    :goto_1c
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeCData(Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<![CDATA["

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataContent(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_c

    return p1

    :cond_c
    const-string p1, "]]>"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public writeCData([CII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<![CDATA["

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataContent([CII)I

    move-result p1

    if-ltz p1, :cond_c

    return p1

    :cond_c
    const-string p1, "]]>"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public abstract writeCDataContent(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCDataContent([CII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final writeCDataEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "]]>"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCDataStart()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<![CDATA["

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCharacters(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeTextContent(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCharacters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void

    :cond_8
    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeTextContent([CII)V

    return-void
.end method

.method public writeComment(Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!--"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCommentContent(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_c

    return p1

    :cond_c
    const-string p1, "-->"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public abstract writeCommentContent(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final writeCommentEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "-->"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCommentStart()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!--"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    return-void
.end method

.method public writeDTD(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "<!DOCTYPE "

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    const/4 p1, 0x0

    if-eqz p2, :cond_30

    if-eqz p3, :cond_1f

    const-string v0, " PUBLIC \""

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p3, p1, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    const-string p3, "\" \""

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    goto :goto_24

    :cond_1f
    const-string p3, " SYSTEM \""

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    :goto_24
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p2, p1, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    const/16 p2, 0x22

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_30
    if-eqz p4, :cond_4b

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4b

    const/16 p2, 0x20

    const/16 p3, 0x5b

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p0, p4, p1, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_4b
    const/16 p1, 0x3e

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeEndTag(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeNameUnchecked(Ljava/lang/String;)V

    const/16 p1, 0x3e

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeEndTag(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_17

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeNameUnchecked(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_17
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeNameUnchecked(Ljava/lang/String;)V

    const/16 p1, 0x3e

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeEntityReference(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3b

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public final writeName(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public final writeNameUnchecked(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public writePI(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x3c

    const/16 v1, 0x3f

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    if-eqz p2, :cond_1e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1e

    const/16 p1, 0x20

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writePIData(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_1e

    return p1

    :cond_1e
    const/16 p1, 0x3e

    invoke-virtual {p0, v1, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    const/4 p1, -0x1

    return p1
.end method

.method public abstract writePIData(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public final writePIEnd()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3f

    const/16 v1, 0x3e

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    return-void
.end method

.method public final writePIStart(Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3c

    const/16 v1, 0x3f

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;)V

    if-eqz p2, :cond_11

    const/16 p1, 0x20

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_11
    return-void
.end method

.method public abstract writeRaw(Ljava/lang/String;II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeRaw([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final writeRawAscii([CII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int v2, v0, p3

    array-length v3, v1

    if-lt v2, v3, :cond_1c

    array-length v0, v1

    if-le p3, v0, :cond_17

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw([CII)V

    return-void

    :cond_17
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :cond_1c
    iget v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/2addr v2, p3

    iput v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/4 v2, 0x0

    :goto_22
    if-ge v2, p3, :cond_30

    add-int v3, v0, v2

    add-int v4, p2, v2

    aget-char v4, p1, v4

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_30
    return-void
.end method

.method public writeStartTagEmptyEnd()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAddSpaceAfterEmptyElem:Z

    if-eqz v0, :cond_a

    const-string v0, " />"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    return-void

    :cond_a
    const/16 v0, 0x2f

    const/16 v1, 0x3e

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    return-void
.end method

.method public writeStartTagEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void
.end method

.method public writeStartTagStart(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartTagStart(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1a

    :cond_9
    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    return-void

    :cond_1a
    :goto_1a
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeStartTagStart(Ljava/lang/String;)V

    return-void
.end method

.method public abstract writeTextContent(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeTextContent([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    if-nez p3, :cond_10

    const-string p3, ""

    :cond_10
    move-object v4, p3

    sget-object p3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DEBUG: write typed attr/1 \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\', vld == "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 p3, 0x20

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    if-eqz v1, :cond_3b

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p3, 0x3a

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_3b
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p3, 0x3d

    const/16 v1, 0x22

    invoke-virtual {p0, p3, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    array-length p3, p6

    invoke-virtual {p4, p6, v0, p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result v8

    invoke-virtual {p0, p6, v0, v8}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRawAscii([CII)V

    invoke-virtual {p4}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v7, 0x0

    move-object v5, p1

    move-object v3, p2

    move-object v2, p5

    move-object v6, p6

    invoke-virtual/range {v2 .. v8}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;

    return-void

    :cond_5c
    move-object v5, p1

    move-object v3, p2

    move-object v2, p5

    move-object v6, p6

    new-instance p1, Ljava/lang/StringBuilder;

    shl-int/lit8 p2, p3, 0x1

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p1, v6, v0, v8}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_6a
    invoke-virtual {p4, v6, v0, p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result p2

    invoke-virtual {p0, v6, v0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRawAscii([CII)V

    invoke-virtual {p1, v6, v0, p2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p2

    if-eqz p2, :cond_6a

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, v4, v5, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DEBUG: write typed attr/0 \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 p2, 0x22

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length p1, p1

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr p1, v0

    invoke-virtual {p3, p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    :cond_3e
    :goto_3e
    iget-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    array-length v1, p1

    invoke-virtual {p3, p1, v0, v1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([BII)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void

    :cond_53
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    goto :goto_3e
.end method

.method public writeTypedAttribute(Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeName(Ljava/lang/String;)V

    const/16 p1, 0x3d

    const/16 v0, 0x22

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length p1, p1

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr p1, v1

    invoke-virtual {p2, p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    :cond_1e
    :goto_1e
    iget-object p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    array-length v2, p1

    invoke-virtual {p2, p1, v1, v2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([BII)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p1

    if-eqz p1, :cond_33

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    return-void

    :cond_33
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    goto :goto_1e
.end method

.method public final writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    :cond_16
    :goto_16
    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    array-length v2, v0

    invoke-virtual {p1, v0, v1, v2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([BII)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_28

    return-void

    :cond_28
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    goto :goto_16
.end method

.method public final writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    array-length v0, p3

    :cond_8
    const/4 v1, 0x0

    invoke-virtual {p1, p3, v1, v0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result v2

    invoke-virtual {p2, p3, v1, v2, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText([CIIZ)V

    invoke-virtual {p0, p3, v1, v2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRawAscii([CII)V

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void
.end method

.method public writeXmlDeclaration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mUseDoubleQuotesInXmlDecl:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x22

    goto :goto_9

    :cond_7
    const/16 v0, 0x27

    :goto_9
    const-string v1, "<?xml version="

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    if-eqz p2, :cond_32

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_32

    const-string p1, " encoding="

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    const/4 p1, 0x0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p2, p1, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_32
    if-eqz p3, :cond_42

    const-string p1, " standalone="

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    :cond_42
    const/16 p1, 0x3f

    const/16 p2, 0x3e

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(BB)V

    return-void
.end method
