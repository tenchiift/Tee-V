###### Class org.codehaus.stax2.ri.typed.CharArrayBase64Decoder (org.codehaus.stax2.ri.typed.CharArrayBase64Decoder)
.class public Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;
.super Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;


# instance fields
.field protected _currSegment:[C

.field protected _currSegmentEnd:I

.field protected _currSegmentPtr:I

.field protected _lastSegmentEnd:I

.field protected _lastSegmentOffset:I

.field protected _nextSegmentIndex:I

.field protected final _nextSegments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[C>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    return-void
.end method

.method private nextSegment()Z
    .registers 5

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegmentIndex:I

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_37

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegmentIndex:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegmentIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegmentIndex:I

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v0, v1, :cond_2e

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_lastSegmentOffset:I

    iput v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_lastSegmentEnd:I

    iput v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    goto :goto_35

    :cond_2e
    iput v2, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    array-length v0, v0

    iput v0, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    :goto_35
    const/4 v0, 0x1

    return v0

    :cond_37
    return v2
.end method


# virtual methods
.method public decode([BII)I
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    add-int/2addr p3, p2

    move v0, p2

    :goto_2
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    const/4 v2, 0x5

    const/4 v3, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x6

    packed-switch v1, :pswitch_data_15e

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Illegal internal state "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_24
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v2, :cond_32

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->nextSegment()Z

    move-result v1

    if-nez v1, :cond_32

    goto/16 :goto_146

    :cond_32
    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    aget-char v1, v1, v2

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v2, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->usesPaddingChar(C)Z

    move-result v2

    if-eqz v2, :cond_4c

    iput v8, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/2addr v1, v5

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    goto :goto_2

    :cond_4c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "expected padding character \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {p2}, Lorg/codehaus/stax2/typed/Base64Variant;->getPaddingChar()C

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, v7, p1}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CILjava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_6a
    :pswitch_6a
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_78

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->nextSegment()Z

    move-result v1

    if-nez v1, :cond_78

    goto/16 :goto_146

    :cond_78
    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    aget-char v1, v1, v9

    const/16 v9, 0x20

    if-le v1, v9, :cond_6a

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-ltz v9, :cond_159

    iput v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_90
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    const/4 v10, 0x1

    if-lt v1, v9, :cond_a1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->nextSegment()Z

    move-result v1

    if-nez v1, :cond_a1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_146

    :cond_a1
    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/lit8 v11, v9, 0x1

    iput v11, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    aget-char v1, v1, v9

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-ltz v9, :cond_154

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_b9
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_c9

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->nextSegment()Z

    move-result v1

    if-nez v1, :cond_c9

    iput v6, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_146

    :cond_c9
    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    aget-char v1, v1, v9

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-gez v9, :cond_e7

    if-ne v9, v3, :cond_e2

    const/4 v1, 0x7

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_2

    :cond_e2
    invoke-virtual {p0, v1, v6}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_e7
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_ed
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_fc

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->nextSegment()Z

    move-result v1

    if-nez v1, :cond_fc

    iput v7, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_146

    :cond_fc
    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    aget-char v1, v1, v9

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-gez v9, :cond_11e

    if-ne v9, v3, :cond_119

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/2addr v1, v6

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_2

    :cond_119
    invoke-virtual {p0, v1, v7}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_11e
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_124
    if-lt v0, p3, :cond_129

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_146

    :cond_129
    add-int/lit8 v1, v0, 0x1

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/lit8 v3, v3, 0x10

    int-to-byte v3, v3

    aput-byte v3, p1, v0

    move v0, v1

    :pswitch_133
    if-lt v0, p3, :cond_138

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_146

    :cond_138
    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    move v0, v1

    :pswitch_142
    if-lt v0, p3, :cond_148

    iput v8, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    :goto_146
    sub-int/2addr v0, p2

    return v0

    :cond_148
    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    iput v4, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    move v0, v1

    goto/16 :goto_2

    :cond_154
    invoke-virtual {p0, v1, v10}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_159
    invoke-virtual {p0, v1, v4}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :pswitch_data_15e
    .packed-switch 0x0
        :pswitch_6a
        :pswitch_90
        :pswitch_b9
        :pswitch_ed
        :pswitch_124
        :pswitch_133
        :pswitch_142
        :pswitch_24
    .end packed-switch
.end method

.method public bridge synthetic decodeCompletely()[B
    .registers 2

    invoke-super {p0}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->decodeCompletely()[B

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getByteAggregator()Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;
    .registers 2

    invoke-super {p0}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->getByteAggregator()Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;

    move-result-object v0

    return-object v0
.end method

.method public init(Lorg/codehaus/stax2/typed/Base64Variant;Z[CIILjava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/codehaus/stax2/typed/Base64Variant;",
            "Z[CII",
            "Ljava/util/List<",
            "[C>;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    const/4 p1, 0x0

    if-eqz p2, :cond_7

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    :cond_7
    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    if-eqz p6, :cond_4b

    invoke-interface {p6}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_15

    goto :goto_4b

    :cond_15
    if-eqz p3, :cond_45

    invoke-interface {p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, [C

    iput-object p6, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    array-length p6, p6

    iput p6, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    :goto_28
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_38

    iget-object p6, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_38
    iput p1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegmentIndex:I

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_nextSegments:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput p4, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_lastSegmentOffset:I

    add-int/2addr p4, p5

    iput p4, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_lastSegmentEnd:I

    return-void

    :cond_45
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_4b
    :goto_4b
    iput-object p3, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegment:[C

    iput p4, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentPtr:I

    add-int/2addr p4, p5

    iput p4, p0, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->_currSegmentEnd:I

    return-void
.end method
