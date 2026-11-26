###### Class com.ctc.wstx.io.ReaderBootstrapper (com.ctc.wstx.io.ReaderBootstrapper)
.class public final Lcom/ctc/wstx/io/ReaderBootstrapper;
.super Lcom/ctc/wstx/io/InputBootstrapper;


# static fields
.field static final CHAR_BOM_MARKER:C = '\ufeff'


# instance fields
.field private mCharBuffer:[C

.field final mIn:Ljava/io/Reader;

.field final mInputEncoding:Ljava/lang/String;

.field private mInputEnd:I

.field private mInputPtr:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/io/InputBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V

    iput-object p3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mIn:Ljava/io/Reader;

    if-nez p4, :cond_11

    instance-of p1, p3, Ljava/io/InputStreamReader;

    if-eqz p1, :cond_11

    check-cast p3, Ljava/io/InputStreamReader;

    invoke-virtual {p3}, Ljava/io/InputStreamReader;->getEncoding()Ljava/lang/String;

    move-result-object p4

    :cond_11
    iput-object p4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEncoding:Ljava/lang/String;

    return-void
.end method

.method public static getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/io/ReaderBootstrapper;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ctc/wstx/io/ReaderBootstrapper;-><init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x80

    if-nez p1, :cond_7

    new-array v0, v0, [C

    goto :goto_b

    :cond_7
    invoke-virtual {p1, v0}, Lcom/ctc/wstx/api/ReaderConfig;->allocSmallCBuffer(I)[C

    move-result-object v0

    :goto_b
    iput-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->initialLoad(I)Z

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-lt v1, v0, :cond_74

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v2, v0, v1

    const v3, 0xfeff

    if-ne v2, v3, :cond_26

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v2, v0, v1

    :cond_26
    const/16 v1, 0x3c

    if-ne v2, v1, :cond_67

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    aget-char v2, v0, v2

    const/16 v3, 0x3f

    if-ne v2, v3, :cond_74

    add-int/lit8 v2, v1, 0x2

    aget-char v2, v0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_74

    add-int/lit8 v2, v1, 0x3

    aget-char v2, v0, v2

    const/16 v3, 0x6d

    if-ne v2, v3, :cond_74

    add-int/lit8 v2, v1, 0x4

    aget-char v2, v0, v2

    const/16 v3, 0x6c

    if-ne v2, v3, :cond_74

    add-int/lit8 v2, v1, 0x5

    aget-char v0, v0, v2

    const/16 v2, 0x20

    if-gt v0, v2, :cond_74

    add-int/lit8 v1, v1, 0x6

    iput v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/io/InputBootstrapper;->readXmlDecl(ZI)V

    iget-object p2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    if-eqz p2, :cond_74

    iget-object p2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEncoding:Ljava/lang/String;

    if-eqz p2, :cond_74

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/ReaderBootstrapper;->verifyXmlEncoding(Lcom/ctc/wstx/api/ReaderConfig;)V

    goto :goto_74

    :cond_67
    const/16 p2, 0xef

    if-eq v2, p2, :cond_6c

    goto :goto_74

    :cond_6c
    new-instance p1, Lcom/ctc/wstx/exc/WstxIOException;

    const-string p2, "Unexpected first character (char code 0xEF), not valid in xml document: could be mangled UTF-8 BOM marker. Make sure that the Reader uses correct encoding or pass an InputStream instead"

    invoke-direct {p1, p2}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_74
    :goto_74
    iget p2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget p3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge p2, p3, :cond_89

    new-instance v0, Lcom/ctc/wstx/io/MergedReader;

    iget-object v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mIn:Ljava/io/Reader;

    iget-object v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/io/MergedReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/Reader;[CII)V

    return-object v0

    :cond_89
    iget-object p1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mIn:Ljava/io/Reader;

    return-object p1
.end method

.method public checkKeyword(Ljava/lang/String;)I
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
    if-ge v1, v0, :cond_29

    iget v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge v2, v3, :cond_16

    iget-object v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_1a

    :cond_16
    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->nextChar()C

    move-result v2

    :goto_1a
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_21

    return v2

    :cond_21
    if-nez v2, :cond_26

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_29
    const/4 p1, 0x0

    return p1
.end method

.method public getInputColumn()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getInputEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getInputTotal()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/io/WstxInputLocation;

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mPublicId:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    iget v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/2addr v1, v4

    add-int/lit8 v1, v1, -0x1

    int-to-long v5, v1

    move v1, v4

    move-wide v4, v5

    iget v6, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget v7, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int v7, v1, v7

    const/4 v1, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;JII)V

    return-object v0
.end method

.method public getNext()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v0, v1, v0

    return v0

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->nextChar()C

    move-result v0

    return v0
.end method

.method public getNextAfterWs(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge v1, v2, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_14

    :cond_10
    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->nextChar()C

    move-result v1

    :goto_14
    const/16 v2, 0x20

    if-le v1, v2, :cond_22

    if-eqz p1, :cond_21

    if-nez v0, :cond_21

    const-string p1, "; expected a white space"

    invoke-virtual {p0, v1, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_21
    return v1

    :cond_22
    const/16 v2, 0xd

    if-eq v1, v2, :cond_31

    const/16 v2, 0xa

    if-ne v1, v2, :cond_2b

    goto :goto_31

    :cond_2b
    if-nez v1, :cond_34

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    goto :goto_34

    :cond_31
    :goto_31
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/ReaderBootstrapper;->skipCRLF(C)V

    :cond_34
    :goto_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public initialLoad(I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    :goto_5
    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    const/4 v2, 0x1

    if-ge v1, p1, :cond_1d

    iget-object v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mIn:Ljava/io/Reader;

    iget-object v4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    array-length v5, v4

    sub-int/2addr v5, v1

    invoke-virtual {v3, v4, v1, v5}, Ljava/io/Reader;->read([CII)I

    move-result v1

    if-ge v1, v2, :cond_17

    return v0

    :cond_17
    iget v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    goto :goto_5

    :cond_1d
    return v2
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

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mIn:Ljava/io/Reader;

    iget-object v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    array-length v3, v2

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1e

    return-void

    :cond_1e
    new-instance v0, Lcom/ctc/wstx/exc/WstxEOFException;

    const-string v1, " in xml declaration"

    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/exc/WstxEOFException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public nextChar()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->loadMore()V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v0, v0, v1

    return v0
.end method

.method public pushback()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    return-void
.end method

.method public readQuotedValue([CI)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    array-length v0, p1

    const/4 v1, 0x0

    :cond_2
    :goto_2
    iget v2, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge v2, v3, :cond_11

    iget-object v3, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_15

    :cond_11
    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->nextChar()C

    move-result v2

    :goto_15
    const/16 v3, 0xd

    if-eq v2, v3, :cond_24

    const/16 v3, 0xa

    if-ne v2, v3, :cond_1e

    goto :goto_24

    :cond_1e
    if-nez v2, :cond_27

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportNull()V

    goto :goto_27

    :cond_24
    :goto_24
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/io/ReaderBootstrapper;->skipCRLF(C)V

    :cond_27
    :goto_27
    if-ne v2, p2, :cond_2e

    if-ge v1, v0, :cond_2c

    return v1

    :cond_2c
    const/4 p1, -0x1

    return p1

    :cond_2e
    if-ge v1, v0, :cond_2

    add-int/lit8 v3, v1, 0x1

    aput-char v2, p1, v1

    move v1, v3

    goto :goto_2
.end method

.method public skipCRLF(C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/16 v0, 0xd

    if-ne p1, v0, :cond_21

    iget p1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEnd:I

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mCharBuffer:[C

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    aget-char p1, v0, p1

    goto :goto_17

    :cond_13
    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->nextChar()C

    move-result p1

    :goto_17
    const/16 v0, 0xa

    if-eq p1, v0, :cond_21

    iget p1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    :cond_21
    iget p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget p1, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputPtr:I

    iput p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    return-void
.end method

.method public verifyXmlEncoding(Lcom/ctc/wstx/api/ReaderConfig;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderBootstrapper;->mInputEncoding:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_30

    :cond_b
    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object p1

    if-eqz p1, :cond_30

    invoke-virtual {p0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    sget-object v2, Lcom/ctc/wstx/cfg/ErrorConsts;->W_MIXED_ENCODINGS:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object v0, v4, v3

    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_XML_DECL:Ljava/lang/String;

    new-instance v4, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-direct {v4, v1, v0, v3, v2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {p1, v0, v2, v4, v1}, Ljavax/xml/stream/XMLReporter;->report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/stream/Location;)V

    :cond_30
    :goto_30
    return-void
.end method
