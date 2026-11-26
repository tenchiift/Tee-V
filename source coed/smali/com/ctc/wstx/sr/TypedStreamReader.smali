###### Class com.ctc.wstx.sr.TypedStreamReader (com.ctc.wstx.sr.TypedStreamReader)
.class public Lcom/ctc/wstx/sr/TypedStreamReader;
.super Lcom/ctc/wstx/sr/BasicStreamReader;


# static fields
.field protected static final MASK_TYPED_ACCESS_ARRAY:I = 0x1056

.field protected static final MASK_TYPED_ACCESS_BINARY:I = 0x1052

.field static final MIN_BINARY_CHUNK:I = 0x7d0


# instance fields
.field protected _base64Decoder:Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

.field protected _decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct/range {p0 .. p6}, Lcom/ctc/wstx/sr/BasicStreamReader;-><init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    return-void
.end method

.method private _handleEmptyValue(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->handleEmptyValue()V
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1
.end method

.method private final _initBinaryChunks(Lorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;IZ)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/16 v3, 0x7d0

    if-ne p3, v0, :cond_18

    iget p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge p3, v0, :cond_2b

    const/4 p3, 0x0

    invoke-virtual {p0, v3, p3}, Lcom/ctc/wstx/sr/BasicStreamReader;->readTextSecondary(IZ)Z

    move-result p3

    if-eqz p3, :cond_15

    const/4 v1, 0x3

    :cond_15
    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_2b

    :cond_18
    const/16 v0, 0xc

    if-ne p3, v0, :cond_31

    iget p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge p3, v0, :cond_2b

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataSecondary(I)Z

    move-result p3

    if-eqz p3, :cond_29

    const/4 v1, 0x3

    :cond_29
    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    :cond_2b
    :goto_2b
    iget-object p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p3, p1, p2, p4}, Lcom/ctc/wstx/util/TextBuffer;->initBinaryChunks(Lorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;Z)V

    return-void

    :cond_31
    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public static createStreamReader(Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Z)Lcom/ctc/wstx/sr/TypedStreamReader;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/sr/TypedStreamReader;

    invoke-static {p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->createElementStack(Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/sr/InputElementStack;

    move-result-object v5

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v1, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/sr/TypedStreamReader;-><init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V

    return-object v0
.end method


# virtual methods
.method public _base64Decoder()Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    return-object v0
.end method

.method public _constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v2

    invoke-direct {v0, p2, v1, v2, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    return-object v0
.end method

.method public _decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    return-object v0
.end method

.method public _verifyQName(Ljavax/xml/namespace/QName;)Ljavax/xml/namespace/QName;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/codehaus/stax2/typed/TypedXMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    iget-boolean v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNameChar(Ljava/lang/String;ZZ)I

    move-result v1

    if-ltz v1, :cond_42

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_21

    const-string v2, ":"

    invoke-static {p1, v2, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_22

    :cond_21
    move-object p1, v0

    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid local name \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\" (character at #"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " is invalid)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1

    :cond_42
    return-object p1
.end method

.method public getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    :try_start_5
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sr/AttributeCollector;->decodeValue(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1

    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1, p2, p0}, Lcom/ctc/wstx/sr/AttributeCollector;->decodeValues(ILorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;)I

    move-result p1

    return p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeAsBinary(I)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAsBinary(ILorg/codehaus/stax2/typed/Base64Variant;)[B

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsBinary(ILorg/codehaus/stax2/typed/Base64Variant;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1, p0}, Lcom/ctc/wstx/sr/AttributeCollector;->decodeBinary(ILorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;Lcom/ctc/wstx/sr/InputProblemReporter;)[B

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsBoolean(I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getBooleanDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->getValue()Z

    move-result p1

    return p1
.end method

.method public getAttributeAsDecimal(I)Ljava/math/BigDecimal;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDecimalDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->getValue()Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsDouble(I)D
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getAttributeAsDoubleArray(I)[D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->getValues()[D

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsFloat(I)F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result p1

    return p1
.end method

.method public getAttributeAsFloatArray(I)[F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->getValues()[F

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsInt(I)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result p1

    return p1
.end method

.method public getAttributeAsIntArray(I)[I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->getValues()[I

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsInteger(I)Ljava/math/BigInteger;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntegerDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->getValue()Ljava/math/BigInteger;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsLong(I)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getAttributeAsLongArray(I)[J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->getValues()[J

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsQName(I)Ljavax/xml/namespace/QName;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getQNameDecoder(Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->getValue()Ljavax/xml/namespace/QName;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_verifyQName(Ljavax/xml/namespace/QName;)Ljavax/xml/namespace/QName;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sr/InputElementStack;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_a
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_18

    iput-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_handleEmptyValue(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    return-void

    :cond_18
    :goto_18
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    if-ne v0, v3, :cond_22

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_handleEmptyValue(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    return-void

    :cond_22
    const/4 v4, 0x5

    if-eq v0, v4, :cond_18

    const/4 v5, 0x3

    if-ne v0, v5, :cond_29

    goto :goto_18

    :cond_29
    shl-int v6, v1, v0

    and-int/lit16 v6, v6, 0x1250

    const-string v7, "."

    const-string v8, "Expected a text token, got "

    if-nez v6, :cond_49

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_49
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v0, v5, :cond_52

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    :cond_52
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v6, v0, 0x1

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v6, v9, :cond_84

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    aget-char v9, v6, v0

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_84

    add-int/lit8 v9, v0, 0x1

    aget-char v6, v6, v9

    const/16 v9, 0x2f

    if-ne v6, v9, :cond_84

    add-int/2addr v0, v3

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    :try_start_6f
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->decode(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V
    :try_end_74
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6f .. :try_end_74} :catch_78

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readEndElem()V

    return-void

    :catch_78
    move-exception p1

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1

    :cond_84
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    shr-int/2addr v0, v1

    add-int/2addr v0, v1

    iget-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v6, v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsStringBuilder(I)Ljava/lang/StringBuilder;

    move-result-object v0

    :cond_92
    :goto_92
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v6

    if-eq v6, v3, :cond_c6

    shl-int v9, v1, v6

    and-int/lit16 v9, v9, 0x1250

    if-eqz v9, :cond_ab

    iget v9, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v9, v5, :cond_a5

    invoke-virtual {p0, v6, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    :cond_a5
    iget-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v6, v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsToStringBuilder(Ljava/lang/StringBuilder;)V

    goto :goto_92

    :cond_ab
    if-eq v6, v4, :cond_92

    if-eq v6, v5, :cond_92

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    goto :goto_92

    :cond_c6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/codehaus/stax2/ri/Stax2Util;->trimSpaces(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_handleEmptyValue(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    return-void

    :cond_d4
    :try_start_d4
    invoke-virtual {p1, v1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->decode(Ljava/lang/String;)V
    :try_end_d7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d4 .. :try_end_d7} :catch_d8

    return-void

    :catch_d8
    move-exception p1

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public final getElementAsBinary()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAsBinary(Lorg/codehaus/stax2/typed/Base64Variant;)[B

    move-result-object v0

    return-object v0
.end method

.method public getElementAsBinary(Lorg/codehaus/stax2/typed/Base64Variant;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->getByteAggregator()Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->startAggregation()[B

    move-result-object v1

    :goto_c
    array-length v2, v1

    const/4 v3, 0x0

    :cond_e
    invoke-virtual {p0, v1, v3, v2, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I

    move-result v4

    const/4 v5, 0x1

    if-ge v4, v5, :cond_1a

    invoke-virtual {v0, v1, v3}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->aggregateAll([BI)[B

    move-result-object p1

    return-object p1

    :cond_1a
    add-int/2addr v3, v4

    sub-int/2addr v2, v4

    if-gtz v2, :cond_e

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->addFullBlock([B)[B

    move-result-object v1

    goto :goto_c
.end method

.method public getElementAsBoolean()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getBooleanDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->getValue()Z

    move-result v0

    return v0
.end method

.method public getElementAsDecimal()Ljava/math/BigDecimal;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDecimalDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->getValue()Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public getElementAsDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getElementAsFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result v0

    return v0
.end method

.method public getElementAsInt()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result v0

    return v0
.end method

.method public getElementAsInteger()Ljava/math/BigInteger;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntegerDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->getValue()Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method public getElementAsLong()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getElementAsQName()Ljavax/xml/namespace/QName;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getQNameDecoder(Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->getValue()Ljavax/xml/namespace/QName;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_verifyQName(Ljavax/xml/namespace/QName;)Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method public final readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int v2, v1, v0

    and-int/lit16 v2, v2, 0x1056

    if-nez v2, :cond_c

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextualOrElem(I)V

    :cond_c
    const/16 v2, 0xc

    const/4 v3, 0x4

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, -0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-ne v0, v1, :cond_35

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    if-eqz v0, :cond_1f

    iput-boolean v8, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iput v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v6

    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    if-ne v0, v7, :cond_26

    return v6

    :cond_26
    if-eq v0, v4, :cond_1f

    if-ne v0, v5, :cond_2b

    goto :goto_1f

    :cond_2b
    if-eq v0, v3, :cond_35

    if-ne v0, v2, :cond_30

    goto :goto_35

    :cond_30
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;

    move-result-object p1

    throw p1

    :cond_35
    :goto_35
    const/4 v1, 0x0

    :goto_36
    if-eq v0, v7, :cond_69

    if-eq v0, v3, :cond_4f

    if-eq v0, v2, :cond_4f

    const/4 v9, 0x6

    if-ne v0, v9, :cond_40

    goto :goto_4f

    :cond_40
    if-eq v0, v4, :cond_4a

    if-ne v0, v5, :cond_45

    goto :goto_4a

    :cond_45
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;

    move-result-object p1

    throw p1

    :cond_4a
    :goto_4a
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    goto :goto_36

    :cond_4f
    :goto_4f
    iget v9, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v9, v5, :cond_56

    invoke-virtual {p0, v0, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    :cond_56
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1, p0}, Lcom/ctc/wstx/util/TextBuffer;->decodeElements(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;)I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p1}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;->hasRoom()Z

    move-result v0

    if-nez v0, :cond_64

    goto :goto_69

    :cond_64
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    goto :goto_36

    :cond_69
    :goto_69
    if-lez v1, :cond_6c

    return v1

    :cond_6c
    return v6
.end method

.method public final readElementAsBinary([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I

    move-result p1

    return p1
.end method

.method public readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    const-string v5, ""

    if-eqz v0, :cond_d2

    if-ltz v2, :cond_bd

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v3, v6, :cond_a4

    add-int v8, v2, v3

    array-length v9, v0

    if-le v8, v9, :cond_1b

    goto/16 :goto_a4

    :cond_1b
    invoke-virtual {v1}, Lcom/ctc/wstx/sr/TypedStreamReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;

    move-result-object v8

    iget v9, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    shl-int v10, v6, v9

    and-int/lit16 v10, v10, 0x1052

    const/4 v11, 0x3

    const/4 v12, 0x5

    const/4 v13, -0x1

    const/4 v14, 0x2

    if-nez v10, :cond_38

    if-ne v9, v14, :cond_34

    invoke-virtual {v8}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->hasData()Z

    move-result v9

    if-nez v9, :cond_5b

    return v13

    :cond_34
    invoke-virtual {v1, v9}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextualOrElem(I)V

    goto :goto_5b

    :cond_38
    if-ne v9, v6, :cond_5b

    iget-boolean v9, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    if-eqz v9, :cond_43

    iput-boolean v7, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iput v14, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v13

    :cond_43
    :goto_43
    invoke-virtual {v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v9

    if-ne v9, v14, :cond_4a

    return v13

    :cond_4a
    if-eq v9, v12, :cond_43

    if-ne v9, v11, :cond_4f

    goto :goto_43

    :cond_4f
    iget v10, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v15, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v10, v15, :cond_58

    invoke-virtual {v1, v7}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_58
    invoke-direct {v1, v4, v8, v9, v6}, Lcom/ctc/wstx/sr/TypedStreamReader;->_initBinaryChunks(Lorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;IZ)V

    :cond_5b
    :goto_5b
    const/4 v9, 0x0

    :goto_5c
    :try_start_5c
    invoke-virtual {v8, v0, v2, v3}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->decode([BII)I

    move-result v10
    :try_end_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5c .. :try_end_60} :catch_9a

    add-int/2addr v2, v10

    add-int/2addr v9, v10

    sub-int/2addr v3, v10

    if-lt v3, v6, :cond_96

    iget v10, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    if-ne v10, v14, :cond_6a

    goto :goto_96

    :cond_6a
    :goto_6a
    invoke-virtual {v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v10

    if-eq v10, v12, :cond_6a

    if-eq v10, v11, :cond_6a

    const/4 v15, 0x6

    if-ne v10, v15, :cond_76

    goto :goto_6a

    :cond_76
    if-ne v10, v14, :cond_88

    invoke-virtual {v8}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->endOfContent()I

    move-result v10

    if-ltz v10, :cond_81

    if-lez v10, :cond_96

    goto :goto_94

    :cond_81
    const-string v0, "Incomplete base64 triplet at the end of decoded content"

    invoke-virtual {v1, v0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object v0

    throw v0

    :cond_88
    iget v15, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v6, v1, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v15, v6, :cond_91

    invoke-virtual {v1, v7}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_91
    invoke-direct {v1, v4, v8, v10, v7}, Lcom/ctc/wstx/sr/TypedStreamReader;->_initBinaryChunks(Lorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;IZ)V

    :goto_94
    const/4 v6, 0x1

    goto :goto_5c

    :cond_96
    :goto_96
    if-lez v9, :cond_99

    return v9

    :cond_99
    return v13

    :catch_9a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object v0

    throw v0

    :cond_a4
    :goto_a4
    if-nez v3, :cond_a7

    return v7

    :cond_a7
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Illegal maxLength ("

    const-string v5, "), has to be positive number, and offset+maxLength can not exceed"

    invoke-static {v3, v4, v5}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v0, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_bd
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Illegal offset ("

    const-string v5, "), must be [0, "

    invoke-static {v2, v4, v5}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v0

    const-string v4, "["

    invoke-static {v2, v0, v4}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_d2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "resultBuffer is null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readElementAsDoubleArray([DII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleArrayDecoder([DII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsFloatArray([FII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatArrayDecoder([FII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsIntArray([III)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntArrayDecoder([III)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsLongArray([JII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/TypedStreamReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongArrayDecoder([JII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/TypedStreamReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method
