###### Class com.ctc.wstx.sw.TypedStreamWriter (com.ctc.wstx.sw.TypedStreamWriter)
.class public abstract Lcom/ctc/wstx/sw/TypedStreamWriter;
.super Lcom/ctc/wstx/sw/BaseStreamWriter;


# instance fields
.field protected mValueEncoderFactory:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    return-void
.end method

.method private serializeQName(Ljavax/xml/namespace/QName;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->validateQNamePrefix(Ljavax/xml/namespace/QName;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_17

    :cond_11
    const-string v1, ":"

    invoke-static {v0, v1, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_17
    :goto_17
    return-object p1
.end method


# virtual methods
.method public final valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/TypedStreamWriter;->mValueEncoderFactory:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/sw/TypedStreamWriter;->mValueEncoderFactory:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sw/TypedStreamWriter;->mValueEncoderFactory:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    return-object v0
.end method

.method public writeBinary(Lorg/codehaus/stax2/typed/Base64Variant;[BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Lorg/codehaus/stax2/typed/Base64Variant;[BII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeBinary([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v1

    invoke-virtual {v1, v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Lorg/codehaus/stax2/typed/Base64Variant;[BII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeBinaryAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v1

    const/4 v2, 0x0

    array-length v3, p4

    invoke-virtual {v1, v0, p4, v2, v3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Lorg/codehaus/stax2/typed/Base64Variant;[BII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeBinaryAttribute(Lorg/codehaus/stax2/typed/Base64Variant;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p5

    invoke-virtual {v0, p1, p5, v1, v2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Lorg/codehaus/stax2/typed/Base64Variant;[BII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;

    move-result-object p1

    invoke-virtual {p0, p2, p3, p4, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeBoolean(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Z)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeBooleanAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(Z)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDecimal(Ljava/math/BigDecimal;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDecimalAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/math/BigDecimal;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {p4}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDouble(D)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(D)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDoubleArray([DII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([DII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDoubleArrayAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[D)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p4

    invoke-virtual {v0, p4, v1, v2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([DII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeDoubleAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p4, p5}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(D)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeFloat(F)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(F)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeFloatArray([FII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([FII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeFloatArrayAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p4

    invoke-virtual {v0, p4, v1, v2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([FII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeFloatAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(F)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeInt(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(I)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public final writeIntArray([III)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([III)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeIntArrayAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p4

    invoke-virtual {v0, p4, v1, v2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([III)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeIntAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(I)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeInteger(Ljava/math/BigInteger;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeIntegerAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/math/BigInteger;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {p4}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeLong(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(J)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeLongArray([JII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([JII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeLongArrayAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p4

    invoke-virtual {v0, p4, v1, v2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder([JII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeLongAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/TypedStreamWriter;->valueEncoderFactory()Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;

    move-result-object v0

    invoke-virtual {v0, p4, p5}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getEncoder(J)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method

.method public writeQName(Ljavax/xml/namespace/QName;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/TypedStreamWriter;->serializeQName(Ljavax/xml/namespace/QName;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeCharacters(Ljava/lang/String;)V

    return-void
.end method

.method public writeQNameAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/namespace/QName;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p4}, Lcom/ctc/wstx/sw/TypedStreamWriter;->serializeQName(Ljavax/xml/namespace/QName;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public final writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_NONWS_TEXT:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_21

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    :cond_21
    :try_start_21
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2b

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    goto :goto_2c

    :catch_29
    move-exception p1

    goto :goto_3e

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void

    :cond_34
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getCopyBuffer()[C

    move-result-object v2

    invoke-virtual {v1, p1, v0, v2}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_3d} :catch_29

    return-void

    :goto_3e
    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method
