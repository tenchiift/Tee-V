###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory (org.codehaus.stax2.ri.typed.ValueEncoderFactory)
.class public final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;
.super Ljava/lang/Object;


# static fields
.field static final BYTE_SPACE:B = 0x20t


# instance fields
.field protected _doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

.field protected _floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

.field protected _intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

.field protected _longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

.field protected _tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    return-void
.end method


# virtual methods
.method public getEncoder(Lorg/codehaus/stax2/typed/Base64Variant;[BII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;

    add-int/2addr p4, p3

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;-><init>(Lorg/codehaus/stax2/typed/Base64Variant;[BII)V

    return-object v0
.end method

.method public getEncoder([DII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;

    add-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;-><init>([DII)V

    return-object v0
.end method

.method public getEncoder(D)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;
    .registers 4

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    invoke-virtual {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;->reset(D)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_doubleEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;

    return-object p1
.end method

.method public getEncoder([FII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;

    add-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;-><init>([FII)V

    return-object v0
.end method

.method public getEncoder(F)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;->reset(F)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_floatEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;

    return-object p1
.end method

.method public getEncoder([III)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;

    add-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;-><init>([III)V

    return-object v0
.end method

.method public getEncoder(I)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;->reset(I)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_intEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;

    return-object p1
.end method

.method public getEncoder([JII)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;

    add-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;-><init>([JII)V

    return-object v0
.end method

.method public getEncoder(J)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;
    .registers 4

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    invoke-virtual {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;->reset(J)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_longEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;

    return-object p1
.end method

.method public getEncoder(Z)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;
    .registers 2

    if-eqz p1, :cond_5

    const-string p1, "true"

    goto :goto_7

    :cond_5
    const-string p1, "false"

    :goto_7
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;

    move-result-object p1

    return-object p1
.end method

.method public getScalarEncoder(Ljava/lang/String;)Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_1b

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    if-nez v0, :cond_13

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    :cond_13
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->reset(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory;->_tokenEncoder:Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;

    return-object p1

    :cond_1b
    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.ArrayEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$ArrayEncoder)
.class abstract Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;
.super Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ArrayEncoder"
.end annotation


# instance fields
.field final _end:I

.field _ptr:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;-><init>()V

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iput p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    return-void
.end method


# virtual methods
.method public abstract encodeMore([CII)I
.end method

.method public final isCompleted()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.Base64Encoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$Base64Encoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;
.super Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Base64Encoder"
.end annotation


# static fields
.field static final LF_BYTE:B = 0xat

.field static final LF_CHAR:B = 0xat

.field static final PAD_BYTE:B = 0x3dt

.field static final PAD_CHAR:C = '='


# instance fields
.field _chunksBeforeLf:I

.field final _input:[B

.field final _inputEnd:I

.field _inputPtr:I

.field final _variant:Lorg/codehaus/stax2/typed/Base64Variant;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/typed/Base64Variant;[BII)V
    .registers 5

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    iput-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_input:[B

    iput p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    iput p4, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    invoke-virtual {p1}, Lorg/codehaus/stax2/typed/Base64Variant;->getMaxLineLength()I

    move-result p1

    shr-int/lit8 p1, p1, 0x2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 11

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    add-int/lit8 v0, v0, -0x3

    add-int/lit8 p3, p3, -0x5

    :cond_6
    :goto_6
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    const/4 v2, 0x2

    if-gt v1, v0, :cond_4b

    if-le p2, p3, :cond_e

    goto :goto_6f

    :cond_e
    iget-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_input:[B

    add-int/lit8 v4, v1, 0x1

    iput v4, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v5, v3, v1

    shl-int/lit8 v5, v5, 0x8

    add-int/lit8 v6, v1, 0x2

    iput v6, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v4, v3, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v1, v1, 0x3

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v1, v3, v6

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v4

    iget-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v3, v1, p1, p2}, Lorg/codehaus/stax2/typed/Base64Variant;->encodeBase64Chunk(I[BI)I

    move-result p2

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    if-gtz v1, :cond_6

    add-int/lit8 v1, p2, 0x1

    const/16 v3, 0xa

    aput-byte v3, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {p2}, Lorg/codehaus/stax2/typed/Base64Variant;->getMaxLineLength()I

    move-result p2

    shr-int/2addr p2, v2

    iput p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    move p2, v1

    goto :goto_6

    :cond_4b
    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_6f

    if-gt p2, p3, :cond_6f

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_input:[B

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v4, p3, v1

    shl-int/lit8 v4, v4, 0x10

    if-ne v0, v2, :cond_68

    add-int/2addr v1, v2

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte p3, p3, v3

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr v4, p3

    :cond_68
    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {p3, v4, v0, p1, p2}, Lorg/codehaus/stax2/typed/Base64Variant;->encodeBase64Partial(II[BI)I

    move-result p1

    return p1

    :cond_6f
    :goto_6f
    return p2
.end method

.method public encodeMore([CII)I
    .registers 11

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    add-int/lit8 v0, v0, -0x3

    add-int/lit8 p3, p3, -0x5

    :cond_6
    :goto_6
    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    const/4 v2, 0x2

    if-gt v1, v0, :cond_4b

    if-le p2, p3, :cond_e

    goto :goto_6f

    :cond_e
    iget-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_input:[B

    add-int/lit8 v4, v1, 0x1

    iput v4, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v5, v3, v1

    shl-int/lit8 v5, v5, 0x8

    add-int/lit8 v6, v1, 0x2

    iput v6, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v4, v3, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v1, v1, 0x3

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v1, v3, v6

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v4

    iget-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {v3, v1, p1, p2}, Lorg/codehaus/stax2/typed/Base64Variant;->encodeBase64Chunk(I[CI)I

    move-result p2

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    if-gtz v1, :cond_6

    add-int/lit8 v1, p2, 0x1

    const/16 v3, 0xa

    aput-char v3, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {p2}, Lorg/codehaus/stax2/typed/Base64Variant;->getMaxLineLength()I

    move-result p2

    shr-int/2addr p2, v2

    iput p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_chunksBeforeLf:I

    move p2, v1

    goto :goto_6

    :cond_4b
    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_6f

    if-gt p2, p3, :cond_6f

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_input:[B

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte v4, p3, v1

    shl-int/lit8 v4, v4, 0x10

    if-ne v0, v2, :cond_68

    add-int/2addr v1, v2

    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    aget-byte p3, p3, v3

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr v4, p3

    :cond_68
    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_variant:Lorg/codehaus/stax2/typed/Base64Variant;

    invoke-virtual {p3, v4, v0, p1, p2}, Lorg/codehaus/stax2/typed/Base64Variant;->encodeBase64Partial(II[CI)I

    move-result p1

    return p1

    :cond_6f
    :goto_6f
    return p2
.end method

.method public isCompleted()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputPtr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$Base64Encoder;->_inputEnd:I

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.DoubleArrayEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$DoubleArrayEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DoubleArrayEncoder"
.end annotation


# instance fields
.field final _values:[D


# direct methods
.method public constructor <init>([DII)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;->_values:[D

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 8

    add-int/lit8 p3, p3, -0x21

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-byte v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;->_values:[D

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget-wide v2, p2, v0

    invoke-static {v2, v3, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeDouble(D[BI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

.method public encodeMore([CII)I
    .registers 8

    add-int/lit8 p3, p3, -0x21

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-char v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleArrayEncoder;->_values:[D

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget-wide v2, p2, v0

    invoke-static {v2, v3, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeDouble(D[CI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.DoubleEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$DoubleEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DoubleEncoder"
.end annotation


# instance fields
.field _value:D


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 6

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;->_value:D

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeDouble(D[BI)I

    move-result p1

    return p1
.end method

.method public encodeMore([CII)I
    .registers 6

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;->_value:D

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeDouble(D[CI)I

    move-result p1

    return p1
.end method

.method public reset(D)V
    .registers 3

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$DoubleEncoder;->_value:D

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.FloatArrayEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$FloatArrayEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FloatArrayEncoder"
.end annotation


# instance fields
.field final _values:[F


# direct methods
.method public constructor <init>([FII)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;->_values:[F

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 7

    add-int/lit8 p3, p3, -0x21

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-byte v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;->_values:[F

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget p2, p2, v0

    invoke-static {p2, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFloat(F[BI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

.method public encodeMore([CII)I
    .registers 7

    add-int/lit8 p3, p3, -0x21

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-char v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatArrayEncoder;->_values:[F

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget p2, p2, v0

    invoke-static {p2, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFloat(F[CI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.FloatEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$FloatEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FloatEncoder"
.end annotation


# instance fields
.field _value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 4

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;->_value:F

    invoke-static {p3, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFloat(F[BI)I

    move-result p1

    return p1
.end method

.method public encodeMore([CII)I
    .registers 4

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;->_value:F

    invoke-static {p3, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFloat(F[CI)I

    move-result p1

    return p1
.end method

.method public reset(F)V
    .registers 2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$FloatEncoder;->_value:F

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.IntArrayEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$IntArrayEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IntArrayEncoder"
.end annotation


# instance fields
.field final _values:[I


# direct methods
.method public constructor <init>([III)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;->_values:[I

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 7

    add-int/lit8 p3, p3, -0xc

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-byte v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;->_values:[I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget p2, p2, v0

    invoke-static {p2, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[BI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

.method public encodeMore([CII)I
    .registers 7

    add-int/lit8 p3, p3, -0xc

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-char v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntArrayEncoder;->_values:[I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget p2, p2, v0

    invoke-static {p2, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[CI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.IntEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$IntEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IntEncoder"
.end annotation


# instance fields
.field _value:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 4

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;->_value:I

    invoke-static {p3, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[BI)I

    move-result p1

    return p1
.end method

.method public encodeMore([CII)I
    .registers 4

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;->_value:I

    invoke-static {p3, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[CI)I

    move-result p1

    return p1
.end method

.method public reset(I)V
    .registers 2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$IntEncoder;->_value:I

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.LongArrayEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$LongArrayEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LongArrayEncoder"
.end annotation


# instance fields
.field final _values:[J


# direct methods
.method public constructor <init>([JII)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;->_values:[J

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 8

    add-int/lit8 p3, p3, -0x16

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-byte v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;->_values:[J

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget-wide v2, p2, v0

    invoke-static {v2, v3, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[BI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

.method public encodeMore([CII)I
    .registers 8

    add-int/lit8 p3, p3, -0x16

    :goto_2
    if-gt p2, p3, :cond_1d

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_end:I

    if-ge v0, v1, :cond_1d

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x20

    aput-char v2, p1, p2

    iget-object p2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongArrayEncoder;->_values:[J

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ArrayEncoder;->_ptr:I

    aget-wide v2, p2, v0

    invoke-static {v2, v3, p1, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[CI)I

    move-result p2

    goto :goto_2

    :cond_1d
    return p2
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.LongEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$LongEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LongEncoder"
.end annotation


# instance fields
.field _value:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 6

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;->_value:J

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[BI)I

    move-result p1

    return p1
.end method

.method public encodeMore([CII)I
    .registers 6

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;->_value:J

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[CI)I

    move-result p1

    return p1
.end method

.method public reset(J)V
    .registers 3

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$LongEncoder;->_value:J

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.ScalarEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$ScalarEncoder)
.class abstract Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;
.super Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ScalarEncoder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;-><init>()V

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.StringEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$StringEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StringEncoder"
.end annotation


# instance fields
.field _offset:I

.field _value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 8

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    sub-int/2addr v0, v1

    sub-int v1, p3, p2

    if-lt v1, v0, :cond_28

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    :goto_18
    if-ge v1, v0, :cond_27

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, p2

    add-int/lit8 v1, v1, 0x1

    move p2, v2

    goto :goto_18

    :cond_27
    return p2

    :cond_28
    :goto_28
    if-ge p2, p3, :cond_3c

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_28

    :cond_3c
    return p2
.end method

.method public encodeMore([CII)I
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    sub-int/2addr v0, v1

    sub-int v2, p3, p2

    if-lt v2, v0, :cond_17

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    invoke-virtual {p3, v1, v0, p1, p2}, Ljava/lang/String;->getChars(II[CI)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    add-int/2addr p2, v0

    return p2

    :cond_17
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Ljava/lang/String;->getChars(II[CI)V

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_offset:I

    return p3
.end method

.method public isCompleted()Z
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$StringEncoder;->_value:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.TokenEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$TokenEncoder)
.class final Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TokenEncoder"
.end annotation


# instance fields
.field _value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeMore([BII)I
    .registers 8

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_19

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, p2

    add-int/lit8 v1, v1, 0x1

    move p2, v2

    goto :goto_a

    :cond_19
    return p2
.end method

.method public encodeMore([CII)I
    .registers 6

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p3, v1, v0, p1, p2}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, p2

    return v0
.end method

.method public isCompleted()Z
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reset(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TokenEncoder;->_value:Ljava/lang/String;

    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueEncoderFactory.TypedScalarEncoder (org.codehaus.stax2.ri.typed.ValueEncoderFactory$TypedScalarEncoder)
.class abstract Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$TypedScalarEncoder;
.super Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "TypedScalarEncoder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueEncoderFactory$ScalarEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public final isCompleted()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
