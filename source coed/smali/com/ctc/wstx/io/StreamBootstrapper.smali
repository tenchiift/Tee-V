###### Class com.ctc.wstx.io.StreamBootstrapper (com.ctc.wstx.io.StreamBootstrapper)
.class public final Lcom/ctc/wstx/io/StreamBootstrapper;
.super Lcom/ctc/wstx/io/InputBootstrapper;


# static fields
.field static final MIN_BUF_SIZE:I = 0x80


# instance fields
.field mBigEndian:Z

.field private mByteBuffer:[B

.field mByteSizeFound:Z

.field mBytesPerChar:I

.field mEBCDIC:Z

.field mHadBOM:Z

.field final mIn:Ljava/io/InputStream;

.field mInputEncoding:Ljava/lang/String;

.field private mInputEnd:I

.field private mInputPtr:I

.field private final mRecycleBuffer:Z

.field mSingleByteTranslation:[I


# direct methods
.method private constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/io/InputBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mHadBOM:Z

    iput-boolean p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteSizeFound:Z

    iput-boolean p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mEBCDIC:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mSingleByteTranslation:[I

    iput-object p3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iput p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iput p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;[BII)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/io/InputBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mHadBOM:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteSizeFound:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mEBCDIC:Z

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mSingleByteTranslation:[I

    iput-object p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iput-boolean p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    iput-object p3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iput p4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput p5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    return-void
.end method

.method public static getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/io/StreamBootstrapper;

    invoke-direct {v0, p0, p1, p2}, Lcom/ctc/wstx/io/StreamBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;[BII)Lcom/ctc/wstx/io/StreamBootstrapper;
    .registers 11

    new-instance v0, Lcom/ctc/wstx/io/StreamBootstrapper;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/io/StreamBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;[BII)V

    return-object v0
.end method

.method private reportWeirdUCS4(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/CharConversionException;

    const-string v1, "Unsupported UCS-4 endianness ("

    const-string v2, ") detected"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyEncoding(Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteSizeFound:Z

    if-eqz v0, :cond_48

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    if-eq p2, v0, :cond_48

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mEBCDIC:Z

    const-string v1, "Declared encoding \'"

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' incompatible with auto-detected physical encoding (EBCDIC variant), can not decode input since actual code page not known"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportXmlProblem(Ljava/lang/String;)V

    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' uses "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes per character; but physical encoding appeared to use "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; cannot decode"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportXmlProblem(Ljava/lang/String;)V

    :cond_48
    return-void
.end method

.method private verifyEncoding(Ljava/lang/String;IZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteSizeFound:Z

    if-eqz v0, :cond_1f

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    iget-boolean p2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eq p3, p2, :cond_1f

    if-eqz p3, :cond_10

    const-string p2, "big"

    goto :goto_12

    :cond_10
    const-string p2, "little"

    :goto_12
    const-string p3, "\' has different endianness ("

    const-string v0, " endian) than what physical ordering appeared to be; cannot decode"

    const-string v1, "Declared encoding \'"

    invoke-static {v1, p1, p3, p2, v0}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportXmlProblem(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method


# virtual methods
.method public bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getInputBufferLength()I

    move-result v1

    const/16 v2, 0x80

    if-ge v1, v2, :cond_a

    const/16 v1, 0x80

    :cond_a
    iget-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    if-nez v2, :cond_14

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullBBuffer(I)[B

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    :cond_14
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->resolveStreamEncoding()V

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->hasXmlDecl()Z

    move-result v1

    const/16 v2, 0x110

    const/4 v3, 0x0

    if-eqz v1, :cond_2c

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/io/InputBootstrapper;->readXmlDecl(ZI)V

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    if-eqz v0, :cond_33

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyXmlEncoding(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    :cond_2c
    if-ne v2, p3, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    iput-boolean v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    :cond_33
    const/4 v0, 0x0

    :goto_34
    const-string v1, "UTF-8"

    const-string v5, "UTF-32LE"

    const-string v6, "UTF-32BE"

    const-string v9, "UTF-16LE"

    const-string v10, "UTF-16BE"

    if-nez v0, :cond_6f

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mEBCDIC:Z

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_53

    :cond_4e
    const-string v0, "Missing encoding declaration: underlying encoding looks like an EBCDIC variant, but no xml encoding declaration found"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportXmlProblem(Ljava/lang/String;)V

    :cond_53
    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    goto :goto_6f

    :cond_56
    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v7, 0x2

    if-ne v0, v7, :cond_63

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v0, :cond_61

    move-object v0, v10

    goto :goto_6f

    :cond_61
    move-object v0, v9

    goto :goto_6f

    :cond_63
    const/4 v7, 0x4

    if-ne v0, v7, :cond_6e

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v0, :cond_6c

    move-object v0, v6

    goto :goto_6f

    :cond_6c
    move-object v0, v5

    goto :goto_6f

    :cond_6e
    move-object v0, v1

    :cond_6f
    :goto_6f
    iput-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    if-ne v0, v1, :cond_84

    new-instance v3, Lcom/ctc/wstx/io/UTF8Reader;

    iget-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iget-boolean v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    move-object v4, p1

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/UTF8Reader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_d1

    :cond_84
    const-string v1, "ISO-8859-1"

    if-ne v0, v1, :cond_99

    new-instance v3, Lcom/ctc/wstx/io/ISOLatinReader;

    iget-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iget-boolean v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    move-object v4, p1

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/ISOLatinReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_d1

    :cond_99
    const-string v1, "US-ASCII"

    if-ne v0, v1, :cond_ae

    new-instance v3, Lcom/ctc/wstx/io/AsciiReader;

    iget-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iget-boolean v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    move-object v4, p1

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/AsciiReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_d1

    :cond_ae
    const-string v1, "UTF-32"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d9

    if-ne v0, v1, :cond_bf

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v0, :cond_bd

    move-object v5, v6

    :cond_bd
    iput-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    :cond_bf
    new-instance v3, Lcom/ctc/wstx/io/UTF32Reader;

    iget-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iget-boolean v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mRecycleBuffer:Z

    iget-boolean v10, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    move-object v4, p1

    invoke-direct/range {v3 .. v10}, Lcom/ctc/wstx/io/UTF32Reader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZZ)V

    :goto_d1
    iget-boolean v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    if-eqz v0, :cond_d8

    invoke-virtual {v3, v2}, Lcom/ctc/wstx/io/BaseReader;->setXmlCompliancy(I)V

    :cond_d8
    return-object v3

    :cond_d9
    iget-object v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v1, v2, :cond_fe

    if-nez v5, :cond_f0

    new-instance v5, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    sub-int/2addr v3, v2

    invoke-direct {v5, v1, v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    goto :goto_107

    :cond_f0
    new-instance v3, Lcom/ctc/wstx/io/MergedStream;

    iget-object v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/io/MergedStream;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BII)V

    move-object v5, v3

    goto :goto_107

    :cond_fe
    if-nez v5, :cond_107

    new-instance v5, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    invoke-direct {v5, v1, v3, v3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    :cond_107
    :goto_107
    const-string v1, "UTF-16"

    if-ne v0, v1, :cond_113

    iget-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v0, :cond_110

    move-object v9, v10

    :cond_110
    iput-object v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    move-object v0, v9

    :cond_113
    :try_start_113
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v5, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_118
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_113 .. :try_end_118} :catch_119

    return-object v1

    :catch_119
    move-exception v0

    new-instance v1, Lcom/ctc/wstx/exc/WstxIOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported encoding: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public checkKeyword(Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->checkTranslatedKeyword(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_d
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->checkMbKeyword(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_12
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->checkSbKeyword(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public checkMbKeyword(Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    :goto_5
    if-ge v1, v0, :cond_1a

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_10
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_17

    return v2

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public checkSbKeyword(Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    :goto_5
    if-ge v1, v0, :cond_2b

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v2, v3, :cond_16

    iget-object v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v2, v3, v2

    goto :goto_1a

    :cond_16
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v2

    :goto_1a
    if-nez v2, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_1f
    and-int/lit16 v2, v2, 0xff

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_28

    return v2

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_2b
    const/4 p1, 0x0

    return p1
.end method

.method public checkTranslatedKeyword(Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    :goto_5
    if-ge v1, v0, :cond_1a

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_10
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_17

    return v2

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public ensureLoaded(I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    sub-int/2addr v0, v1

    :goto_5
    const/4 v1, 0x1

    if-ge v0, p1, :cond_23

    iget-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    if-nez v2, :cond_e

    const/4 v2, -0x1

    goto :goto_18

    :cond_e
    iget-object v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    array-length v5, v3

    sub-int/2addr v5, v4

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    :goto_18
    if-ge v2, v1, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    add-int/2addr v0, v2

    goto :goto_5

    :cond_23
    return v1
.end method

.method public getInputColumn()I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_b

    div-int/2addr v0, v1

    :cond_b
    return v0
.end method

.method public getInputEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getInputTotal()I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_b

    div-int/2addr v0, v1

    :cond_b
    return v0
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 13

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/2addr v0, v1

    iget v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_f

    div-int/2addr v0, v2

    div-int/2addr v1, v2

    :cond_f
    move v11, v1

    new-instance v4, Lcom/ctc/wstx/io/WstxInputLocation;

    iget-object v6, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mPublicId:Ljava/lang/String;

    iget-object v7, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    sub-int/2addr v0, v3

    int-to-long v8, v0

    iget v10, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    const/4 v5, 0x0

    invoke-direct/range {v4 .. v11}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;JII)V

    return-object v4
.end method

.method public getNext()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v0

    return v0

    :cond_d
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v0

    return v0

    :cond_12
    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v0, v1, v0

    goto :goto_25

    :cond_21
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v0

    :goto_25
    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getNextAfterWs(Z)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipSbWs()I

    move-result v0

    goto :goto_16

    :cond_b
    if-ne v0, v1, :cond_12

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipTranslatedWs()I

    move-result v0

    goto :goto_16

    :cond_12
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipMbWs()I

    move-result v0

    :goto_16
    if-eqz p1, :cond_23

    if-nez v0, :cond_23

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->getNext()I

    move-result p1

    const-string v0, "; expected a white space"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_23
    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    if-eq p1, v2, :cond_33

    if-ne p1, v1, :cond_2e

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result p1

    return p1

    :cond_2e
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result p1

    return p1

    :cond_33
    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge p1, v0, :cond_42

    iget-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte p1, v0, p1

    goto :goto_46

    :cond_42
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result p1

    :goto_46
    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public hasXmlDecl()Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/16 v1, 0x20

    const/16 v2, 0x6c

    const/16 v3, 0x6d

    const/16 v4, 0x78

    const/16 v5, 0x3f

    const/16 v6, 0x3c

    const/4 v7, 0x6

    const/4 v8, 0x1

    if-ne v0, v8, :cond_44

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/io/StreamBootstrapper;->ensureLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_a8

    iget-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v10, v0, v9

    if-ne v10, v6, :cond_a8

    add-int/lit8 v6, v9, 0x1

    aget-byte v6, v0, v6

    if-ne v6, v5, :cond_a8

    add-int/lit8 v5, v9, 0x2

    aget-byte v5, v0, v5

    if-ne v5, v4, :cond_a8

    add-int/lit8 v4, v9, 0x3

    aget-byte v4, v0, v4

    if-ne v4, v3, :cond_a8

    add-int/lit8 v3, v9, 0x4

    aget-byte v3, v0, v3

    if-ne v3, v2, :cond_a8

    add-int/lit8 v2, v9, 0x5

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    if-gt v0, v1, :cond_a8

    add-int/2addr v9, v7

    iput v9, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return v8

    :cond_44
    const/4 v9, -0x1

    if-ne v0, v9, :cond_77

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/io/StreamBootstrapper;->ensureLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_a8

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v7

    if-ne v7, v6, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v6

    if-ne v6, v5, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v5

    if-ne v5, v4, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v4

    if-ne v4, v3, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v3

    if-ne v3, v2, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v2

    if-gt v2, v1, :cond_74

    return v8

    :cond_74
    iput v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    goto :goto_a8

    :cond_77
    mul-int/lit8 v0, v0, 0x6

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/StreamBootstrapper;->ensureLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_a8

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v7

    if-ne v7, v6, :cond_a6

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v6

    if-ne v6, v5, :cond_a6

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v5

    if-ne v5, v4, :cond_a6

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v4

    if-ne v4, v3, :cond_a6

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v3

    if-ne v3, v2, :cond_a6

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v2

    if-gt v2, v1, :cond_a6

    return v8

    :cond_a6
    iput v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    :cond_a8
    :goto_a8
    const/4 v0, 0x0

    return v0
.end method

.method public loadMore()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mIn:Ljava/io/InputStream;

    if-nez v1, :cond_15

    const/4 v0, -0x1

    goto :goto_1c

    :cond_15
    iget-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    array-length v3, v2

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    :goto_1c
    iput v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_22

    return-void

    :cond_22
    new-instance v0, Lcom/ctc/wstx/exc/WstxEOFException;

    const-string v1, " in xml declaration"

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/exc/WstxEOFException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public nextByte()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->loadMore()V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public nextMultiByte()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v0, v1, v0

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v0

    :goto_13
    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v1, v2, :cond_22

    iget-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v1, v2, v1

    goto :goto_26

    :cond_22
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v1

    :goto_26
    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3e

    iget-boolean v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v2, :cond_37

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    :goto_35
    or-int/2addr v0, v1

    goto :goto_86

    :cond_37
    and-int/lit16 v0, v0, 0xff

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    goto :goto_35

    :cond_3e
    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v2, v3, :cond_4d

    iget-object v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v2, v3, v2

    goto :goto_51

    :cond_4d
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v2

    :goto_51
    iget v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v3, v4, :cond_60

    iget-object v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v3, v4, v3

    goto :goto_64

    :cond_60
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v3

    :goto_64
    iget-boolean v4, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    if-eqz v4, :cond_77

    shl-int/lit8 v0, v0, 0x18

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int/lit16 v1, v2, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, v3, 0xff

    goto :goto_35

    :cond_77
    shl-int/lit8 v3, v3, 0x18

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v3

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    :goto_86
    if-nez v0, :cond_8b

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_8b
    return v0
.end method

.method public nextTranslated()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v0, v1, v0

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v0

    :goto_13
    iget-object v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mSingleByteTranslation:[I

    and-int/lit16 v0, v0, 0xff

    aget v0, v1, v0

    if-gez v0, :cond_1c

    neg-int v0, v0

    :cond_1c
    return v0
.end method

.method public pushback()V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    if-gez v0, :cond_a

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return-void

    :cond_a
    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return-void
.end method

.method public readQuotedValue([CI)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    array-length v0, p1

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_9

    const/4 v4, 0x1

    goto :goto_a

    :cond_9
    const/4 v4, 0x0

    :goto_a
    if-nez v4, :cond_f

    if-le v1, v3, :cond_f

    goto :goto_10

    :cond_f
    const/4 v3, 0x0

    :goto_10
    if-ge v2, v0, :cond_63

    const/16 v1, 0xd

    const/16 v5, 0xa

    if-eqz v4, :cond_3d

    iget v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v6, v7, :cond_27

    iget-object v7, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v8, v6, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v6, v7, v6

    goto :goto_2b

    :cond_27
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v6

    :goto_2b
    if-nez v6, :cond_30

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_30
    if-eq v6, v1, :cond_37

    if-ne v6, v5, :cond_35

    goto :goto_37

    :cond_35
    move v5, v6

    goto :goto_3a

    :cond_37
    :goto_37
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipSbLF(B)V

    :goto_3a
    and-int/lit16 v5, v5, 0xff

    goto :goto_59

    :cond_3d
    if-eqz v3, :cond_4e

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v6

    if-eq v6, v1, :cond_4a

    if-ne v6, v5, :cond_48

    goto :goto_4a

    :cond_48
    move v5, v6

    goto :goto_59

    :cond_4a
    :goto_4a
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipMbLF(I)V

    goto :goto_59

    :cond_4e
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v6

    if-eq v6, v1, :cond_56

    if-ne v6, v5, :cond_48

    :cond_56
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipTranslatedLF(I)V

    :goto_59
    if-ne v5, p2, :cond_5c

    return v2

    :cond_5c
    add-int/lit8 v1, v2, 0x1

    int-to-char v5, v5

    aput-char v5, p1, v2

    move v2, v1

    goto :goto_10

    :cond_63
    const/4 p1, -0x1

    return p1
.end method

.method public resolveStreamEncoding()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/io/StreamBootstrapper;->ensureLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_b4

    iget-object v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    aget-byte v4, v3, v0

    shl-int/lit8 v4, v4, 0x18

    aget-byte v5, v3, v1

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    const/4 v5, 0x2

    aget-byte v6, v3, v5

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v4, v6

    const/4 v6, 0x3

    aget-byte v3, v3, v6

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    const/high16 v4, -0x1010000

    const-string v7, "3412"

    if-eq v3, v4, :cond_a3

    const/high16 v4, -0x20000

    if-eq v3, v4, :cond_9c

    const v4, 0xfeff

    if-eq v3, v4, :cond_95

    const-string v8, "2143"

    const v9, 0xfffe

    if-eq v3, v9, :cond_91

    ushr-int/lit8 v10, v3, 0x10

    if-ne v10, v4, :cond_49

    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :cond_49
    if-ne v10, v9, :cond_52

    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :cond_52
    ushr-int/lit8 v4, v3, 0x8

    const v9, 0xefbbbf

    if-ne v4, v9, :cond_60

    iput v6, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :cond_60
    sparse-switch v3, :sswitch_data_c2

    goto :goto_a6

    :sswitch_64
    const/4 v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mEBCDIC:Z

    invoke-static {}, Lcom/ctc/wstx/io/EBCDICCodec;->getCp037Mapping()[I

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mSingleByteTranslation:[I

    goto :goto_a6

    :sswitch_70
    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :sswitch_75
    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :sswitch_7a
    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :sswitch_7f
    iput v5, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :sswitch_84
    invoke-direct {p0, v7}, Lcom/ctc/wstx/io/StreamBootstrapper;->reportWeirdUCS4(Ljava/lang/String;)V

    goto :goto_a6

    :sswitch_88
    invoke-direct {p0, v8}, Lcom/ctc/wstx/io/StreamBootstrapper;->reportWeirdUCS4(Ljava/lang/String;)V

    goto :goto_a6

    :sswitch_8c
    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    goto :goto_a6

    :cond_91
    invoke-direct {p0, v8}, Lcom/ctc/wstx/io/StreamBootstrapper;->reportWeirdUCS4(Ljava/lang/String;)V

    goto :goto_a6

    :cond_95
    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    goto :goto_a6

    :cond_9c
    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    goto :goto_a6

    :cond_a3
    invoke-direct {p0, v7}, Lcom/ctc/wstx/io/StreamBootstrapper;->reportWeirdUCS4(Ljava/lang/String;)V

    :goto_a6
    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    if-lez v2, :cond_ac

    const/4 v3, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v3, 0x0

    :goto_ad
    iput-boolean v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mHadBOM:Z

    neg-int v3, v2

    iput v3, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iput v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    :cond_b4
    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    if-eqz v2, :cond_b9

    const/4 v0, 0x1

    :cond_b9
    iput-boolean v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteSizeFound:Z

    if-nez v0, :cond_c1

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    iput-boolean v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBigEndian:Z

    :cond_c1
    return-void

    :sswitch_data_c2
    .sparse-switch
        0x3c -> :sswitch_8c
        0x3c00 -> :sswitch_88
        0x3c0000 -> :sswitch_84
        0x3c003f -> :sswitch_7f
        0x3c000000 -> :sswitch_7a
        0x3c003f00 -> :sswitch_75
        0x3c3f786d -> :sswitch_70
        0x4c6fa794 -> :sswitch_64
    .end sparse-switch
.end method

.method public skipMbLF(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/16 v0, 0xd

    if-ne p1, v0, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result p1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_13

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    :cond_13
    iget p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    return-void
.end method

.method public skipMbWs()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextMultiByte()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_11

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mBytesPerChar:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return v0

    :cond_11
    const/16 v2, 0xd

    if-eq v1, v2, :cond_20

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1a

    goto :goto_20

    :cond_1a
    if-nez v1, :cond_23

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    goto :goto_23

    :cond_20
    :goto_20
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipMbLF(I)V

    :cond_23
    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public skipSbLF(B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/16 v0, 0xd

    if-ne p1, v0, :cond_21

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte p1, v0, p1

    goto :goto_17

    :cond_13
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result p1

    :goto_17
    const/16 v0, 0xa

    if-eq p1, v0, :cond_21

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    :cond_21
    iget p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    return-void
.end method

.method public skipSbWs()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputEnd:I

    if-ge v1, v2, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mByteBuffer:[B

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    aget-byte v1, v2, v1

    goto :goto_14

    :cond_10
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextByte()B

    move-result v1

    :goto_14
    and-int/lit16 v2, v1, 0xff

    const/16 v3, 0x20

    if-le v2, v3, :cond_21

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return v0

    :cond_21
    const/16 v2, 0xd

    if-eq v1, v2, :cond_30

    const/16 v2, 0xa

    if-ne v1, v2, :cond_2a

    goto :goto_30

    :cond_2a
    if-nez v1, :cond_33

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    goto :goto_33

    :cond_30
    :goto_30
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipSbLF(B)V

    :cond_33
    :goto_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public skipTranslatedLF(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/16 v0, 0xd

    if-ne p1, v0, :cond_12

    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result p1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_12

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    :cond_12
    iget p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget p1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    return-void
.end method

.method public skipTranslatedWs()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lcom/ctc/wstx/io/StreamBootstrapper;->nextTranslated()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_14

    const/16 v2, 0x85

    if-eq v1, v2, :cond_14

    iget v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/io/StreamBootstrapper;->mInputPtr:I

    return v0

    :cond_14
    const/16 v2, 0xd

    if-eq v1, v2, :cond_23

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1d

    goto :goto_23

    :cond_1d
    if-nez v1, :cond_26

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    goto :goto_26

    :cond_23
    :goto_23
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->skipTranslatedLF(I)V

    :cond_26
    :goto_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public verifyXmlEncoding(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/io/CharsetNames;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    const/4 v1, 0x1

    if-ne p1, v0, :cond_d

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    return-object p1

    :cond_d
    const-string v0, "ISO-8859-1"

    if-ne p1, v0, :cond_15

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    return-object p1

    :cond_15
    const-string v0, "US-ASCII"

    if-ne p1, v0, :cond_1d

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    return-object p1

    :cond_1d
    const-string v0, "UTF-16"

    const/4 v2, 0x2

    if-ne p1, v0, :cond_26

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    return-object p1

    :cond_26
    const-string v0, "UTF-16LE"

    const/4 v3, 0x0

    if-ne p1, v0, :cond_2f

    invoke-direct {p0, p1, v2, v3}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;IZ)V

    return-object p1

    :cond_2f
    const-string v0, "UTF-16BE"

    if-ne p1, v0, :cond_37

    invoke-direct {p0, p1, v2, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;IZ)V

    return-object p1

    :cond_37
    const-string v0, "UTF-32"

    const/4 v2, 0x4

    if-ne p1, v0, :cond_40

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;I)V

    return-object p1

    :cond_40
    const-string v0, "UTF-32LE"

    if-ne p1, v0, :cond_48

    invoke-direct {p0, p1, v2, v3}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;IZ)V

    return-object p1

    :cond_48
    const-string v0, "UTF-32BE"

    if-ne p1, v0, :cond_4f

    invoke-direct {p0, p1, v2, v1}, Lcom/ctc/wstx/io/StreamBootstrapper;->verifyEncoding(Ljava/lang/String;IZ)V

    :cond_4f
    return-object p1
.end method
