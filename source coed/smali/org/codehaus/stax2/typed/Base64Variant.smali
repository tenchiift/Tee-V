###### Class org.codehaus.stax2.typed.Base64Variant (org.codehaus.stax2.typed.Base64Variant)
.class public final Lorg/codehaus/stax2/typed/Base64Variant;
.super Ljava/lang/Object;


# static fields
.field public static final BASE64_VALUE_INVALID:I = -0x1

.field public static final BASE64_VALUE_PADDING:I = -0x2

.field static final PADDING_CHAR_NONE:C


# instance fields
.field private final _asciiToBase64:[I

.field private final _base64ToAsciiB:[B

.field private final _base64ToAsciiC:[C

.field final _maxLineLength:I

.field final _name:Ljava/lang/String;

.field final _paddingChar:C

.field final _usesPadding:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZCI)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    const/16 v1, 0x40

    new-array v2, v1, [C

    iput-object v2, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    new-array v3, v1, [B

    iput-object v3, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    iput-object p1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_name:Ljava/lang/String;

    iput-boolean p3, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    iput-char p4, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    iput p5, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_maxLineLength:I

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v1, :cond_43

    const/4 p5, 0x0

    invoke-virtual {p2, p5, p1, v2, p5}, Ljava/lang/String;->getChars(II[CI)V

    const/4 p2, -0x1

    invoke-static {v0, p2}, Ljava/util/Arrays;->fill([II)V

    :goto_29
    if-ge p5, p1, :cond_3b

    iget-object p2, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    aget-char p2, p2, p5

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    int-to-byte v1, p2

    aput-byte v1, v0, p5

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    aput p5, v0, p2

    add-int/lit8 p5, p5, 0x1

    goto :goto_29

    :cond_3b
    if-eqz p3, :cond_42

    iget-object p1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    const/4 p2, -0x2

    aput p2, p1, p4

    :cond_42
    return-void

    :cond_43
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string p3, "Base64Alphabet length must be exactly 64 (was "

    const-string p4, ")"

    invoke-static {p1, p3, p4}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public constructor <init>(Lorg/codehaus/stax2/typed/Base64Variant;Ljava/lang/String;I)V
    .registers 10

    iget-boolean v3, p1, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    iget-char v4, p1, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/codehaus/stax2/typed/Base64Variant;-><init>(Lorg/codehaus/stax2/typed/Base64Variant;Ljava/lang/String;ZCI)V

    return-void
.end method

.method public constructor <init>(Lorg/codehaus/stax2/typed/Base64Variant;Ljava/lang/String;ZCI)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    const/16 v1, 0x40

    new-array v2, v1, [C

    iput-object v2, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    new-array v1, v1, [B

    iput-object v1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    iput-object p2, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_name:Ljava/lang/String;

    iget-object p2, p1, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    array-length v3, p2

    const/4 v4, 0x0

    invoke-static {p2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p2, p1, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    array-length v1, p2

    invoke-static {p2, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p1, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    array-length p2, p1

    invoke-static {p1, v4, v0, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-boolean p3, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    iput-char p4, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    iput p5, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_maxLineLength:I

    return-void
.end method


# virtual methods
.method public decodeBase64Byte(B)I
    .registers 3

    const/16 v0, 0x7f

    if-gt p1, v0, :cond_9

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    aget p1, v0, p1

    return p1

    :cond_9
    const/4 p1, -0x1

    return p1
.end method

.method public decodeBase64Char(C)I
    .registers 3

    const/16 v0, 0x7f

    if-gt p1, v0, :cond_9

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_asciiToBase64:[I

    aget p1, v0, p1

    return p1

    :cond_9
    const/4 p1, -0x1

    return p1
.end method

.method public encodeBase64BitsAsByte(I)B
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public encodeBase64BitsAsChar(I)C
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    aget-char p1, v0, p1

    return p1
.end method

.method public encodeBase64Chunk(I[BI)I
    .registers 8

    add-int/lit8 v0, p3, 0x1

    iget-object v1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    shr-int/lit8 v2, p1, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-byte v2, v1, v2

    aput-byte v2, p2, p3

    add-int/lit8 v2, p3, 0x2

    shr-int/lit8 v3, p1, 0xc

    and-int/lit8 v3, v3, 0x3f

    aget-byte v3, v1, v3

    aput-byte v3, p2, v0

    add-int/lit8 v0, p3, 0x3

    shr-int/lit8 v3, p1, 0x6

    and-int/lit8 v3, v3, 0x3f

    aget-byte v3, v1, v3

    aput-byte v3, p2, v2

    add-int/lit8 p3, p3, 0x4

    and-int/lit8 p1, p1, 0x3f

    aget-byte p1, v1, p1

    aput-byte p1, p2, v0

    return p3
.end method

.method public encodeBase64Chunk(I[CI)I
    .registers 8

    add-int/lit8 v0, p3, 0x1

    iget-object v1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    shr-int/lit8 v2, p1, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-char v2, v1, v2

    aput-char v2, p2, p3

    add-int/lit8 v2, p3, 0x2

    shr-int/lit8 v3, p1, 0xc

    and-int/lit8 v3, v3, 0x3f

    aget-char v3, v1, v3

    aput-char v3, p2, v0

    add-int/lit8 v0, p3, 0x3

    shr-int/lit8 v3, p1, 0x6

    and-int/lit8 v3, v3, 0x3f

    aget-char v3, v1, v3

    aput-char v3, p2, v2

    add-int/lit8 p3, p3, 0x4

    and-int/lit8 p1, p1, 0x3f

    aget-char p1, v1, p1

    aput-char p1, p2, v0

    return p3
.end method

.method public encodeBase64Partial(II[BI)I
    .registers 10

    add-int/lit8 v0, p4, 0x1

    iget-object v1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiB:[B

    shr-int/lit8 v2, p1, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-byte v2, v1, v2

    aput-byte v2, p3, p4

    add-int/lit8 v2, p4, 0x2

    shr-int/lit8 v3, p1, 0xc

    and-int/lit8 v3, v3, 0x3f

    aget-byte v3, v1, v3

    aput-byte v3, p3, v0

    iget-boolean v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    const/4 v3, 0x2

    if-eqz v0, :cond_31

    iget-char v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    int-to-byte v0, v0

    add-int/lit8 v4, p4, 0x3

    if-ne p2, v3, :cond_29

    shr-int/lit8 p1, p1, 0x6

    and-int/lit8 p1, p1, 0x3f

    aget-byte p1, v1, p1

    goto :goto_2a

    :cond_29
    move p1, v0

    :goto_2a
    aput-byte p1, p3, v2

    add-int/lit8 p4, p4, 0x4

    aput-byte v0, p3, v4

    return p4

    :cond_31
    if-ne p2, v3, :cond_3e

    add-int/lit8 p4, p4, 0x3

    shr-int/lit8 p1, p1, 0x6

    and-int/lit8 p1, p1, 0x3f

    aget-byte p1, v1, p1

    aput-byte p1, p3, v2

    return p4

    :cond_3e
    return v2
.end method

.method public encodeBase64Partial(II[CI)I
    .registers 9

    add-int/lit8 v0, p4, 0x1

    iget-object v1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_base64ToAsciiC:[C

    shr-int/lit8 v2, p1, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-char v2, v1, v2

    aput-char v2, p3, p4

    add-int/lit8 v2, p4, 0x2

    shr-int/lit8 v3, p1, 0xc

    and-int/lit8 v3, v3, 0x3f

    aget-char v3, v1, v3

    aput-char v3, p3, v0

    iget-boolean v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    const/4 v3, 0x2

    if-eqz v0, :cond_31

    add-int/lit8 v0, p4, 0x3

    if-ne p2, v3, :cond_26

    shr-int/lit8 p1, p1, 0x6

    and-int/lit8 p1, p1, 0x3f

    aget-char p1, v1, p1

    goto :goto_28

    :cond_26
    iget-char p1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    :goto_28
    aput-char p1, p3, v2

    add-int/lit8 p4, p4, 0x4

    iget-char p1, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    aput-char p1, p3, v0

    return p4

    :cond_31
    if-ne p2, v3, :cond_3e

    add-int/lit8 p4, p4, 0x3

    shr-int/lit8 p1, p1, 0x6

    and-int/lit8 p1, p1, 0x3f

    aget-char p1, v1, p1

    aput-char p1, p3, v2

    return p4

    :cond_3e
    return v2
.end method

.method public getMaxLineLength()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_maxLineLength:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_name:Ljava/lang/String;

    return-object v0
.end method

.method public getPaddingByte()B
    .registers 2

    iget-char v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    int-to-byte v0, v0

    return v0
.end method

.method public getPaddingChar()C
    .registers 2

    iget-char v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_name:Ljava/lang/String;

    return-object v0
.end method

.method public usesPadding()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_usesPadding:Z

    return v0
.end method

.method public usesPaddingChar(C)Z
    .registers 3

    iget-char v0, p0, Lorg/codehaus/stax2/typed/Base64Variant;->_paddingChar:C

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method
