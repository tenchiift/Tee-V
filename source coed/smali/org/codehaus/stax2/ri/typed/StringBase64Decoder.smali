###### Class org.codehaus.stax2.ri.typed.StringBase64Decoder (org.codehaus.stax2.ri.typed.StringBase64Decoder)
.class public final Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;
.super Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;


# instance fields
.field _currSegment:Ljava/lang/String;

.field _currSegmentEnd:I

.field _currSegmentPtr:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;-><init>()V

    return-void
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

    packed-switch v1, :pswitch_data_12a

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
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v2, :cond_2c

    goto/16 :goto_111

    :cond_2c
    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v2, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->usesPaddingChar(C)Z

    move-result v2

    if-eqz v2, :cond_46

    iput v8, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/2addr v1, v5

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    goto :goto_2

    :cond_46
    const-string p1, "expected padding character \'=\'"

    invoke-virtual {p0, v1, v7, p1}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CILjava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_4d
    :pswitch_4d
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_55

    goto/16 :goto_111

    :cond_55
    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    add-int/lit8 v10, v1, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {v9, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v9, 0x20

    if-le v1, v9, :cond_4d

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-ltz v9, :cond_124

    iput v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_6d
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    const/4 v10, 0x1

    if-lt v1, v9, :cond_78

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_111

    :cond_78
    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    add-int/lit8 v11, v1, 0x1

    iput v11, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {v9, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-ltz v9, :cond_11f

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_90
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_9a

    iput v6, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_111

    :cond_9a
    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    add-int/lit8 v10, v1, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {v9, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-gez v9, :cond_b8

    if-ne v9, v3, :cond_b3

    const/4 v1, 0x7

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_2

    :cond_b3
    invoke-virtual {p0, v1, v6}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_b8
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_be
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    iget v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    if-lt v1, v9, :cond_c7

    iput v7, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_111

    :cond_c7
    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    add-int/lit8 v10, v1, 0x1

    iput v10, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {v9, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v9, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v9, v1}, Lorg/codehaus/stax2/typed/Base64Variant;->decodeBase64Char(C)I

    move-result v9

    if-gez v9, :cond_e9

    if-ne v9, v3, :cond_e4

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/2addr v1, v6

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto/16 :goto_2

    :cond_e4
    invoke-virtual {p0, v1, v7}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_e9
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shl-int/2addr v1, v8

    or-int/2addr v1, v9

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    :pswitch_ef
    if-lt v0, p3, :cond_f4

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_111

    :cond_f4
    add-int/lit8 v1, v0, 0x1

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/lit8 v3, v3, 0x10

    int-to-byte v3, v3

    aput-byte v3, p1, v0

    move v0, v1

    :pswitch_fe
    if-lt v0, p3, :cond_103

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    goto :goto_111

    :cond_103
    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    move v0, v1

    :pswitch_10d
    if-lt v0, p3, :cond_113

    iput v8, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    :goto_111
    sub-int/2addr v0, p2

    return v0

    :cond_113
    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_decodedData:I

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    iput v4, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    move v0, v1

    goto/16 :goto_2

    :cond_11f
    invoke-virtual {p0, v1, v10}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_124
    invoke-virtual {p0, v1, v4}, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->reportInvalidChar(CI)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    nop

    :pswitch_data_12a
    .packed-switch 0x0
        :pswitch_4d
        :pswitch_6d
        :pswitch_90
        :pswitch_be
        :pswitch_ef
        :pswitch_fe
        :pswitch_10d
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

.method public init(Lorg/codehaus/stax2/typed/Base64Variant;ZLjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    const/4 p1, 0x0

    if-eqz p2, :cond_7

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/Base64DecoderBase;->_state:I

    :cond_7
    iput-object p3, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegment:Ljava/lang/String;

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentPtr:I

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->_currSegmentEnd:I

    return-void
.end method
