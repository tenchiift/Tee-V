###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.Base64BinaryType (com.ctc.wstx.shaded.msv_core.datatype.xsd.Base64BinaryType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;


# static fields
.field private static final PADDING:B = 0x7ft

.field private static final decodeMap:[B

.field private static final encodeMap:[C

.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->initDecodeMap()[B

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->decodeMap:[B

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->initEncodeMap()[C

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encodeMap:[C

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "base64Binary"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static calcLength([C)I
    .registers 10

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    const/16 v4, 0x100

    const/16 v5, 0x3d

    const/4 v6, -0x1

    if-ge v2, v0, :cond_1e

    aget-char v7, p0, v2

    if-ne v7, v5, :cond_10

    goto :goto_1e

    :cond_10
    if-lt v7, v4, :cond_13

    return v6

    :cond_13
    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->decodeMap:[B

    aget-byte v4, v4, v7

    if-eq v4, v6, :cond_1b

    add-int/lit8 v3, v3, 0x1

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1e
    :goto_1e
    if-ge v2, v0, :cond_34

    aget-char v7, p0, v2

    if-ne v7, v5, :cond_27

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_27
    if-lt v7, v4, :cond_2a

    return v6

    :cond_2a
    sget-object v8, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->decodeMap:[B

    aget-byte v7, v8, v7

    if-eq v7, v6, :cond_31

    return v6

    :cond_31
    :goto_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_34
    const/4 p0, 0x2

    if-le v1, p0, :cond_38

    return v6

    :cond_38
    add-int/2addr v3, v1

    rem-int/lit8 p0, v3, 0x4

    if-eqz p0, :cond_3e

    return v6

    :cond_3e
    div-int/lit8 v3, v3, 0x4

    mul-int/lit8 v3, v3, 0x3

    sub-int/2addr v3, v1

    return v3
.end method

.method public static encode(I)C
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encodeMap:[C

    and-int/lit8 p0, p0, 0x3f

    aget-char p0, v0, p0

    return p0
.end method

.method private static initDecodeMap()[B
    .registers 4

    const/16 v0, 0x100

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v0, :cond_d

    const/4 v3, -0x1

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_d
    const/16 v0, 0x41

    :goto_f
    const/16 v2, 0x5a

    if-gt v0, v2, :cond_1b

    add-int/lit8 v2, v0, -0x41

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_1b
    const/16 v0, 0x61

    :goto_1d
    const/16 v2, 0x7a

    if-gt v0, v2, :cond_29

    add-int/lit8 v2, v0, -0x47

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_29
    const/16 v0, 0x30

    :goto_2b
    const/16 v2, 0x39

    if-gt v0, v2, :cond_37

    add-int/lit8 v2, v0, 0x4

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2b

    :cond_37
    const/16 v0, 0x2b

    const/16 v2, 0x3e

    aput-byte v2, v1, v0

    const/16 v0, 0x2f

    const/16 v2, 0x3f

    aput-byte v2, v1, v0

    const/16 v0, 0x3d

    const/16 v2, 0x7f

    aput-byte v2, v1, v0

    return-object v1
.end method

.method private static initEncodeMap()[C
    .registers 3

    const/16 v0, 0x40

    new-array v0, v0, [C

    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x1a

    if-ge v1, v2, :cond_11

    add-int/lit8 v2, v1, 0x41

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    :goto_11
    const/16 v1, 0x34

    if-ge v2, v1, :cond_1d

    add-int/lit8 v1, v2, 0x47

    int-to-char v1, v1

    aput-char v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1d
    :goto_1d
    const/16 v2, 0x3e

    if-ge v1, v2, :cond_29

    add-int/lit8 v2, v1, -0x4

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_29
    const/16 v1, 0x2b

    aput-char v1, v0, v2

    const/16 v1, 0x3f

    const/16 v2, 0x2f

    aput-char v2, v0, v1

    return-object v0
.end method

.method public static load(Ljava/lang/String;)[B
    .registers 14

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->calcLength([C)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    :cond_d
    new-array v0, v0, [B

    array-length v2, p0

    const/4 v3, 0x4

    new-array v4, v3, [B

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_17
    if-ge v6, v2, :cond_5e

    sget-object v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->decodeMap:[B

    aget-char v10, p0, v6

    aget-byte v9, v9, v10

    if-eq v9, v1, :cond_26

    add-int/lit8 v10, v7, 0x1

    aput-byte v9, v4, v7

    move v7, v10

    :cond_26
    if-ne v7, v3, :cond_5b

    add-int/lit8 v7, v8, 0x1

    aget-byte v9, v4, v5

    const/4 v10, 0x2

    shl-int/2addr v9, v10

    const/4 v11, 0x1

    aget-byte v12, v4, v11

    shr-int/2addr v12, v3

    or-int/2addr v9, v12

    int-to-byte v9, v9

    aput-byte v9, v0, v8

    aget-byte v9, v4, v10

    const/16 v12, 0x7f

    if-eq v9, v12, :cond_48

    add-int/lit8 v8, v8, 0x2

    aget-byte v11, v4, v11

    shl-int/2addr v11, v3

    shr-int/lit8 v9, v9, 0x2

    or-int/2addr v9, v11

    int-to-byte v9, v9

    aput-byte v9, v0, v7

    move v7, v8

    :cond_48
    const/4 v8, 0x3

    aget-byte v8, v4, v8

    if-eq v8, v12, :cond_59

    add-int/lit8 v9, v7, 0x1

    aget-byte v10, v4, v10

    shl-int/lit8 v10, v10, 0x6

    or-int/2addr v8, v10

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    move v8, v9

    goto :goto_5a

    :cond_59
    move v8, v7

    :goto_5a
    const/4 v7, 0x0

    :cond_5b
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_5e
    if-nez v7, :cond_61

    return-object v0

    :cond_61
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static save([B)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuffer;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x4

    div-int/lit8 v1, v1, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v1, 0x0

    :goto_b
    array-length v2, p0

    if-ge v1, v2, :cond_a9

    array-length v2, p0

    sub-int/2addr v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v2, v3, :cond_89

    if-eq v2, v4, :cond_57

    aget-byte v2, p0, v1

    shr-int/2addr v2, v4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x4

    add-int/lit8 v3, v1, 0x1

    aget-byte v5, p0, v3

    shr-int/lit8 v5, v5, 0x4

    and-int/lit8 v5, v5, 0xf

    or-int/2addr v2, v5

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v3

    and-int/lit8 v2, v2, 0xf

    shl-int/2addr v2, v4

    add-int/lit8 v3, v1, 0x2

    aget-byte v4, p0, v3

    shr-int/lit8 v4, v4, 0x6

    and-int/lit8 v4, v4, 0x3

    or-int/2addr v2, v4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v3

    and-int/lit8 v2, v2, 0x3f

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_a5

    :cond_57
    aget-byte v2, p0, v1

    shr-int/2addr v2, v4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x4

    add-int/lit8 v3, v1, 0x1

    aget-byte v5, p0, v3

    shr-int/lit8 v5, v5, 0x4

    and-int/lit8 v5, v5, 0xf

    or-int/2addr v2, v5

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v3

    and-int/lit8 v2, v2, 0xf

    shl-int/2addr v2, v4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_a5

    :cond_89
    aget-byte v2, p0, v1

    shr-int/2addr v2, v4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string v2, "=="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_a5
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_b

    :cond_a9
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;->_createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->load(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;-><init>([B)V

    return-object p2
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->calcLength([C)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    if-eqz v0, :cond_d

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;->rawData:[B

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic getJavaObjectType()Ljava/lang/Class;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;->getJavaObjectType()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, [B

    if-eqz p2, :cond_b

    check-cast p1, [B

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->save([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
