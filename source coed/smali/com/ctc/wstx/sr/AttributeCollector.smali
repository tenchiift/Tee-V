###### Class com.ctc.wstx.sr.AttributeCollector (com.ctc.wstx.sr.AttributeCollector)
.class public final Lcom/ctc/wstx/sr/AttributeCollector;
.super Ljava/lang/Object;


# static fields
.field protected static final EXP_ATTR_COUNT:I = 0xc

.field protected static final EXP_NS_COUNT:I = 0x6

.field protected static final INT_SPACE:I = 0x20

.field protected static final LONG_ATTR_LIST_LEN:I = 0x4

.field protected static final XMLID_IX_DISABLED:I = -0x2

.field protected static final XMLID_IX_NONE:I = -0x1

.field protected static final sInternCache:Lcom/ctc/wstx/util/InternCache;


# instance fields
.field protected mAttrCount:I

.field protected mAttrHashSize:I

.field protected mAttrMap:[I

.field protected mAttrSpillEnd:I

.field protected mAttributes:[Lcom/ctc/wstx/sr/Attribute;

.field protected mDefaultNsDeclared:Z

.field protected mMaxAttributesPerElement:I

.field private final mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

.field protected mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

.field protected mNonDefCount:I

.field protected mNsCount:I

.field protected mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

.field protected mXmlIdAttrIndex:I

.field protected final mXmlIdLocalName:Ljava/lang/String;

.field protected final mXmlIdPrefix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/util/InternCache;->getInstance()Lcom/ctc/wstx/util/InternCache;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sr/AttributeCollector;->sInternCache:Lcom/ctc/wstx/util/InternCache;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mDefaultNsDeclared:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    new-instance v1, Lcom/ctc/wstx/util/TextBuilder;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Lcom/ctc/wstx/util/TextBuilder;-><init>(I)V

    iput-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willDoXmlIdTyping()Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, -0x1

    goto :goto_1c

    :cond_1b
    const/4 v1, -0x2

    :goto_1c
    iput v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    if-eqz p2, :cond_29

    const-string p2, "xml"

    iput-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdPrefix:Ljava/lang/String;

    const-string p2, "id"

    iput-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdLocalName:Ljava/lang/String;

    goto :goto_2f

    :cond_29
    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdPrefix:Ljava/lang/String;

    const-string p2, "xml:id"

    iput-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdLocalName:Ljava/lang/String;

    :goto_2f
    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxAttributesPerElement()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    return-void
.end method

.method private static final checkExpand(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)Z
    .registers 2

    instance-of v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;

    if-eqz v0, :cond_b

    check-cast p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->expand()V

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static final decodeValues(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;[CII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    move v0, p3

    const/4 v1, 0x0

    :goto_3
    if-ge p3, p4, :cond_4d

    :cond_5
    :try_start_5
    aget-char v2, p2, p3
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_7} :catch_38

    const/16 v3, 0x20

    if-gt v2, v3, :cond_10

    add-int/lit8 p3, p3, 0x1

    if-lt p3, p4, :cond_5

    goto :goto_4d

    :cond_10
    add-int/lit8 v0, p3, 0x1

    :goto_12
    if-ge v0, p4, :cond_20

    :try_start_14
    aget-char v2, p2, v0
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14 .. :try_end_16} :catch_1b

    if-le v2, v3, :cond_20

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :catch_1b
    move-exception p0

    move v4, v0

    move v0, p3

    move p3, v4

    goto :goto_39

    :cond_20
    add-int/lit8 v2, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    :try_start_24
    invoke-virtual {p0, p2, p3, v0}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;->decodeValue([CII)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-static {p0}, Lcom/ctc/wstx/sr/AttributeCollector;->checkExpand(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)Z

    move-result v0
    :try_end_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_2e} :catch_31

    if-nez v0, :cond_35

    return v1

    :catch_31
    move-exception p0

    move v0, p3

    move p3, v2

    goto :goto_39

    :cond_35
    move v0, p3

    move p3, v2

    goto :goto_3

    :catch_38
    move-exception p0

    :goto_39
    invoke-interface {p1}, Lcom/ctc/wstx/sr/InputProblemReporter;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p1

    new-instance p4, Ljava/lang/String;

    sub-int/2addr p3, v0

    invoke-direct {p4, p2, v0, p3}, Ljava/lang/String;-><init>([CII)V

    new-instance p2, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p4, p3, p1, p0}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    throw p2

    :cond_4d
    :goto_4d
    return v1
.end method

.method private initHashArea()V
    .registers 5

    const/4 v0, 0x4

    iput v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    iput v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    const/4 v2, 0x1

    if-eqz v1, :cond_d

    array-length v1, v1

    if-ge v1, v0, :cond_13

    :cond_d
    const/4 v0, 0x4

    add-int/2addr v0, v2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    const/4 v1, 0x3

    const/4 v3, 0x0

    aput v3, v0, v1

    const/4 v1, 0x2

    aput v3, v0, v1

    aput v3, v0, v2

    aput v3, v0, v3

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/AttributeCollector;->allocBuffers()V

    return-void
.end method

.method private spillAttr(Ljava/lang/String;Ljava/lang/String;[IIIII)[I
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p4, v0, p4

    iget-object v0, p4, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    const/4 v1, 0x0

    if-ne v0, p2, :cond_16

    iget-object p4, p4, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    if-eq p4, p1, :cond_15

    if-eqz p4, :cond_16

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_16

    :cond_15
    return-object v1

    :cond_16
    add-int/lit8 p4, p5, 0x1

    array-length v0, p3

    if-lt p4, v0, :cond_21

    const/16 p4, 0x8

    invoke-static {p3, p4}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy([II)[I

    move-result-object p3

    :cond_21
    :goto_21
    if-ge p7, p5, :cond_43

    aget p4, p3, p7

    if-ne p4, p6, :cond_40

    add-int/lit8 p4, p7, 0x1

    aget p4, p3, p4

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p4, v0, p4

    iget-object v0, p4, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    if-ne v0, p2, :cond_40

    iget-object p4, p4, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    if-eq p4, p1, :cond_3f

    if-eqz p4, :cond_40

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_40

    :cond_3f
    return-object v1

    :cond_40
    add-int/lit8 p7, p7, 0x2

    goto :goto_21

    :cond_43
    aput p6, p3, p5

    return-object p3
.end method


# virtual methods
.method public addDefaultAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    invoke-direct {p0}, Lcom/ctc/wstx/sr/AttributeCollector;->initHashArea()V

    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    if-eqz p2, :cond_19

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_19

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v3

    xor-int/2addr v2, v3

    :cond_19
    move v9, v2

    iget v10, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    add-int/lit8 v2, v10, -0x1

    and-int/2addr v2, v9

    iget-object v6, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    aget v3, v6, v2

    if-nez v3, :cond_2c

    add-int/2addr v0, v1

    aput v0, v6, v2

    move-object v3, p0

    move-object v5, p1

    move-object v4, p2

    goto :goto_45

    :cond_2c
    add-int/lit8 v7, v3, -0x1

    iget v8, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    move-object v3, p0

    move-object v5, p1

    move-object v4, p2

    invoke-direct/range {v3 .. v10}, Lcom/ctc/wstx/sr/AttributeCollector;->spillAttr(Ljava/lang/String;Ljava/lang/String;[IIIII)[I

    move-result-object p1

    if-nez p1, :cond_3b

    const/4 p1, -0x1

    return p1

    :cond_3b
    add-int/lit8 p2, v8, 0x1

    aput v0, p1, p2

    iput-object p1, v3, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    add-int/lit8 v8, v8, 0x2

    iput v8, v3, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    :goto_45
    invoke-virtual {p0, p3, v5}, Lcom/ctc/wstx/sr/AttributeCollector;->getAttrBuilder(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;

    iget-object p1, v3, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    iget p2, v3, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    sub-int/2addr p2, v1

    aget-object p1, p1, p2

    iput-object v4, p1, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    invoke-virtual {p1, p4}, Lcom/ctc/wstx/sr/Attribute;->setValue(Ljava/lang/String;)V

    iget p1, v3, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    sub-int/2addr p1, v1

    return p1
.end method

.method public final allocBuffers()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    if-nez v0, :cond_10

    const/16 v0, 0x8

    iget v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/sr/Attribute;

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    if-nez v0, :cond_1d

    new-instance v0, Lcom/ctc/wstx/util/TextBuilder;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lcom/ctc/wstx/util/TextBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    :cond_1d
    return-void
.end method

.method public buildAttrOb()Lcom/ctc/wstx/sr/ElemAttrs;
    .registers 9

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    shl-int/lit8 v1, v0, 0x2

    new-array v3, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v0, :cond_2f

    iget-object v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v4, v4, v2

    shl-int/lit8 v5, v2, 0x2

    iget-object v6, v4, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    aput-object v6, v3, v5

    add-int/lit8 v6, v5, 0x1

    iget-object v7, v4, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    aput-object v7, v3, v6

    add-int/lit8 v6, v5, 0x2

    iget-object v4, v4, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    aput-object v4, v3, v6

    add-int/lit8 v5, v5, 0x3

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_2f
    const/4 v2, 0x4

    if-ge v0, v2, :cond_3a

    new-instance v0, Lcom/ctc/wstx/sr/ElemAttrs;

    iget v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNonDefCount:I

    invoke-direct {v0, v3, v1}, Lcom/ctc/wstx/sr/ElemAttrs;-><init>([Ljava/lang/String;I)V

    return-object v0

    :cond_3a
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    array-length v2, v0

    new-array v5, v2, [I

    invoke-static {v0, v1, v5, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v2, Lcom/ctc/wstx/sr/ElemAttrs;

    iget v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNonDefCount:I

    iget v6, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    iget v7, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/sr/ElemAttrs;-><init>([Ljava/lang/String;I[III)V

    return-object v2
.end method

.method public final decodeBinary(ILorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;Lcom/ctc/wstx/sr/InputProblemReporter;)[B
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, p1

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v5

    iget v6, v0, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result p1

    sub-int v7, p1, v6

    const/4 v4, 0x1

    const/4 v8, 0x0

    move-object v3, p2

    move-object v2, p3

    invoke-virtual/range {v2 .. v8}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;Z[CIILjava/util/List;)V

    :try_start_24
    invoke-virtual {v2}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->decodeCompletely()[B

    move-result-object p1
    :try_end_28
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_28} :catch_29

    return-object p1

    :catch_29
    move-exception v0

    move-object p1, v0

    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, v5, v6, v7}, Ljava/lang/String;-><init>([CII)V

    new-instance p3, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4}, Lcom/ctc/wstx/sr/InputProblemReporter;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p4

    invoke-direct {p3, p2, v0, p4, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    throw p3
.end method

.method public final decodeValue(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v1, v1, p1

    iget v1, v1, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result p1

    :goto_1b
    if-lt v1, p1, :cond_21

    invoke-virtual {p2}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->handleEmptyValue()V

    return-void

    :cond_21
    aget-char v2, v0, v1

    invoke-static {v2}, Lcom/ctc/wstx/util/StringUtil;->isSpace(C)Z

    move-result v2

    if-nez v2, :cond_3b

    :goto_29
    add-int/lit8 v2, p1, -0x1

    if-le v2, v1, :cond_37

    aget-char v3, v0, v2

    invoke-static {v3}, Lcom/ctc/wstx/util/StringUtil;->isSpace(C)Z

    move-result v3

    if-eqz v3, :cond_37

    move p1, v2

    goto :goto_29

    :cond_37
    invoke-virtual {p2, v0, v1, p1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->decode([CII)V

    return-void

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b
.end method

.method public final decodeValues(ILorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v1, v1, p1

    iget v1, v1, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result p1

    invoke-static {p2, p3, v0, v1, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->decodeValues(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;[CII)I

    move-result p1

    return p1
.end method

.method public findIndex(Ljava/lang/String;)I
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->findIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public findIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_14

    const/4 p1, 0x0

    goto :goto_19

    :cond_14
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    xor-int/2addr v2, v3

    :cond_19
    :goto_19
    iget-object v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    add-int/lit8 v4, v0, -0x1

    and-int/2addr v4, v2

    aget v3, v3, v4

    if-nez v3, :cond_23

    return v1

    :cond_23
    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v4, v4, v3

    invoke-virtual {v4, p1, p2}, Lcom/ctc/wstx/sr/Attribute;->hasQName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    return v3

    :cond_2f
    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    :goto_31
    if-ge v0, v3, :cond_4c

    iget-object v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    aget v5, v4, v0

    if-eq v5, v2, :cond_3a

    goto :goto_49

    :cond_3a
    add-int/lit8 v5, v0, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v5, v5, v4

    invoke-virtual {v5, p1, p2}, Lcom/ctc/wstx/sr/Attribute;->hasQName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_49

    return v4

    :cond_49
    :goto_49
    add-int/lit8 v0, v0, 0x2

    goto :goto_31

    :cond_4c
    return v1
.end method

.method public final getAttrBuilder(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/AttributeCollector;->allocBuffers()V

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    new-instance v1, Lcom/ctc/wstx/sr/Attribute;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/ctc/wstx/sr/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    aput-object v1, v0, v2

    goto :goto_5b

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    array-length v3, v2

    if-lt v1, v3, :cond_48

    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    add-int/2addr v1, v3

    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    if-ge v1, v3, :cond_33

    invoke-static {v2, v3}, Lcom/ctc/wstx/util/DataUtil;->growArrayToAtMost(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/sr/Attribute;

    iput-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    goto :goto_48

    :cond_33
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Attribute limit ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    const-string v1, ") exceeded"

    invoke-static {p2, v0, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_48
    :goto_48
    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    iget v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    aget-object v3, v1, v2

    if-nez v3, :cond_58

    new-instance v3, Lcom/ctc/wstx/sr/Attribute;

    invoke-direct {v3, p1, p2, v0}, Lcom/ctc/wstx/sr/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    aput-object v3, v1, v2

    goto :goto_5b

    :cond_58
    invoke-virtual {v3, p1, p2, v0}, Lcom/ctc/wstx/sr/Attribute;->reset(Ljava/lang/String;Ljava/lang/String;I)V

    :goto_5b
    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdLocalName:Ljava/lang/String;

    if-ne p2, v1, :cond_70

    iget-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdPrefix:Ljava/lang/String;

    if-ne p1, p2, :cond_70

    iget p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    const/4 p2, -0x2

    if-eq p1, p2, :cond_70

    iput v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    :cond_70
    iget-object p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    return-object p1
.end method

.method public final getCount()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    return v0
.end method

.method public getDefaultNsBuilder()Lcom/ctc/wstx/util/TextBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mDefaultNsDeclared:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mDefaultNsDeclared:Z

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getNsBuilder(Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;

    move-result-object v0

    return-object v0
.end method

.method public getLocalName(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget-object p1, p1, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    return-object p1
.end method

.method public getMaxAttributesPerElement()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    return v0
.end method

.method public getNsBuilder(Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    if-nez v0, :cond_15

    const/4 v0, 0x6

    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/sr/Attribute;

    iput-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    :cond_15
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    new-instance v3, Lcom/ctc/wstx/sr/Attribute;

    invoke-direct {v3, v2, p1, v1}, Lcom/ctc/wstx/sr/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    aput-object v3, v0, v1

    goto :goto_72

    :cond_1f
    if-eqz p1, :cond_2f

    :goto_21
    if-ge v1, v0, :cond_2f

    iget-object v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    if-ne p1, v3, :cond_2c

    return-object v2

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :cond_2f
    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    array-length v3, v1

    if-lt v0, v3, :cond_5b

    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    iget v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    if-ge v3, v4, :cond_46

    invoke-static {v1, v4}, Lcom/ctc/wstx/util/DataUtil;->growArrayToAtMost(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/sr/Attribute;

    iput-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    goto :goto_5b

    :cond_46
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute limit ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    const-string v2, ") exceeded"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5b
    :goto_5b
    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result v1

    iget-object v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v4, v3, v0

    if-nez v4, :cond_6f

    new-instance v4, Lcom/ctc/wstx/sr/Attribute;

    invoke-direct {v4, v2, p1, v1}, Lcom/ctc/wstx/sr/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    aput-object v4, v3, v0

    goto :goto_72

    :cond_6f
    invoke-virtual {v4, v2, p1, v1}, Lcom/ctc/wstx/sr/Attribute;->reset(Ljava/lang/String;Ljava/lang/String;I)V

    :goto_72
    iget p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

    return-object p1
.end method

.method public getNsCount()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    return v0
.end method

.method public getNsPrefix(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget-object p1, p1, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    return-object p1
.end method

.method public getNsURI(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget-object p1, p1, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    return-object p1
.end method

.method public getPrefix(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget-object p1, p1, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    return-object p1
.end method

.method public getQName(I)Ljavax/xml/namespace/QName;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/Attribute;->getQName()Ljavax/xml/namespace/QName;

    move-result-object p1

    return-object p1
.end method

.method public getSharedValueBuffer()[C
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v0

    return-object v0
.end method

.method public getSpecifiedCount()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNonDefCount:I

    return v0
.end method

.method public getURI(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget-object p1, p1, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    return-object p1
.end method

.method public final getValue(I)Ljava/lang/String;
    .registers 6

    if-ltz p1, :cond_6

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lt p1, v0, :cond_9

    :cond_6
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->throwIndex(I)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getAllValues()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-ge p1, v3, :cond_22

    aget-object p1, v1, p1

    iget p1, p1, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    invoke-virtual {v2, v0, p1}, Lcom/ctc/wstx/sr/Attribute;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_22
    invoke-virtual {v2, v0}, Lcom/ctc/wstx/sr/Attribute;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_14

    move-object p1, v1

    goto :goto_19

    :cond_14
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    xor-int/2addr v2, v3

    :cond_19
    :goto_19
    iget-object v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    add-int/lit8 v4, v0, -0x1

    and-int/2addr v4, v2

    aget v3, v3, v4

    if-nez v3, :cond_23

    return-object v1

    :cond_23
    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v4, v4, v3

    invoke-virtual {v4, p1, p2}, Lcom/ctc/wstx/sr/Attribute;->hasQName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_34
    iget v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    :goto_36
    if-ge v0, v3, :cond_55

    iget-object v4, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    aget v5, v4, v0

    if-eq v5, v2, :cond_3f

    goto :goto_52

    :cond_3f
    add-int/lit8 v5, v0, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v5, v5, v4

    invoke-virtual {v5, p1, p2}, Lcom/ctc/wstx/sr/Attribute;->hasQName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_52

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_52
    :goto_52
    add-int/lit8 v0, v0, 0x2

    goto :goto_36

    :cond_55
    return-object v1
.end method

.method public getValueByLocalName(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    const/4 v1, 0x0

    if-eqz v0, :cond_c0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_b1

    const/4 v4, 0x2

    if-eq v0, v4, :cond_92

    const/4 v5, 0x3

    if-eq v0, v5, :cond_64

    const/4 v6, 0x4

    if-eq v0, v6, :cond_27

    :goto_12
    if-ge v3, v0, :cond_26

    iget-object v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v2, v2, v3

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_26
    return-object v1

    :cond_27
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_36
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_45
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v4

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_54
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v5

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_63
    return-object v1

    :cond_64
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_73
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_82
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v4

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_91

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_91
    return-object v1

    :cond_92
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a1
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b0

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b0
    return-object v1

    :cond_b1
    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->hasLocalName(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c0

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c0
    return-object v1
.end method

.method public getValueStartOffset(I)I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    iget p1, p1, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    return p1

    :cond_b
    iget-object p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result p1

    return p1
.end method

.method public final getXmlIdAttrIndex()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    return v0
.end method

.method public hasDefaultNs()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mDefaultNsDeclared:Z

    return v0
.end method

.method public final isSpecified(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNonDefCount:I

    if-ge p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public normalizeSpacesInValue(I)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result v1

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/util/StringUtil;->normalizeSpaces([CII)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v1, p1

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/sr/Attribute;->setValue(Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method public reset()V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    const/4 v1, 0x0

    if-lez v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->reset()V

    iput-boolean v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mDefaultNsDeclared:Z

    iput v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    :cond_e
    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    if-lez v0, :cond_20

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuilder;->reset()V

    iput v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    if-ltz v0, :cond_20

    const/4 v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    :cond_20
    return-void
.end method

.method public resolveNamespaceDecl(IZ)Lcom/ctc/wstx/sr/Attribute;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, p1

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaceBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuilder;->getAllValues()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNsCount:I

    if-nez v2, :cond_f

    goto :goto_22

    :cond_f
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v2, :cond_1e

    iget-object v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNamespaces:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v2, p1

    iget p1, p1, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/sr/Attribute;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_22

    :cond_1e
    invoke-virtual {v0, v1}, Lcom/ctc/wstx/sr/Attribute;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_22
    if-eqz p2, :cond_30

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_30

    sget-object p1, Lcom/ctc/wstx/sr/AttributeCollector;->sInternCache:Lcom/ctc/wstx/util/InternCache;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/util/InternCache;->intern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_30
    iput-object v1, v0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    return-object v0
.end method

.method public resolveNamespaces(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/StringVector;)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrCount:I

    iput v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mNonDefCount:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_f

    iput v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    iput v2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    iget p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    return p1

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_35

    iget-object v3, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v3, v3, v1

    iget-object v4, v3, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    if-eqz v4, :cond_32

    const-string v5, "xml"

    if-ne v4, v5, :cond_23

    const-string v4, "http://www.w3.org/XML/1998/namespace"

    iput-object v4, v3, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    goto :goto_32

    :cond_23
    invoke-virtual {p2, v4}, Lcom/ctc/wstx/util/StringVector;->findLastFromMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_30

    sget-object v6, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_UNDECLARED_FOR_ATTR:Ljava/lang/String;

    iget-object v7, v3, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    invoke-interface {p1, v6, v4, v7}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_30
    iput-object v5, v3, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    :cond_32
    :goto_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_35
    iget-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    shr-int/lit8 v1, v0, 0x2

    add-int/2addr v1, v0

    const/4 v3, 0x4

    const/4 v11, 0x4

    :goto_3c
    if-ge v11, v1, :cond_40

    add-int/2addr v11, v11

    goto :goto_3c

    :cond_40
    iput v11, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrHashSize:I

    shr-int/lit8 v1, v11, 0x4

    add-int/2addr v1, v11

    if-eqz p2, :cond_4f

    array-length v3, p2

    if-ge v3, v1, :cond_4b

    goto :goto_4f

    :cond_4b
    invoke-static {p2, v2, v11, v2}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_51

    :cond_4f
    :goto_4f
    new-array p2, v1, [I

    :goto_51
    add-int/lit8 v1, v11, -0x1

    move-object v7, p2

    move v9, v11

    :goto_55
    if-ge v2, v0, :cond_8f

    iget-object p2, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p2, p2, v2

    iget-object v6, p2, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v3

    iget-object v5, p2, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    if-eqz v5, :cond_6a

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result p2

    xor-int/2addr v3, p2

    :cond_6a
    move v10, v3

    and-int p2, v10, v1

    aget v3, v7, p2

    if-nez v3, :cond_77

    add-int/lit8 v3, v2, 0x1

    aput v3, v7, p2

    move-object v4, p0

    goto :goto_8c

    :cond_77
    add-int/lit8 v8, v3, -0x1

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lcom/ctc/wstx/sr/AttributeCollector;->spillAttr(Ljava/lang/String;Ljava/lang/String;[IIIII)[I

    move-result-object p2

    if-nez p2, :cond_85

    invoke-virtual {p0, p1, v8}, Lcom/ctc/wstx/sr/AttributeCollector;->throwDupAttr(Lcom/ctc/wstx/sr/InputProblemReporter;I)V

    :goto_83
    move-object v7, p2

    goto :goto_8c

    :cond_85
    add-int/lit8 v3, v9, 0x1

    aput v2, p2, v3

    add-int/lit8 v9, v9, 0x2

    goto :goto_83

    :goto_8c
    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    :cond_8f
    move-object v4, p0

    iput v9, v4, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrSpillEnd:I

    iput-object v7, v4, Lcom/ctc/wstx/sr/AttributeCollector;->mAttrMap:[I

    iget p1, v4, Lcom/ctc/wstx/sr/AttributeCollector;->mXmlIdAttrIndex:I

    return p1
.end method

.method public setMaxAttributesPerElement(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mMaxAttributesPerElement:I

    return-void
.end method

.method public final setNormalizedValue(ILjava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object p1, v0, p1

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/Attribute;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method public throwDupAttr(Lcom/ctc/wstx/sr/InputProblemReporter;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate attribute \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getQName(I)Ljavax/xml/namespace/QName;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\'."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method public throwIndex(I)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid index "

    const-string v2, "; current element has only "

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " attributes"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public validateAttribute(ILorg/codehaus/stax2/validation/XMLValidator;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, p1

    iget-object v2, v0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    iget-object v3, v0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    iget-object v4, v0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mValueBuilder:Lcom/ctc/wstx/util/TextBuilder;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v5

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result v6

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueStartOffset(I)I

    move-result v7

    move-object v1, p2

    invoke-virtual/range {v1 .. v7}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_24

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/Attribute;->setValue(Ljava/lang/String;)V

    :cond_24
    return-void
.end method

.method public writeAttribute(ILcom/ctc/wstx/sw/XmlWriter;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/sr/AttributeCollector;->writeAttribute(ILcom/ctc/wstx/sw/XmlWriter;Lorg/codehaus/stax2/validation/XMLValidator;)V

    return-void
.end method

.method public writeAttribute(ILcom/ctc/wstx/sw/XmlWriter;Lorg/codehaus/stax2/validation/XMLValidator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/AttributeCollector;->mAttributes:[Lcom/ctc/wstx/sr/Attribute;

    aget-object v0, v0, p1

    iget-object v1, v0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    iget-object v2, v0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_15

    goto :goto_19

    :cond_15
    invoke-virtual {p2, v2, v1, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1c

    :cond_19
    :goto_19
    invoke-virtual {p2, v1, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1c
    if-eqz p3, :cond_23

    iget-object p2, v0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    invoke-virtual {p3, v1, p2, v2, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :cond_23
    return-void
.end method
